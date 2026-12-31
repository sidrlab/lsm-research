(* IX, 3.06-3.08. E is the space of explanations, typically Law * World. *)
From Stdlib Require Import Lists.List.
From SURK Require Reconstruction.
From SURKV Require Import Epistemic Evidence Revision Knowledge.
From SURKVIII Require Z1.
Import ListNotations.

Section Experiment.
Context {E S Q Y : Type}
  (allowed : E -> S -> Q -> Prop) (readout : E -> S -> Q -> Y)
  (step : E -> S -> Q -> S).

(* Independent semantics on one trajectory. *)
Fixpoint path (e : E) (s : S) (h : list (Q * Y)) : Prop :=
  match h with
  | [] => True
  | (q,y)::u => allowed e s q /\ readout e s q = y /\ path e (step e s q) u
  end.

Definition advance (x : E -> S) q := fun e => step e (x e) q.
Definition test (x : E -> S) q y := fun e => allowed e (x e) q /\ readout e (x e) q = y.
Fixpoint current (x : E -> S) (h : list (Q * Y)) :=
  match h with [] => x | (q,_)::u => current (advance x q) u end.
Fixpoint conditions (x : E -> S) (h : list (Q * Y)) :=
  match h with
  | [] => []
  | (q,y)::u => test x q y :: conditions (advance x q) u
  end.

Variable B : E -> Prop.
Definition candidates x h := replay B (fun C => C) (conditions x h).

Lemma initial_candidates x : same (candidates x []) B.
Proof. apply replay_empty. Qed.

Theorem one_trajectory x h e :
  candidates x h e <-> B e /\ path e (x e) h.
Proof.
  unfold candidates, replay, upd. apply and_iff_compat_l.
  revert x. induction h as [|[q y] u IH]; intro x; cbn [conditions path].
  - split; [auto | intros _ i H; inversion H].
  - rewrite <- (IH (advance x q)).
    split.
    + intro H. destruct (H _ (or_introl eq_refl)) as [A R].
      repeat split; try assumption. intros i Hi. apply H. now right.
    + intros [A [R K]] i [<-|I]; [split; assumption|apply K,I].
Qed.

Lemma conditions_next x h q y :
  conditions x (h ++ [(q,y)]) = conditions x h ++ [test (current x h) q y].
Proof.
  revert x. induction h as [|[a b] u IH]; intro x; simpl; [reflexivity|].
  now rewrite IH.
Qed.

Theorem next_candidates x h q y :
  same (candidates x (h ++ [(q,y)])) (upd (candidates x h) (test (current x h) q y)).
Proof.
  intro e. unfold candidates. rewrite conditions_next. rewrite (replay_append B (fun C => C) _ _ e).
  unfold upd. apply and_iff_compat_l. split.
  - intro H. exact (H _ (or_introl eq_refl)).
  - intros H i [<-|[]]. exact H.
Qed.

Theorem retain_actual x h q y e :
  B e -> path e (x e) h -> allowed e (current x h e) q ->
  readout e (current x h e) q = y -> candidates x (h ++ [(q,y)]) e.
Proof.
  intros Hb Hh A R. apply next_candidates, update_truth.
  - apply one_trajectory. auto.
  - now split.
Qed.

Context {L : Type} (law : E -> L).
Definition forecast x h q l :=
  image (fun e => readout e (current x h e) q)
    (fun e => candidates x h e /\ law e = l /\ allowed e (current x h e) q).

Theorem predicted_iff x h q y l :
  image law (candidates x (h ++ [(q,y)])) l <-> forecast x h q l y.
Proof.
  split; intros [e [H K]]; exists e.
  - apply next_candidates in H. destruct H as [C [A R]]. auto.
  - destruct H as [C [F A]]. split; [apply next_candidates; split; [exact C|now split]|exact F].
Qed.

Theorem exclusion_iff x h q y l :
  ~ image law (candidates x (h ++ [(q,y)])) l <-> ~ forecast x h q l y.
Proof. now rewrite predicted_iff. Qed.

Theorem informative_rejection x h q y l e :
  image law (candidates x h) l -> ~ forecast x h q l y ->
  candidates x (h ++ [(q,y)]) e ->
  exists P, knows law (candidates x (h ++ [(q,y)])) P /\
            ~ knows law (candidates x h) P /\ P (law e).
Proof.
  intros before miss actual.
  destruct (removed_value_gain law _ _ l before
    (proj2 (exclusion_iff x h q y l) miss)) as [P [H K]].
  exists P. split; [exact H|]. split; [exact K|exact (H e actual)].
Qed.

