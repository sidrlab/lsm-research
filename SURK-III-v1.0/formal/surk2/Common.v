From SURKII Require Import Interpretations.
Section Common.
Context {X : Type} (R S : X -> X -> Prop).
(* Reflexive, symmetric, transitive closure of the union. *)
Inductive common : X -> X -> Prop :=
| c_refl : forall x, common x x
| c_left : forall x y, R x y -> common x y
| c_right : forall x y, S x y -> common x y
| c_sym : forall x y, common x y -> common y x
| c_trans : forall x y z, common x y -> common y z -> common x z.

Theorem common_least (T : X -> X -> Prop) :
  (forall x, T x x) -> (forall x y, T x y -> T y x) ->
  (forall x y z, T x y -> T y z -> T x z) ->
  (forall x y, R x y -> T x y) -> (forall x y, S x y -> T x y) ->
  forall x y, common x y -> T x y.
Proof.
  intros Hr Hs Ht Hl Hq x y H; induction H; eauto.
Qed.
Theorem stable_common (P : X -> Prop) :
  stable common P <-> stable R P /\ stable S P.
Proof.
  split.
  - intro H; split.
    + intros x y E; apply H; apply c_left; exact E.
    + intros x y E; apply H; apply c_right; exact E.
  - intros [HR HS] x y H; induction H.
    + split; trivial.
    + apply HR; assumption.
    + apply HS; assumption.
    + tauto.
    + tauto.
Qed.
End Common.
