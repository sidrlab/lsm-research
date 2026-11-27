(* Constructive statements about observations; no quotient axioms. *)
Definition ker {X Y : Type} (i : X -> Y) (x y : X) : Prop := i x = i y.
Definition refines {X A B : Type} (i : X -> A) (j : X -> B) : Prop :=
  forall x y, ker i x y -> ker j x y.
Definition joint {X A B : Type} (i : X -> A) (j : X -> B) (x : X) : A * B := (i x, j x).
Definition stable {X : Type} (R : X -> X -> Prop) (P : X -> Prop) : Prop :=
  forall x y, R x y -> (P x <-> P y).

Section Laws.
Context {X A B C : Type}.
Theorem refines_refl (i : X -> A) : refines i i.
Proof. intros x y H; exact H. Qed.
Theorem refines_trans (i : X -> A) (j : X -> B) (k : X -> C) :
  refines i j -> refines j k -> refines i k.
Proof. intros H1 H2 x y H; apply H2, H1, H. Qed.
Theorem postprocess_loss (i : X -> A) (f : A -> B) : refines i (fun x => f (i x)).
Proof. intros x y H; unfold ker in *; now rewrite H. Qed.
Theorem joint_kernel (i : X -> A) (j : X -> B) x y :
  ker (joint i j) x y <-> ker i x y /\ ker j x y.
Proof.
  unfold ker, joint; split.
  - intro H; split; [exact (f_equal fst H)|exact (f_equal snd H)].
  - intros [H1 H2]; now rewrite H1, H2.
Qed.
Theorem joint_universal (i : X -> A) (j : X -> B) (k : X -> C) :
  refines k (joint i j) <-> refines k i /\ refines k j.
Proof.
  split.
  - intro H; split; intros x y E; pose proof (H x y E) as J; apply joint_kernel in J.
    + exact (proj1 J).
    + exact (proj2 J).
  - intros [H1 H2] x y E; apply joint_kernel; split; [apply H1|apply H2]; exact E.
Qed.
Theorem stable_refinement (i : X -> A) (j : X -> B) (P : X -> Prop) :
  refines i j -> stable (ker j) P -> stable (ker i) P.
Proof. intros H S x y E; apply S, H, E. Qed.
Theorem joint_redundant (i : X -> A) (j : X -> B) :
  refines i j <-> refines i (joint i j).
Proof.
  split.
  - intros H x y E; apply joint_kernel; split; [exact E|apply H; exact E].
  - intros H x y E; pose proof (H x y E) as J; apply joint_kernel in J; exact (proj2 J).
Qed.
(* An explicit section is sufficient; no choice principle is assumed. *)
Theorem factor_with_section (i : X -> A) (j : X -> B) (s : A -> X) :
  (forall a, i (s a) = a) -> refines i j ->
  exists f : A -> B, forall x, j x = f (i x).
Proof.
  intros Hs H; exists (fun a => j (s a)); intro x.
  apply H; unfold ker; symmetry; apply Hs.
Qed.
End Laws.
