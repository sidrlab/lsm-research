From SURKVII Require Export Streams.
From SURKVII Require Import MachineModel.
Import ListNotations.
Import ListNotations.
From Stdlib Require Import Lia.
Set Universe Polymorphism.
Definition sumObs : Obs (pointed + stream) := fun w i =>
  match w with
  | inl l => match i with 0 => false | S j => read_point l j end
  | inr r => match i with 0 => true | S j => r j end end.
Definition leftFirst (w : pointed + stream) := match w with
  inl l => first_even l | inr _ => False end.
Definition rightQ (P : Pred stream) (w : pointed + stream) := match w with
  inl _ => False | inr x => P x end.
Definition tail_formula (p : form) := subst (fun i => Var (S i)) p.
Definition restrict_tag (b : bool) (p : form) :=
  subst (fun i => match i with 0 => Lit b | S j => Var j end) p.
Lemma tail_eval p w :
  ev (tail_formula p) (sumObs w) =
  match w with inl x => ev p (read_point x) | inr x => ev p x end.
Proof. unfold tail_formula; rewrite ev_subst; destruct w; reflexivity. Qed.
Lemma restrict_left p x : ev (restrict_tag false p) (read_point x) = ev p (sumObs (inl x)).
Proof. unfold restrict_tag; rewrite ev_subst; apply ev_local; intros [|i] _; reflexivity. Qed.
Lemma restrict_right p x : ev (restrict_tag true p) x = ev p (sumObs (inr x)).
Proof. unfold restrict_tag; rewrite ev_subst; apply ev_local; intros [|i] _; reflexivity. Qed.
Lemma pref_sum_left n x y :
  pref n (read_point x) (read_point y) -> pref (S n) (sumObs (inl x)) (sumObs (inl y)).
Proof. intros E [|i] L; [reflexivity|apply E; lia]. Qed.
Lemma pref_sum_right n x y :
  pref n x y -> pref (S n) (sumObs (inr x)) (sumObs (inr y)).
Proof. intros E [|i] L; [reflexivity|apply E; lia]. Qed.

(* VII-M04-01 *)
Theorem t02_three_strict : DecProp ->
  (LocalQ sumObs leftFirst /\ ~FiniteQ sumObs leftFirst) /\
  (StableQ sumObs (rightQ has_one) /\ ~LocalQ sumObs (rightQ has_one)) /\
  (DetQ sumObs (rightQ infinitely_one) /\ ~StableQ sumObs (rightQ infinitely_one)).
(* Gate by the tag; restrict a putative learner by substituting a constant
   tag and reindexing S i to i. Negative halves use C01, C02, C03. *)
Proof.
intro D. destruct c01_first_gap as [L F]. destruct (c03_inf D) as [Det St].
split.
- split.
  + intros [x|x].
    * destruct (L x) as [n N]. exists (S n). intros [y|y] E; simpl.
      -- apply N. intros i I'; apply (E (S i)); lia.
      -- specialize (E 0 ltac:(lia)); discriminate.
    * exists 1; intros [y|y] E; [specialize (E 0 ltac:(lia)); discriminate|tauto].
  + intros [p H]; apply F. exists (restrict_tag false p); intro x.
    unfold true_on; rewrite restrict_left; exact (H (inl x)).
- split.
  + split.
    * destruct (c02_classical D) as [h H].
      exists (fun n => Con (Var 0) (tail_formula (h n))). intros [x|x].
      -- exists 0; intros n _; simpl; intuition discriminate.
      -- destruct (H x) as [n N]; exists n. intros m M. simpl; rewrite tail_eval; apply N, M.
    * intro H; apply c02_not_local. intro x.
      destruct (H (inr x)) as [n N]. exists n; intros y E.
      apply (N (inr y)). eapply pref_weaken; [|apply pref_sum_right; exact E]; lia.
  + split.
    * intros [x|x] [y|y] E; simpl; try tauto;
      try (specialize (E 0); discriminate).
      apply (Det x y); intro i; apply (E (S i)).
    * intros [h H]; apply St. exists (fun n => restrict_tag true (h n)). intro x.
      destruct (H (inr x)) as [n N]; exists n. intros m M.
      change (ev (restrict_tag true (h m)) x = true <-> infinitely_one x).
      rewrite restrict_right; apply N, M.
Qed.
(* VII-M04-02 *)
Theorem t03_witness {W} (a : Obs W) P : DecProp ->
  (~ DetQ a P <-> exists w v, badpair a P w v).
