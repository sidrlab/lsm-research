From Stdlib Require Import Lists.List Arith.PeanoNat.
From SURKIV Require Import Invariant Families.
Import ListNotations.
Set Universe Polymorphism.

Section Limits.
Context {X : Type}.
Definition descending (E : nat -> @rel X) :=
  forall n, sub (E (S n)) (E n).
Definition join_rel (A B : @rel X) := cl (cup A B).

Theorem limit_inclusion (E F : nat -> @rel X) :
  sub (join_rel (intersection E) (intersection F))
      (intersection (fun n => join_rel (E n) (F n))).
Proof.
  intros x y path n. revert x y path. apply cl_least; [apply cl_eqv |].
  intros x y [H|H]; apply ce; [left | right]; apply H.
Qed.

Lemma descending_sub E : descending E ->
  forall n m, n <= m -> sub (E m) (E n).
Proof.
  intros H n m le. induction le; [intros x y edge; exact edge |].
  intros x y edge. apply IHle, (H m), edge.
Qed.

(* Constructive finite stabilization uses a decision about the whole
   sequence of each pair: persistent membership or a witnessed exit.
   Deciding membership at each individual stage is a different premise. *)
Lemma uniform_stage E (pairs : list (X * X)) :
  descending E ->
  (forall x y, intersection E x y \/ exists n, ~ E n x y) ->
  exists n, forall x y, In (x,y) pairs -> E n x y -> intersection E x y.
Proof.
  intros desc decide. induction pairs as [|[a b] rest [n IH]].
  - exists 0. intros x y H; inversion H.
  - destruct (decide a b) as [always | [m exit]].
    + exists n. intros x y [same|later] edge.
      * inversion same; subst. exact always.
      * apply IH; assumption.
    + exists (Nat.max n m). intros x y [same|later] edge.
      * inversion same; subst. exfalso. apply exit.
        eapply (descending_sub E desc m); [apply Nat.le_max_r | exact edge].
      * apply IH; [exact later |]. eapply (descending_sub E desc n);
          [apply Nat.le_max_l | exact edge].
Qed.

Theorem stabilized_limit_equal (E F : nat -> @rel X) N :
  sub (E N) (intersection E) -> sub (F N) (intersection F) ->
  forall x y, join_rel (intersection E) (intersection F) x y <->
              intersection (fun n => join_rel (E n) (F n)) x y.
Proof.
  intros EN FN x y. split; [apply limit_inclusion |].
  intro all. specialize (all N). revert x y all.
  apply cl_least; [apply cl_eqv |].
  intros x y [H|H]; apply ce; [left; apply EN | right; apply FN]; exact H.
Qed.

Theorem finite_limit_equal (xs : list X) (E F : nat -> @rel X) :
  (forall x, In x xs) -> descending E -> descending F ->
  (forall x y, intersection E x y \/ exists n, ~ E n x y) ->
  (forall x y, intersection F x y \/ exists n, ~ F n x y) ->
  forall x y, join_rel (intersection E) (intersection F) x y <->
              intersection (fun n => join_rel (E n) (F n)) x y.
Proof.
  intros cover DE DF decideE decideF.
  pose proof (fun x y => in_prod xs xs x y (cover x) (cover y)) as pairs.
  destruct (uniform_stage E (list_prod xs xs) DE decideE) as [n EN].
  destruct (uniform_stage F (list_prod xs xs) DF decideF) as [m FM].
  apply (stabilized_limit_equal E F (Nat.max n m)).
  - intros x y H. apply EN; [apply pairs |].
    eapply (descending_sub E DE n); [apply Nat.le_max_l | exact H].
  - intros x y H. apply FM; [apply pairs |].
    eapply (descending_sub F DF m); [apply Nat.le_max_r | exact H].
Qed.
End Limits.

(* Recover the set-theoretic statement under its classical semantics.
   Excluded middle is an explicit theorem argument. *)
Theorem finite_limit_classical {X} (xs : list X) (E F : nat -> @rel X) :
  (forall P : Prop, P \/ ~ P) ->
  (forall x, In x xs) -> descending E -> descending F ->
  forall x y, join_rel (intersection E) (intersection F) x y <->
              intersection (fun n => join_rel (E n) (F n)) x y.
Proof.
  intros em cover DE DF.
  assert (decide : forall (A : nat -> @rel X) x y,
    intersection A x y \/ exists n, ~ A n x y).
  { intros A x y. destruct (em (exists n, ~ A n x y)) as [H|H]; [right; exact H |].
    left. intro n. destruct (em (A n x y)) as [yes|no]; [exact yes |].
    exfalso. apply H. exists n; exact no. }
  exact (finite_limit_equal xs E F cover DE DF (decide E) (decide F)).
Qed.
