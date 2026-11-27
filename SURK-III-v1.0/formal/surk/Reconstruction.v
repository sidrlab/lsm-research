(* SURK-I: constructive reconstruction on witnessed observations. *)
From Coq Require Import Init.Specif.
Section Static.
Context {X O Z : Type} (obs : X -> O) (p : X -> Z).
Definition indist (x y : X) : Prop := obs x = obs y.
Definition injective_obs : Prop := forall x y, indist x y -> x = y.
Definition invariant_property : Prop := forall x y, indist x y -> p x = p y.
Definition possible (o : O) (x : X) : Prop := obs x = o.
Definition witnessed_image : Type := { o : O & { x : X | obs x = o } }.
Definition reconstruct (w : witnessed_image) : X := proj1_sig (projT2 w).
Theorem unique_reconstruction : injective_obs <->
  forall o x y, possible o x -> possible o y -> x = y.
Proof.
 split.
 - intros H o x y Hx Hy. apply H. unfold indist, possible in *. congruence.
 - intros H x y E. apply (H (obs x)); [reflexivity | symmetry; exact E].
Qed.
Theorem decoder_implies_injective (d : O -> X) :
 (forall x, d (obs x) = x) -> injective_obs.
Proof.
 intros H x y E. unfold indist in E.
 rewrite <- (H x), <- (H y), E. reflexivity.
Qed.
Theorem witnessed_reconstruction : injective_obs ->
 forall (w : witnessed_image) x,
 obs x = projT1 w -> reconstruct w = x.
Proof.
 intros H [o [u Hu]] x Hx. simpl in *. apply H.
 change (obs u = obs x). exact (eq_trans Hu (eq_sym Hx)).
Qed.
Theorem invariant_value : invariant_property <->
 forall o, (exists x, possible o x) ->
 exists! z, exists x, possible o x /\ p x = z.
Proof.
 split.
 - intros H o [x Hx]. exists (p x). split.
   + exists x. split; [exact Hx|reflexivity].
   + intros z [y [Hy Hz]]. transitivity (p y).
     * apply H. unfold indist, possible in *. congruence.
     * exact Hz.
 - intros H x y E. unfold indist in E.
   assert (Hex : exists u, possible (obs x) u). { exists x. reflexivity. }
   destruct (H (obs x) Hex) as [z [Hz Hu]].
   assert (Hx : exists u, possible (obs x) u /\ p u = p x).
     { exists x. split; reflexivity. }
   assert (Hy : exists u, possible (obs x) u /\ p u = p y).
     { exists y. split; [symmetry; exact E | reflexivity]. }
   exact (eq_trans (eq_sym (Hu _ Hx)) (Hu _ Hy)).
Qed.
End Static.

Section Structure.
Context {X Y : Type} (f : X -> Y) (g : Y -> X)
 (R : X -> X -> Prop) (Q : Y -> Y -> Prop).
Theorem inverse_preserves_relation :
 (forall x, g (f x) = x) -> (forall y, f (g y) = y) ->
 (forall x x', R x x' <-> Q (f x) (f x')) ->
 forall y y', Q y y' <-> R (g y) (g y').
Proof.
 intros Hgf Hfg H y y'. specialize (H (g y) (g y')).
 rewrite !Hfg in H. split; [apply (proj2 H) | apply (proj1 H)].
Qed.
End Structure.
