From SURKII Require Import Interpretations.
Section Dynamics.
Context {X O A : Type} (i : X -> O) (step : A -> X -> X).
Definition congruent : Prop := forall a x y, ker i x y -> ker i (step a x) (step a y).
Theorem dynamics_necessary (d : A -> O -> O) :
  (forall a x, i (step a x) = d a (i x)) -> congruent.
Proof. intros H a x y E; unfold ker in *; now rewrite !H, E. Qed.
Theorem dynamics_with_section (s : O -> X) :
  (forall o, i (s o) = o) -> congruent ->
  exists d : A -> O -> O, forall a x, i (step a x) = d a (i x).
Proof.
  intros Hs H; exists (fun a o => i (step a (s o))); intros a x.
  apply (H a); unfold ker; symmetry; apply Hs.
Qed.
End Dynamics.
Section ContextRestriction.
Context {X : Type} (R : X -> X -> Prop) (B : X -> Prop).
Definition restricted (x y : {z : X | B z}) : Prop := R (proj1_sig x) (proj1_sig y).
Theorem restrict_stable (P : X -> Prop) :
  stable R P -> stable restricted (fun x => P (proj1_sig x)).
Proof. intros H x y E; apply H; exact E. Qed.
End ContextRestriction.
