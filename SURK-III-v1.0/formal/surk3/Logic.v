From Coq Require Import Arith.PeanoNat.
From SURKIII Require Import Maps.

Inductive ep : Type :=
| ETrue | EFalse | ERel (i j : nat) | EEq (i j : nat)
| EAnd (p q : ep) | EOr (p q : ep) | EExists (i : nat) (p : ep).
Definition upd {A : Type} (v : nat -> A) (i : nat) (a : A) : nat -> A :=
  fun j => if Nat.eq_dec j i then a else v j.
Fixpoint sat {A : Type} (R : A -> A -> Prop) (v : nat -> A) (p : ep) : Prop :=
  match p with
  | ETrue => True | EFalse => False
  | ERel i j => R (v i) (v j) | EEq i j => v i = v j
  | EAnd p q => sat R v p /\ sat R v q
  | EOr p q => sat R v p \/ sat R v q
  | EExists i p => exists a, sat R (upd v i a) p
  end.
Theorem ep_transfer {A B : Type} (R : A -> A -> Prop) (S : B -> B -> Prop)
  (f : A -> B) (H : hom R S f) (p : ep) :
  forall (v : nat -> A) (w : nat -> B),
  (forall j, w j = f (v j)) -> sat R v p -> sat S w p.
Proof.
  induction p as [| |i j|i j|p IH q JH|p IH q JH|i p IH]; intros v w E V; simpl in *.
  - exact I.
  - contradiction.
  - rewrite (E i), (E j); apply H; exact V.
  - now rewrite (E i), (E j), V.
  - destruct V as [L M]; split; [eapply IH|eapply JH]; eauto.
  - destruct V as [L|M]; [left; eapply IH|right; eapply JH]; eauto.
  - destruct V as [a Ha]; exists (f a).
    eapply IH with (v := upd v i a).
    + intro j; unfold upd; destruct (Nat.eq_dec j i); [reflexivity|apply E].
    + exact Ha.
Qed.

Inductive qf : Type :=
| QRel (i j : nat) | QEq (i j : nat) | QNot (p : qf) | QAnd (p q : qf).
Fixpoint qsat {A : Type} (R : A -> A -> Prop) (v : nat -> A) (p : qf) : Prop :=
  match p with
  | QRel i j => R (v i) (v j) | QEq i j => v i = v j
  | QNot p => ~ qsat R v p | QAnd p q => qsat R v p /\ qsat R v q
  end.
Theorem qf_transfer {A B : Type} (R : A -> A -> Prop) (S : B -> B -> Prop)
  (f : A -> B) (H : emb R S f) (p : qf) :
  forall v w, (forall j, w j = f (v j)) -> (qsat R v p <-> qsat S w p).
Proof.
  destruct H as [Inj Rel].
  induction p as [i j|i j|p IH|p IH q JH]; intros v w E; simpl.
  - rewrite (E i), (E j); apply Rel.
  - rewrite (E i), (E j); split; intro H; [now rewrite H|apply Inj; exact H].
  - specialize (IH v w E); tauto.
  - specialize (IH v w E); specialize (JH v w E); tauto.
Qed.

(* Robust transfer, with a common target carrier and explicit nonempty context. *)
Theorem robust_transfer {A B H : Type} (R : A -> A -> Prop)
  (S : H -> B -> B -> Prop) (f : H -> A -> B) (p : ep) (v : nat -> A)
  (valid : H -> Prop) (actual : H) :
  valid actual -> (forall h, valid h -> hom R (S h) (f h)) -> sat R v p ->
  sat (S actual) (fun j => f actual (v j)) p.
Proof.
  intros Ha Hm Hp; eapply ep_transfer with (v := v) (f := f actual).
  - apply Hm; exact Ha.
  - intro j; reflexivity.
  - exact Hp.
Qed.
