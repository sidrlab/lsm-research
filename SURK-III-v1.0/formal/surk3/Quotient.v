From SURKIII Require Import Maps.
Definition fiber_stable {A Q : Type} (R : A -> A -> Prop) (q : A -> Q) : Prop :=
  forall x x' y y', q x = q x' -> q y = q y' -> (R x y <-> R x' y').
Definition exact_rel {A Q : Type} (R : A -> A -> Prop) (q : A -> Q)
  (S : Q -> Q -> Prop) : Prop := forall x y, R x y <-> S (q x) (q y).
Definition image_rel {A Q : Type} (R : A -> A -> Prop) (q : A -> Q)
  (u v : Q) : Prop := exists x y, q x = u /\ q y = v /\ R x y.
Theorem exact_requires_stable {A Q : Type} (R : A -> A -> Prop) (q : A -> Q)
  (S : Q -> Q -> Prop) : exact_rel R q S -> fiber_stable R q.
Proof.
  intros H x x' y y' E F. pose proof (H x y) as H1.
  pose proof (H x' y') as H2. rewrite E, F in H1. tauto.
Qed.
Theorem stable_exact_image {A Q : Type} (R : A -> A -> Prop) (q : A -> Q) :
  fiber_stable R q -> exact_rel R q (image_rel R q).
Proof.
  intros H x y; split.
  - intro V; exists x,y; repeat split; assumption || reflexivity.
  - intros [a [b [E [F V]]]]; apply (proj1 (H a x b y E F)); exact V.
Qed.
Theorem exact_unique_on_onto {A Q : Type} (R : A -> A -> Prop) (q : A -> Q)
  (S T : Q -> Q -> Prop) : onto q -> exact_rel R q S -> exact_rel R q T ->
  forall u v, S u v <-> T u v.
Proof.
  intros Hs HS HT u v. destruct (Hs u) as [x E]; destruct (Hs v) as [y F].
  subst u; subst v. specialize (HS x y); specialize (HT x y); tauto.
Qed.
