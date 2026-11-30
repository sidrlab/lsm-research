(* Constructive strength of C02 and its explicit local hypothesis. *)
From SURKVII Require Import Streams.
From Stdlib Require Import Lia.
Set Universe Polymorphism.

Definition stream_LPO : Prop := forall x : stream, has_one x \/ ~ has_one x.

Lemma lpo_usual : stream_LPO <->
  forall x : stream, (exists j, x j = true) \/ (forall j, x j = false).
Proof.
  split; intros H x; destruct (H x) as [Y|N]; auto.
  - right; intro j; destruct (x j) eqn:B; auto. exfalso; apply N; now exists j.
  - right; intros [j E]; specialize (N j); congruence.
Qed.

Lemma decprop_stream_lpo : DecProp -> stream_LPO.
Proof. intros D x; destruct (D (has_one x)); auto. Qed.

Lemma lpo_prefix_settles : stream_LPO -> settles full has_one (any_one 0).
Proof.
  intros L x; destruct (L x) as [[j J]|No].
  - exists (S j); intros n N; unfold full; rewrite any_one_spec; split.
    + intros [i [_ [_ B]]]; now exists i.
    + intros _; exists j; repeat split; auto; lia.
  - exists 0; intros n _; unfold full; rewrite any_one_spec; split.
    + intros [j [_ [_ B]]]; now exists j.
    + contradiction.
Qed.

Theorem c02_stable_iff_lpo : StableQ full has_one <-> stream_LPO.
Proof.
  split.
  - intros [h H] x; destruct (H x) as [n E]; specialize (E n (Nat.le_refl n)).
    destruct (ev (h n) (full x)); intuition discriminate.
  - intro L; exists (any_one 0); now apply lpo_prefix_settles.
Qed.

Theorem c02_event_with_lpo : stream_LPO ->
  StableQ full has_one /\ ~ LocalQ full has_one.
Proof. intro L; split; [now apply c02_stable_iff_lpo|exact c02_not_local]. Qed.

Theorem c02_original_iff_lpo :
  (StableQ full has_one /\ ~ LocalQ full has_one) <-> stream_LPO.
Proof. split; [intros [H _]; now apply c02_stable_iff_lpo|apply c02_event_with_lpo]. Qed.