Proof.
intro D; split.
- intro E. unfold DetQ in E. destruct (not_all_dec D _ E) as [w W'].
  destruct (not_all_dec D _ W') as [v V].
  destruct (D (eqs (a w) (a v))) as [F|F]; [|tauto].
  destruct (D (P w)) as [A|A], (D (P v)) as [B|B]; try tauto.
  + exists w,v; repeat split; auto.
  + exists v,w; repeat split; auto using eqs_sym.
- intros [w [v [E [A B]]]] H; apply B, (H w v E), A.
Qed.
Definition shared {W I} (a : I -> Obs W) (P : Pred W) :=
  exists w v, P w /\ ~P v /\ forall s, eqs (a s w) (a s v).
(* VII-M04-03 *)
Theorem t03_class {W I} (a : I -> Obs W) (P : Pred W) :
  shared a P -> forall s, ~ DetQ (a s) P.
Proof.
intros [w [v [A [B E]]]] s H; apply B, (H w v (E s)), A.
Qed.
(* VII-M04-04 *)
Theorem t03_union {W I} (a : I -> Obs W) (P : Pred W) : DecProp ->
  (shared a P <-> ~ (forall w v, (forall s, eqs (a s w) (a s v)) ->
                                      (P w <-> P v))).
Proof.
intro D; split.
- intros [w [v [A [B E]]]] H; apply B, (H w v E), A.
- intro E. destruct (not_all_dec D _ E) as [w W'].
  destruct (not_all_dec D _ W') as [v V].
  destruct (D (forall s, eqs (a s w) (a s v))) as [F|F]; [|tauto].
  destruct (D (P w)) as [A|A], (D (P v)) as [B|B]; try tauto.
  + exists w,v; auto.
  + exists v,w; repeat split; auto. intro s; apply eqs_sym, F.
Qed.
Definition xorP (w : bool * bool) := xorb (fst w) (snd w) = true.
Definition channels (s : bool) : Obs (bool * bool) :=
  fun w _ => if s then fst w else snd w.
(* VII-M04-05 *)
Theorem c04_swap_quantifiers :
  (forall s, ~ DetQ (channels s) xorP) /\ ~ shared channels xorP.
Proof.
split.
- intros [|] H.
  + pose proof (H (false,true) (false,false) ltac:(intro i; reflexivity)) as H'; simpl in H'; unfold xorP in H'; simpl in H'; intuition discriminate.
  + pose proof (H (true,false) (false,false) ltac:(intro i; reflexivity)) as H'; simpl in H'; unfold xorP in H'; simpl in H'; intuition discriminate.
- intros [[u v] [[x y] [A [B E]]]].
  pose proof (E true 0) as E1; pose proof (E false 0) as E2.
  cbn [channels fst snd] in E1, E2; subst x y; contradiction.
Qed.
Definition separates {W} (a : Obs W) := forall w v, eqs (a w) (a v) -> w = v.
(* VII-M04-06 *)
Theorem t03_cardinal {W : Type} :
  (exists a : Obs W, separates a) <->
  exists f : W -> stream, forall w v, eqs (f w) (f v) -> w = v.
Proof.
unfold separates, Obs; tauto.
Qed.
(* VII-M04-07 *)
Lemma particular_question {W} (P : Pred W) : DecProp -> exists a : Obs W, FiniteQ a P.
Proof.
intro D; exists (fun w _ => truth_bit D (P w)).
exists (Var 0); intro w; apply truth_bit_spec.
Qed.
Definition adaptive := (list bool -> option nat)%type.
Fixpoint transcript (x : stream) (policy : adaptive) (fuel : nat) (past : list bool)
  : list bool :=
  match fuel with 0 => past | S n =>
    match policy past with None => past | Some k => transcript x policy n (past ++ [x k]) end end.
(* VII-M04-08 *)
Lemma t03_adaptive x y policy n past : eqs x y ->
  transcript x policy n past = transcript y policy n past.
Proof.
intro E; revert past; induction n as [|n IH]; intro past; simpl; auto.
destruct (policy past) as [k|]; auto. rewrite E; apply IH.
Qed.
(* For |W|=continuum add the following genuine counting/diagonal obligation.
   Code learner sequences by streams using prefix-free natural codes for
   finite formulas; decode malformed names to a constant learner. *)
Definition learner_name (h : nat -> form) : stream :=
  fun i => let '(n,k) := unpack i in Nat.eqb (fcode (h n)) k.
Lemma learner_name_inj h j : eqs (learner_name h) (learner_name j) ->
    forall n, h n = j n.
Proof.
  intros E n. specialize (E (pack n (fcode (h n)))).
  unfold learner_name in E. rewrite pair_codec, Nat.eqb_refl in E.
  symmetry in E; apply Nat.eqb_eq in E.
  pose proof (code_roundtrip (h n)) as H. rewrite <- E, code_roundtrip in H; congruence.
Qed.

(* VII-M04-09 *)
Theorem t03_many_targets {W} (a : Obs W) : DecProp -> CountChoice -> separates a ->
  (exists g : W -> stream, forall x, exists w, eqs (g w) x) ->
  exists P, DetQ a P /\ ~ StableQ a P.
Proof.
intros D C Sep [g G].
pose (P := fun w => ~ exists h, eqs (g w) (learner_name h) /\
  exists N, forall n, N <= n -> ev (h n) (a w) = true).
exists P. split; [intros w v E; rewrite (Sep w v E); tauto|].
intros [h H]. destruct (G (learner_name h)) as [w W'].
destruct (H w) as [N HN].
assert (No : P w -> False).
{ intro T; apply T; exists h; split; auto. exists N; intros n L; apply (HN n L), T. }
apply No. intros [j [J [M A]]]. apply No, (HN (Nat.max M N) ltac:(lia)).
rewrite (learner_name_inj h j (eqs_trans _ _ _ (eqs_sym _ _ W') J)).
apply A; lia.
Qed.

(* VII-M04-10 *)
Lemma hidden_bit_shared :
  shared (fun s (w : (bool * bool) * bool) => channels s (fst w))
         (fun w => snd w = true).
Proof.
exists ((false,false),true), ((false,false),false).
repeat split; try discriminate.
Qed.
(* VII-M04-11 *)
Lemma t03_separate_pair {W : Type} (w v : W) : DecProp -> w <> v ->
  exists a : Obs W, a w 0 <> a v 0.
(* A singleton membership test separates any prescribed distinct pair. *)
Proof.
intros D E. exists (fun u _ => truth_bit D (u = w)).
intro H. assert (A : truth_bit D (w = w) = true) by (apply truth_bit_spec; reflexivity).
rewrite H in A; apply truth_bit_spec in A; auto.
Qed.
