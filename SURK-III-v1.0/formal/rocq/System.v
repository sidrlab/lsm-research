(* GSF-D01: transition reduct and typed structural signature. *)
From Coq Require Import Lists.List.
Set Universe Polymorphism.
Record TS (X L : Type) := {
  initial : X -> Prop;
  step : X -> L -> X -> Prop
}.
Arguments initial {X L} _ _.
Arguments step {X L} _ _ _ _.

Record System (P X K I O : Type) := {
  arity : K -> nat;
  relation : X -> K -> list P -> Prop;
  relation_arity : forall x k ps, relation x k ps -> length ps = arity k;
  positive_arity : forall k, 0 < arity k;
  silent_input : I;
  silent_output : O;
  dynamics : TS X (I * O);
  has_initial : exists x, initial dynamics x
}.
