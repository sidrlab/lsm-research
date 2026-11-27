From GSF Require Import System.
Set Universe Polymorphism.
Section ExactAbstraction.
Context {X Q L : Type} (S : TS X L) (q : X -> Q).
Definition next (x : X) (a : L) (z : Q) : Prop :=
  exists y, step S x a y /\ q y = z.
Definition stable_fibers : Prop :=
  forall x y a z, q x = q y -> (next x a z <-> next y a z).
Definition exact_step (r : Q -> L -> Q -> Prop) : Prop :=
  forall x a z, r (q x) a z <-> next x a z.
Definition canonical_step (u : Q) (a : L) (z : Q) : Prop :=
  exists x, q x = u /\ next x a z.

Theorem T04_exact : stable_fibers <-> exists r, exact_step r.
Proof.
  split.
  - intros H. exists canonical_step. intros x a z. split.
    + intros [y [E Hy]]. exact (proj1 (H y x a z E) Hy).
    + intros Hx. exists x. split; [reflexivity | exact Hx].
  - intros [r H] x y a z E. split.
    + intros Hx. apply (proj1 (H y a z)). rewrite <- E.
      exact (proj2 (H x a z) Hx).
    + intros Hy. apply (proj1 (H x a z)). rewrite E.
      exact (proj2 (H y a z) Hy).
Qed.

Theorem T04_unique (surj : forall u, exists x, q x = u)
    (r s : Q -> L -> Q -> Prop) :
  exact_step r -> exact_step s -> forall u a z, r u a z <-> s u a z.
Proof.
  intros Hr Hs u a z. destruct (surj u) as [x E]. subst u.
  split.
  - intros H. exact (proj2 (Hs x a z) (proj1 (Hr x a z) H)).
  - intros H. exact (proj2 (Hr x a z) (proj1 (Hs x a z) H)).
Qed.
Definition abstract_initial (u : Q) : Prop := exists x, initial S x /\ q x = u.
Definition quotient_system : TS Q L :=
  {| initial := abstract_initial; step := canonical_step |}.
End ExactAbstraction.
