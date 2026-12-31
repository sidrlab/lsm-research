(* The pre-sampling triples of 2.04, in the required output order. *)
From Stdlib Require Import Lists.List.
From SURKV Require Import Epistemic.
From SURKIX Require Import Laws.
Import ListNotations.

Definition Body := (nat * nat * nat)%type.
Definition bodies : list Body :=
  [(4,1,1); (4,2,1); (4,2,2); (4,3,1); (4,3,2); (4,3,3);
   (6,1,1); (6,2,1); (6,2,2); (6,3,1); (6,3,2); (6,3,3)].
Definition mass (w : Body) := let '(a,b,c) := w in 4 * (a+b+c).
Definition sample (w : Body) := fst (fst w).
Definition uniform (w : Body) := snd (fst w) = snd w.
Inductive Law := L0 | L1.
Inductive Probe := Weigh | First | Second | Third.
Definition Pair := (Law * Body)%type.
Definition prior (e : Pair) := In (snd e) bodies /\ (fst e = L1 \/ uniform (snd e)).
Definition reading (w : Body) q :=
  match q with
  | Weigh => mass w | First => sample w
  | Second => snd (fst w) | Third => snd w
  end.
(* Static readings of the initial object. No post-extraction probe is used. *)
Definition survivors := candidates (fun _ _ _ => True)
  (fun _ => reading) (fun _ s _ => s) prior (@snd Law Body).
Definition recordMP (m p : nat) := [(Weigh,m);(First,p)].

Lemma fits_record l w m p :
  survivors (recordMP m p) (l,w) <->
  prior (l,w) /\ mass w = m /\ sample w = p.
Proof.
  unfold survivors. rewrite one_trajectory. cbn [recordMP path reading snd]. tauto.
Qed.

Ltac rows w H :=
  change (In w bodies) in H;
  cbn [In bodies] in H;
  repeat (destruct H as [H|H]; [subst w|]); try contradiction.

Theorem object_without_law :
  let D := survivors (recordMP 32 6) in
  unique (image snd D) (6,1,1) /\ several (image fst D) /\ ~ resolves D fst.
Proof.
  cbn zeta.
  assert (both : forall l, survivors (recordMP 32 6) (l,(6,1,1))).
  { intro l. apply fits_record. split; [split; [simpl; auto 10|right; reflexivity]|auto]. }
  assert (two : several (image fst (survivors (recordMP 32 6)))).
  { exists L0,L1. split; [exists (L0,(6,1,1)); auto|].
    split; [exists (L1,(6,1,1)); auto|discriminate]. }
  split.
  - split; [exists (L0,(6,1,1)); auto|].
    intros z [[l w] [H <-]]. apply fits_record in H.
    destruct H as [[I _] [M P]]. rows w I; reflexivity || discriminate.
  - split; [exact two|]. intro U.
    exact (proj2 (alternatives_exclusive _) U two).
Qed.

Lemma mass_only l w m :
  survivors [(Weigh,m)] (l,w) <-> prior (l,w) /\ mass w = m.
Proof. unfold survivors. rewrite one_trajectory. cbn [path reading snd]. tauto. Qed.

Theorem law_without_object :
  let D := survivors [(Weigh,36)] in
  unique (image fst D) L1 /\ several (image snd D) /\ ~ resolves D snd.
Proof.
  cbn zeta.
  assert (a : survivors [(Weigh,36)] (L1,(4,3,2))).
  { apply mass_only. split; [split; [simpl; auto 8|now left]|reflexivity]. }
  assert (b : survivors [(Weigh,36)] (L1,(6,2,1))).
  { apply mass_only. split; [split; [simpl; auto 10|now left]|reflexivity]. }
  assert (two : several (image snd (survivors [(Weigh,36)]))).
  { exists (4,3,2),(6,2,1). split; [exists (L1,(4,3,2)); auto|].
    split; [exists (L1,(6,2,1)); auto|discriminate]. }
  split.
  - split; [exists (L1,(4,3,2)); auto|].
    intros z [[l w] [H <-]]. apply mass_only in H.
    destruct H as [[I [<-|U]] M]; [reflexivity|].
    rows w I; discriminate.
  - split; [exact two|]. intro U.
    exact (proj2 (alternatives_exclusive _) U two).
Qed.

Theorem single_explanation :
  unique (survivors (recordMP 36 4)) (L1,(4,3,2)).
Proof.
  split.
  - apply fits_record. split; [split; [simpl; auto 8|now left]|auto].
  - intros [l w] H. apply fits_record in H.
    destruct H as [[I [L|U]] [M P]]; cbn [fst] in *.
    + subst l. rows w I; reflexivity || discriminate.
    + rows w I; discriminate.
Qed.

Theorem incompatible_readings :
  image fst (survivors [(Weigh,28)]) L1 /\
  image fst (survivors [(First,6)]) L1 /\ empty_case (survivors (recordMP 28 6)).
Proof.
  split.
  - exists (L1,(4,2,1)). split; [apply mass_only|reflexivity].
    split; [split; [simpl; auto|now left]|reflexivity].
  - split.
    + exists (L1,(6,1,1)). split; [unfold survivors; apply one_trajectory|reflexivity].
      split; [split; [simpl; auto 10|now left]|repeat split].
    + intros [[l w] H]. apply fits_record in H.
      destruct H as [[I _] [M P]]. rows w I; discriminate.
Qed.

Theorem held_out_second :
  unique (survivors [(Weigh,32);(Second,3)]) (L1,(4,3,1)).
Proof.
  split.
  - unfold survivors. apply one_trajectory.
    split; [split; [simpl; auto 8|now left]|repeat split].
  - intros [l w] H. unfold survivors in H. apply one_trajectory in H.
    destruct H as [[I [L|U]] [_ [M [_ [P _]]]]]; cbn [fst] in *.
    + subst l. rows w I; reflexivity || discriminate.
    + rows w I; discriminate.
Qed.

(* The two readings must follow the same changing state. *)
Theorem toggle_history :
  let D := candidates (fun _ _ _ => True) (fun (_ : unit) s (_ : unit) => s)
                      (fun _ s _ => negb s) (fun _ => True) (fun _ => false) in
  D [(tt,false);(tt,true)] tt /\ ~ D [(tt,false);(tt,false)] tt.
Proof.
  cbn zeta. rewrite !one_trajectory. split; [repeat split|].
  intros [_ [_ [_ [_ [H _]]]]]. discriminate.
Qed.
