From Stdlib Require Import Bool Ring Field_theory.
From SURKVI Require Import Joint.

(* The endpoint types are separate sorts, including when both use the same
   indices.  Off-support values of F impose no equations on u and v. *)
Definition separable {A S K : Type} (plus : K -> K -> K)
    (E : A -> S -> Prop) (F : A -> S -> K) :=
  exists u v, forall a s, E a s -> F a s = plus (u a) (v s).

Definition full_square (_ _ : bool) : Prop := True.
Definition all_worlds (_ : bool * bool) : Prop := True.

Inductive index3 := i0 | i1 | i2.

Definition hexagon (a s : index3) : Prop :=
  match a, s with
  | i0, i0 | i1, i0 | i1, i1 | i2, i1 | i2, i2 | i0, i2 => True
  | _, _ => False
  end.

Theorem c03_no_rectangle a b s t :
  hexagon a s -> hexagon a t -> hexagon b s -> hexagon b t ->
  a = b \/ s = t.
Proof. destruct a, b, s, t; cbn; intuition. Qed.

Definition delete_corner (a0 s0 a s : bool) := (a,s) <> (a0,s0).

(* After deleting (a0,s0), the four vertices occur in the path
   a0 -- negb s0 -- negb a0 -- s0, alternating between the sorts. *)
Theorem c04_remaining_path a0 s0 :
  a0 <> negb a0 /\ s0 <> negb s0 /\
  forall a s, delete_corner a0 s0 a s <->
    (a = a0 /\ s = negb s0) \/ (a = negb a0 /\ s = negb s0) \/
    (a = negb a0 /\ s = s0).
Proof.
  destruct a0, s0; repeat split; try discriminate;
    destruct a, s; cbv; intuition congruence.
Qed.

Definition matching (a s : bool * bool) : Prop := a = s.

Theorem c05_image_is_square a s :
  exists x y, matching x y /\ fst x = a /\ snd y = s.
Proof. exists (a,s), (a,s); repeat split. Qed.

Section RingExamples.
  Context {K : Type} (zero one : K) (plus times minus : K -> K -> K)
    (opp : K -> K) (laws : ring_theory zero one plus times minus opp eq).
  Add Ring example_ring : laws.
  Local Infix "+" := plus.
  Local Infix "-" := minus.
  Local Notation "- x" := (opp x).

  Definition bit_value (b : bool) := if b then one else zero.
  Definition bit_sum (a s : bool) := bit_value a + bit_value s.
  Definition xor_value (a s : bool) := bit_value (xorb a s).

  Theorem c01_strict_sum (nontrivial : one <> zero) :
    let target := fun w : bool * bool => bit_sum (fst w) (snd w) in
    determines target (pair_obs fst snd) all_worlds /\
    witness target fst all_worlds /\ witness target snd all_worlds /\
    separable plus full_square bit_sum.
  Proof.
    cbv zeta; split.
    - intros [a s] [b t] _ _ E. inversion E; reflexivity.
    - split.
      + exists (false,false), (false,true). repeat split.
        cbv [bit_sum bit_value fst snd]. intro H. apply nontrivial.
        ring_simplify in H. symmetry; exact H.
      + split.
        * exists (false,false), (true,false). repeat split.
          cbv [bit_sum bit_value fst snd]. intro H. apply nontrivial.
          ring_simplify in H. symmetry; exact H.
        * exists bit_value, bit_value. reflexivity.
  Qed.

  Definition square_contrast (F : bool -> bool -> K) :=
    F false false - F false true - F true false + F true true.

  Lemma square_contrast_separable F :
    separable plus full_square F -> square_contrast F = zero.
  Proof.
    intros [u [v H]]. unfold square_contrast.
    rewrite (H false false I), (H false true I), (H true false I), (H true true I).
    ring.
  Qed.

  Theorem c02_xor_contrast : square_contrast xor_value = -(one + one).
  Proof. cbv [square_contrast xor_value bit_value xorb]; ring. Qed.

  Theorem c02_xor_nonadditive (two_nonzero : one + one <> zero) :
    ~ separable plus full_square xor_value.
  Proof.
    intro H. apply square_contrast_separable in H. rewrite c02_xor_contrast in H.
    apply two_nonzero. replace (one + one) with (-(-(one + one))) by ring.
    rewrite H; ring.
  Qed.

  Definition hex_weight (a s : index3) :=
    match a, s with i0, i0 => one | _, _ => zero end.

  Definition hex_circulation (F : index3 -> index3 -> K) :=
    F i0 i0 - F i1 i0 + F i1 i1 - F i2 i1 + F i2 i2 - F i0 i2.

  Theorem c03_cycle_weight : hex_circulation hex_weight = one.
  Proof. cbv [hex_circulation hex_weight]; ring. Qed.

  Theorem c03_hex_nonadditive (nontrivial : one <> zero) :
    ~ separable plus hexagon hex_weight.
  Proof.
    intros [u [v H]]. apply nontrivial. rewrite <- c03_cycle_weight.
    unfold hex_circulation.
    rewrite (H i0 i0 I), (H i1 i0 I), (H i1 i1 I),
            (H i2 i1 I), (H i2 i2 I), (H i0 i2 I).
    ring.
  Qed.

  Theorem c04_all_weights_after_deletion a0 s0 F :
    separable plus (delete_corner a0 s0) F.
  Proof.
    exists (fun a => F a (negb s0)),
           (fun s => F (negb a0) s - F (negb a0) (negb s0)).
    intros a s E. apply (proj1 (proj2 (proj2 (c04_remaining_path a0 s0)) a s)) in E.
    destruct E as [[-> ->]|[[-> ->]|[-> ->]]]; ring.
  Qed.

  Definition matching_weight (a _ : bool * bool) := xor_value (fst a) (snd a).

  Theorem c05_matching_compression (two_nonzero : one + one <> zero) :
    separable plus matching matching_weight /\
    (forall a s, matching a s -> matching_weight a s = xor_value (fst a) (snd s)) /\
    ~ separable plus full_square xor_value.
  Proof.
    split.
    - exists (fun a => xor_value (fst a) (snd a)), (fun _ => zero).
      intros a s _. unfold matching_weight. ring.
    - split.
      + intros a s ->. reflexivity.
      + apply c02_xor_nonadditive; exact two_nonzero.
  Qed.
End RingExamples.

(* In the field with two elements, negation and inversion are the identity,
   with the usual total convention for the inverse of zero. *)
Theorem c02_F2_field :
  field_theory false true xorb andb xorb (fun b => b) andb (fun b => b) eq.
Proof.
  constructor.
  - exact BoolTheory.
  - discriminate.
  - reflexivity.
  - intros [|] H; [reflexivity | contradiction].
Qed.

Theorem c02_xor_over_F2 : separable xorb full_square (xor_value false true).
Proof. exists (fun a => a), (fun s => s). intros [|] [|] _; reflexivity. Qed.
