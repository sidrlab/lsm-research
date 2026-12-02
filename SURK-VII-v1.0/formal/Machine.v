From SURKVII Require Export MachineTrace Substitution.
From Stdlib Require Import Lia.
Import ListNotations.
Set Universe Polymorphism.

Lemma singleton_local P : LocalQ singletonObs P.
Proof.
  intro x; exists (S x); intros y E.
  specialize (E x (Nat.lt_succ_diag_r x)). unfold singletonObs in E.
  rewrite Nat.eqb_refl in E. symmetry in E. apply Nat.eqb_eq in E. now subst.
Qed.

Definition singleton_formula (z : nat -> nat -> bool) n :=
  fold_right (fun i p => Dis (if z n i then Var i else Lit false) p) (Lit false) (seq 0 (S n)).

Lemma singleton_formula_eval z n e : e <= n ->
  ev (singleton_formula z n) (singletonObs e) = z n e.
Proof.
  intro E. unfold singleton_formula. apply eq_true_iff_eq.
  assert (A : forall xs, ev (fold_right (fun i p => Dis (if z n i then Var i else Lit false) p)
      (Lit false) xs) (singletonObs e) = true <-> In e xs /\ z n e = true).
  { induction xs as [|i xs IH]; simpl; [intuition discriminate|].
    rewrite orb_true_iff, IH.
    destruct (z n i) eqn:B; simpl.
    - unfold singletonObs; rewrite Nat.eqb_eq.
      destruct (Nat.eq_dec i e) as [->|C]; intuition congruence.
    - destruct (Nat.eq_dec i e) as [->|C]; intuition congruence. }
  rewrite A, in_seq. split; [tauto|intros; split; auto; lia].
Qed.

Lemma singleton_limits z P :
  (forall e, exists N, forall n, N <= n -> (z n e = true <-> P e)) ->
  settles singletonObs P (singleton_formula z).
Proof.
  intros H e; destruct (H e) as [N G]. exists (Nat.max N e).
  intros n L. rewrite singleton_formula_eval by lia. apply G; lia.
Qed.

Definition stage_decision (e n x : nat) : bool :=
  match run n (Kstage n) e x with Some 1 => true | _ => false end.

Lemma bounded_oracle_converges P o b e :
  names haltset o -> names P b ->
  (forall x, exists t, run t o e x = Some (bitnum (b x))) ->
  forall x, exists N, forall n, N <= n -> (stage_decision e n x = true <-> P x).
Proof.
  intros O B T x. destruct (T x) as [t V].
  destruct (finite_oracle_trace t o e x _ V) as [js Trace].
  destruct (finite_halting_approx o O js) as [k H].
  exists (Nat.max t k). intros n L.
  assert (S' : run t (Kstage n) e x = Some (bitnum (b x))).
  { apply Trace; intros j J; apply H; auto; lia. }
  unfold stage_decision. rewrite (fuel_monotone t n _ _ _ _ ltac:(lia) S').
  rewrite <- (B x); destruct (b x); simpl; intuition discriminate.
Qed.

Lemma named_haltset (D : DecProp) : exists o, names haltset o.
Proof.
  pose (o := fun i => if D (haltset i) then true else false).
  exists o; intro i; unfold o. destruct (D (haltset i)); intuition discriminate.
Qed.

Lemma named_jump_ext o v : names haltset o -> names haltset v -> eqs o v.
Proof. intros A B i; apply eq_true_iff_eq; now rewrite (A i), (B i). Qed.

Lemma jump2_named o e : names haltset o -> (jump2 e <-> jump o e).
Proof.
  intro O; split.
  - intros [v [V [t [x H]]]]. exists t,x.
    rewrite (oracle_run_ext t o v e e (named_jump_ext o v O V)); exact H.
  - intro J; exists o; auto.
Qed.

Lemma jump2_not_reduces : JumpSeparation -> ~ reduces jump2 haltset.
Proof.
  intros J [o [O [b [B C]]]]. apply (J o).
  exists b; split; [intro i; now rewrite (B i), (jump2_named o i O)|exact C].
Qed.

Lemma haltset_not_decidable : JumpSeparation -> ~ relative_decides empty_oracle haltset.
Proof. intro J; exact (J empty_oracle). Qed.

Lemma oracle_identity o : computes o (fun x => bitnum (o x)).
Proof.
  exists (encode_program [3]). intro x. exists 2.
  change (Some (if o x then 1 else 0) = Some (bitnum (o x))). reflexivity.
Qed.

Lemma haltset_reduces_self (D : DecProp) : reduces haltset haltset.
Proof.
  destruct (named_haltset D) as [o O]. exists o; split; [exact O|].
  exists o; split; [exact O|apply oracle_identity].
Qed.

Lemma haltset_stage_converges (D : DecProp) : forall e, exists N, forall n, N <= n ->
  (Kstage n e = true <-> haltset e).
Proof.
  intros e. destruct (named_haltset D) as [o O].
  destruct (finite_halting_approx o O [e]) as [N H]. exists N.
  intros n L. rewrite (H n L e) by (simpl; auto). apply O.
Qed.
