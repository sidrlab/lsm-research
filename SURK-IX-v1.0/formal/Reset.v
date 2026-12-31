(* Specialization to 2.04. Inputs count observations, not hidden worlds. *)
From Stdlib Require Import Lists.List Arith.PeanoNat Bool.Bool.
From SURKV Require Import Epistemic.
From SURKIX Require Import Laws Bodies Memory.
Import ListNotations.

Definition input (w : Body) := (mass w, sample w).
Definition input_eq (x y : nat * nat) : {x=y} + {x<>y}.
Proof. decide equality; apply Nat.eq_dec. Defined.
Definition trials := nodup input_eq (map input bodies).
Definition valid x := In x trials.
Definition required (x : nat * nat) :=
  filter (fun w => if input_eq (input w) x then true else false) bodies.

Theorem ten_inputs :
  NoDup trials /\ trials =
    [(24,4);(28,4);(32,4);(36,4);(40,4);(32,6);(36,6);(40,6);(44,6);(48,6)].
Proof. split; [apply NoDup_nodup|reflexivity]. Qed.

Lemma membership w x : In w (required x) <-> In w bodies /\ input w = x.
Proof.
  unfold required. rewrite filter_In. destruct (input_eq (input w) x); intuition discriminate.
Qed.

Theorem answer_projection m p w :
  In w (required (m,p)) <-> image snd (survivors (recordMP m p)) w.
Proof.
  rewrite membership. split.
  - intros [I E]. exists (L1,w). split; [apply fits_record|reflexivity].
    split; [split; [exact I|now left]|]. unfold input in E. now injection E.
  - intros [[l v] [H <-]]. apply fits_record in H.
    destruct H as [[I _] [M P]]. split; [exact I|]. unfold input. cbn [snd]. now rewrite M,P.
Qed.

Lemma distinct_answers x y :
  valid x -> required x = required y -> x = y.
Proof.
  unfold valid, trials. rewrite nodup_In, in_map_iff.
  intros [w [E I]] K. assert (T : In w (required x)) by (apply membership; auto).
  rewrite K, membership in T. now rewrite <- E, (proj2 T).
Qed.

Definition masses p :=
  nodup Nat.eq_dec (map fst (filter (fun x => Nat.eqb (snd x) p) trials)).

Lemma five_masses p : In p [4;6] -> length (masses p) = 5.
Proof. intros [<-|[<-|[]]]; reflexivity. Qed.

Lemma common_sample m p : In m (masses p) -> valid (m,p).
Proof.
  unfold masses. rewrite nodup_In, in_map_iff.
  intros [[n q] [E F]]. apply filter_In in F. destruct F as [I K].
  apply Nat.eqb_eq in K. cbn in E,K. now subst.
Qed.

Theorem five_states {M : Type} (mem : nat -> M) d p :
  In p [4;6] -> correct valid required mem d ->
  NoDup (map mem (masses p)) /\
  forall states, incl (map mem (masses p)) states -> 5 <= length states.
Proof.
  intros P D. rewrite <- (five_masses p P).
  apply (state_bound valid required mem d); [exact D|apply NoDup_nodup|].
  intros m n U V. destruct (Nat.eq_dec m n) as [E|N]; [now left|right].
  exists p. split; [apply common_sample,U|]. split; [apply common_sample,V|].
  intro K. apply N. exact (f_equal fst (distinct_answers _ _ (common_sample _ _ U) K)).
Qed.

(* 'output p a' permits failure (no a) but never a second completed answer.
   successes may omit any trials, e.g. on timeout or a wrong first list. *)
Theorem two_of_ten (output : nat -> list Body -> Prop) successes :
  NoDup successes -> incl successes trials ->
  (forall p a b, output p a -> output p b -> a = b) ->
  (forall x, In x successes -> output (snd x) (required x)) ->
  length successes <= 2.
Proof.
  intros N I det ok. apply (reset_bound required output successes [4;6]); try assumption.
  - intros p K. apply in_map_iff in K. destruct K as [x [<- F]].
    specialize (I x F). rewrite (proj2 ten_inputs) in I.
    repeat (destruct I as [<-|I]; [simpl; auto|]). contradiction.
  - intros x y U _ _ E. exact (distinct_answers _ _ (I x U) E).
Qed.

(* The separate continuation in 3.10 after the second answer. *)
Definition extra (x : (nat * nat) * bool) :=
  filter (fun w => Bool.eqb (Nat.eqb (snd (fst w)) (snd w)) (snd x))
    (required (fst x)).
Definition possible_extra x := extra x <> [].

Theorem keep_sample {M : Type} (mem : nat * nat -> M) d m :
  correct possible_extra extra mem d -> In m [32;36;40] ->
  mem (m,4) <> mem (m,6).
Proof.
  intros D I. apply (must_distinguish _ _ _ _ _ _ D).
  exists (negb (Nat.eqb m 36)). destruct I as [<-|[<-|[<-|[]]]];
    unfold possible_extra; repeat split; discriminate.
Qed.

(* The future relation of V-T08 and the actual ordered answer of 2.06. *)
Definition after_mass m w := In w bodies /\ mass w = m.

Theorem future_sample m n :
  same (image (joint (fun w => w) sample) (after_mass m))
       (image (joint (fun w => w) sample) (after_mass n)) <->
  forall test, same (answers after_mass (fun w => w) sample m test)
                    (answers after_mass (fun w => w) sample n test).
Proof. apply future_profile. Qed.

Theorem sample_list m p w :
  answers after_mass (fun v => v) sample m (fun y => y = p) w <->
  In w (required (m,p)).
Proof.
  rewrite membership. split.
  - intros [v [[[I M] P] <-]]. split; [exact I|]. unfold input. now rewrite M,P.
  - intros [I E]. unfold input in E. injection E as M P.
    exists w. repeat split; assumption.
Qed.