Theorem sole_law x h q y l :
  unique (image law (candidates x (h ++ [(q,y)]))) l <->
  forecast x h q l y /\ forall k, forecast x h q k y -> l = k.
Proof.
  unfold unique. rewrite predicted_iff. apply and_iff_compat_l.
  split; intros H k; specialize (H k); now rewrite predicted_iff in *.
Qed.

(* A finite successful execution carries its own stopping time. *)
Variable policy : Z1.Strategy Q Y L.
Inductive concludes (e : E) : S -> list (Q * Y) -> L -> Prop :=
| stop s h l : policy h = Z1.Say l -> concludes e s h l
| ask s h q l : policy h = Z1.Ask q -> allowed e s q ->
    concludes e (step e s q) (h ++ [(q,readout e s q)]) l -> concludes e s h l.

Variables (a b : E) (R : S -> S -> Prop).
Hypothesis stable : forall s t q, R s t -> allowed a s q -> allowed b t q ->
  readout a s q = readout b t q /\ R (step a s q) (step b t q).

Theorem adaptive_agreement s t h l k :
  R s t -> concludes a s h l -> concludes b t h k -> l = k.
Proof.
  intros related left. revert t related.
  induction left as [s h l D|s h q l D A _ IH]; intros t rel right;
    inversion right as [t' h' k' F|t' h' q' k' F U tail]; subst; try congruence.
  assert (q' = q) by congruence. subst q'.
  destruct (stable s t q rel A U) as [Eobs next].
  rewrite <- Eobs in tail. exact (IH _ next tail).
Qed.

Theorem no_identification s t h :
  R s t -> law a <> law b ->
  ~ (concludes a s h (law a) /\ concludes b t h (law b)).
Proof.
  intros rel diff [H K]. apply diff. exact (adaptive_agreement s t h _ _ rel H K).
Qed.
End Experiment.

Section Decisions.
Context {E : Type} (D : E -> Prop).
Definition empty_case := ~ exists e, D e.
Definition several := exists e f, D e /\ D f /\ e <> f.
Definition resolves {T : Type} (target : E -> T) := exists! v, image target D v.

Theorem no_empty_answer {T} (target : E -> T) :
  empty_case -> ~ resolves target.
Proof. intros H [v [[e [He _]] _]]. apply H. now exists e. Qed.

Theorem alternatives_exclusive :
  (empty_case -> ~ (exists! e, D e) /\ ~ several) /\
  ((exists! e, D e) -> ~ several).
Proof.
  split.
  - intro H. split.
    + intros [e [A _]]. apply H. now exists e.
    + intros [e [f [A _]]]. apply H. now exists e.
  - intros [e [_ U]] [a [b [A [B diff]]]]. apply diff.
    now rewrite <- (U a A), <- (U b B).
Qed.

Theorem finite_cases (xs : list E) :
  (forall e, D e -> In e xs) -> (forall e, D e \/ ~ D e) ->
  (forall e f : E, e = f \/ e <> f) ->
  empty_case \/ (exists! e, D e) \/ several.
Proof.
  intros cover dec eqd. destruct (finite_search D xs dec) as [[e [_ H]]|N].
  - right. destruct (finite_search (fun f => D f /\ e <> f) xs) as [[f [_ [K F]]]|N].
    + intro f. destruct (dec f), (eqd e f); tauto.
    + right. exists e,f. auto.
    + left. exists e. split; [exact H|]. intros f K.
      destruct (eqd e f); [assumption|]. exfalso. apply (N f (cover f K)). auto.
  - left. intros [e H]. exact (N e (cover e H) H).
Qed.

Theorem resolved_iff {T} (target : E -> T) :
  resolves target <->
  (exists e, D e) /\ (forall a b, D a -> D b -> target a = target b).
Proof.
  split.
  - intros [v [[e [De _]] U]]. split; [now exists e|].
    intros a b A B. transitivity v; [symmetry|]; apply U; [exists a|exists b]; auto.
  - intros [[e H] det].
    pose (p := fun u : {x | D x} => target (proj1_sig u)).
    pose (o := fun _ : {x | D x} => tt).
    assert (I : Reconstruction.invariant_property o p).
    { intros [a A] [b B] _. exact (det a b A B). }
    destruct (proj1 (Reconstruction.invariant_value o p) I tt)
      as [v [[[a A] [_ Eq]] U]].
    + exists (exist D e H). reflexivity.
    + exists v. split; [exists a; auto|]. intros z [b [B K]].
      apply U. exists (exist D b B). split; [reflexivity|exact K].
Qed.
End Decisions.
