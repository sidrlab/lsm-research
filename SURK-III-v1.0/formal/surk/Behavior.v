(* Deterministic, total Moore profile. No finiteness assumed in this file. *)
From Coq Require Import Lists.List Arith.PeanoNat Lia.
Import ListNotations.
Set Universe Polymorphism.
Record Moore (X A O : Type) := { out : X -> O; delta : X -> A -> X }.
Arguments out {X A O} _ _.
Arguments delta {X A O} _ _ _.
Section Behavior.
Context {X A O : Type} (M : Moore X A O).
Fixpoint run (x : X) (w : list A) : X :=
 match w with [] => x | a :: v => run (delta M x a) v end.
Definition observe (x : X) (w : list A) : O := out M (run x w).
Definition equiv (x y : X) : Prop := forall w, observe x w = observe y w.
Fixpoint depth (n : nat) (x y : X) : Prop :=
 match n with
 | 0 => out M x = out M y
 | S k => out M x = out M y /\ forall a, depth k (delta M x a) (delta M y a)
 end.
Theorem equiv_refl : forall x, equiv x x.
Proof. intros x w; reflexivity. Qed.
Theorem equiv_sym : forall x y, equiv x y -> equiv y x.
Proof. intros x y H w; symmetry; apply H. Qed.
Theorem equiv_trans : forall x y z, equiv x y -> equiv y z -> equiv x z.
Proof. intros x y z H K w; transitivity (observe y w); [apply H|apply K]. Qed.
Theorem equiv_output : forall x y, equiv x y -> out M x = out M y.
Proof. intros x y H; exact (H []). Qed.
Theorem equiv_step : forall x y, equiv x y -> forall a, equiv (delta M x a) (delta M y a).
Proof. intros x y H a w; exact (H (a :: w)). Qed.
Theorem stable_sound (R : X -> X -> Prop) :
 (forall x y, R x y -> out M x = out M y) ->
 (forall x y, R x y -> forall a, R (delta M x a) (delta M y a)) ->
 forall x y, R x y -> equiv x y.
Proof.
 intros Ho Hd x y H w. revert x y H.
 induction w as [|a w IH]; intros x y H.
 - exact (Ho x y H).
 - apply (IH (delta M x a) (delta M y a)). exact (Hd x y H a).
Qed.
Theorem depth_words : forall n x y, depth n x y <->
 forall w, length w <= n -> observe x w = observe y w.
Proof.
 induction n as [|n IH]; intros x y; split.
 - intros H [|a w] Hw; [exact H|simpl in Hw; lia].
 - intros H. exact (H [] (Nat.le_refl 0)).
 - intros [Ho Hs] [|a w] Hw.
   + exact Ho.
   + apply (proj1 (IH _ _) (Hs a) w). simpl in Hw. lia.
 - intros H. split.
   + apply (H []). simpl. apply Nat.le_0_l.
   + intros a. apply (proj2 (IH _ _)). intros w Hw.
     apply (H (a :: w)). simpl. lia.
Qed.
Theorem depth_monotone : forall n x y, depth (S n) x y -> depth n x y.
Proof.
 intros n x y H. apply (proj2 (depth_words n x y)). intros w Hw.
 apply (proj1 (depth_words (S n) x y) H w).
 eapply Nat.le_trans; [exact Hw|apply Nat.le_succ_diag_r].
Qed.
Theorem equiv_all_depths : forall x y, equiv x y <-> forall n, depth n x y.
Proof.
 intros x y; split.
 - intros H n. apply (proj2 (depth_words n x y)). intros w _. apply H.
 - intros H w. exact (proj1 (depth_words (length w) x y) (H (length w)) w (Nat.le_refl _)).
Qed.
Theorem stable_depth_exact : forall n,
 (forall x y, depth n x y -> depth (S n) x y) ->
 forall x y, depth n x y <-> equiv x y.
Proof.
 intros n H x y; split.
 - apply (stable_sound (depth n)).
   + intros u v E. apply (proj1 (depth_words n u v) E []). simpl. apply Nat.le_0_l.
   + intros u v E a. exact (proj2 (H u v E) a).
 - intros E. exact (proj1 (equiv_all_depths x y) E n).
Qed.
End Behavior.
