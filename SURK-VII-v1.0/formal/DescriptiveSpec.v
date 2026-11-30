From SURKVII Require Export Semantics.
From Stdlib Require Import Lia.
Set Universe Polymorphism.
Definition extset (K : Pred stream) := forall x y, eqs x y -> (K x <-> K y).
Definition cont_on (K : Pred stream) (g : stream -> stream) :=
  forall x, K x -> forall k, exists n, forall y, K y ->
    pref n x y -> g x k = g y k.
Definition Pieces (K : Pred stream) (g : stream -> stream) :=
  exists H : nat -> Pred stream,
    (forall j, inclP (H j) K /\ RClosed full K (H j) /\
       extset (H j) /\ cont_on (H j) g) /\
    forall x, K x -> exists j, H j x.
Definition JRcompact : Prop := forall (K : Pred stream) (g : stream -> stream),
  extset K -> ExtStream g -> Compact full K ->
  (forall O, OpenQ full O -> RDelta full K (fun x => O (g x))) -> Pieces K g.
Definition DepChoice := forall (T : Type) (R : T -> T -> Prop),
  (forall x, exists y, R x y) -> forall a, exists f : nat -> T,
  f 0 = a /\ forall n, R (f n) (f (S n)).
