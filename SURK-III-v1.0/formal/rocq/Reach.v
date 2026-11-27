From GSF Require Import System.
Set Universe Polymorphism.
Section Reachability.
Context {X L : Type} (S : TS X L).
Inductive reachable : X -> Prop :=
| reach_initial : forall x, initial S x -> reachable x
| reach_step : forall x a y, reachable x -> step S x a y -> reachable y.

Theorem T01_invariant (J : X -> Prop) :
  (forall x, initial S x -> J x) ->
  (forall x a y, J x -> step S x a y -> J y) ->
  forall x, reachable x -> J x.
Proof.
  intros Hinit Hstep x Hreach.
  induction Hreach as [x Hx | x a y Hr IH Hxy].
  - exact (Hinit x Hx).
  - exact (Hstep x a y IH Hxy).
Qed.
End Reachability.
Arguments reachable {X L} S _.
