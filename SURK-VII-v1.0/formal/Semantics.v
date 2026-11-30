From SURKVII Require Export Language.
Import ListNotations.
From Stdlib Require Import Lia.
Set Universe Polymorphism.
Definition true_on {W} (a : Obs W) f : Pred W := fun w => ev f (a w) = true.
Definition FiniteQ {W} (a : Obs W) (P : Pred W) :=
  exists f, sameP (true_on a f) P.
Definition LocalQ {W} (a : Obs W) (P : Pred W) :=
  forall w, exists n, forall v, pref n (a w) (a v) -> (P w <-> P v).
Definition settles {W} (a : Obs W) (P : Pred W) (h : nat -> form) :=
  forall w, exists N, forall n, N <= n -> (ev (h n) (a w) = true <-> P w).
Definition StableQ {W} (a : Obs W) (P : Pred W) := exists h, settles a P h.
Definition DetQ {W} (a : Obs W) (P : Pred W) :=
  forall w v, eqs (a w) (a v) -> (P w <-> P v).
Definition RelOpen {W} (a : Obs W) (K U : Pred W) :=
  forall w, K w -> U w -> exists n, forall v,
    K v -> pref n (a w) (a v) -> U v.
Definition OpenQ {W} (a : Obs W) (U : Pred W) := RelOpen a whole U.
Definition RClosed {W} (a : Obs W) (K U : Pred W) := RelOpen a K (negP U).
Definition ClosedQ {W} (a : Obs W) (U : Pred W) := RClosed a whole U.
Definition RSigma {W} (a : Obs W) (K U : Pred W) :=
  exists H : nat -> Pred W, (forall j, RClosed a K (H j)) /\
    forall w, K w -> (U w <-> exists j, H j w).
Definition RDelta {W} (a : Obs W) (K U : Pred W) :=
  RSigma a K U /\ RSigma a K (negP U).
Definition Compact {W} (a : Obs W) (K : Pred W) :=
  forall U : list bool -> Prop,
    (forall w, K w -> exists u, U u /\ cylinder u (a w)) ->
    exists us : list (list bool), Forall U us /\
      forall w, K w -> exists u, In u us /\ cylinder u (a w).
Definition Realizes {W} (a : Obs W) : Pred stream :=
  fun x => exists w, eqs x (a w).
Definition SigmaCompact {W} (a : Obs W) :=
  exists L : nat -> Pred stream, (forall i, Compact full (L i) /\
    (forall x y, eqs x y -> (L i x <-> L i y))) /\
    sameP (Realizes a) (fun x => exists i, L i x).
Definition agrees_level {W} (H : Obs W -> Pred W -> Prop) (a b : Obs W) :=
  forall P, H a P <-> H b P.

Definition Lift {W} (a b : Obs W) (g : stream -> stream) :=
  forall w, eqs (g (a w)) (b w).
Definition ExtStream (g : stream -> stream) :=
  forall x y, eqs x y -> eqs (g x) (g y).
Definition bitcols {W} (H : Obs W -> Pred W -> Prop) (a q : Obs W) :=
  forall k, H a (atomP q k).
Definition badpair {W} (a : Obs W) (P : Pred W) w v :=
  eqs (a w) (a v) /\ P w /\ ~P v.
