From Stdlib Require Import List Permutation Ring.
From SURKVI Require Import Forest Walks.
Import ListNotations.

Section Graph.
Context {I V : Type} (veq : forall x y : V, {x = y} + {x <> y})
        (src dst : I -> V).

Lemma linked_iff_route E x y :
  linked src dst E x y <-> connected src dst E x y.
Proof.
  split.
  - intro H. induction H; eauto using connected_refl, edge_connected,
      connected_sym, connected_trans.
  - intros [w Hw]. induction Hw.
    + apply link_refl.
    + eapply link_trans; [now apply link_edge|exact IHHw].
    + eapply link_trans; [apply link_sym; now apply link_edge|exact IHHw].
Qed.

(* The vertex enumeration is unnecessary for connectivity; scan tracks the
   endpoint labels on the entire type, leaving isolated vertices fixed. *)
Definition decide_connected (E : list I) (x y : V) :
  {connected src dst E x y} + {~connected src dst E x y}.
Proof.
  destruct (veq (root (scan veq src dst [] E) x) (root (scan veq src dst [] E) y))
    as [H|H].
  - left. apply linked_iff_route, (proj1 (same_component veq src dst [] E x y)), H.
  - right. intro C. apply H, (proj2 (same_component veq src dst [] E x y)),
      linked_iff_route, C.
Defined.

Lemma tree_in_support E s : spans src dst E s -> incl (trees s) E.
Proof.
  intros H e He. eapply Permutation_in; [apply Permutation_sym, (partition_edges H)|].
  apply in_or_app. now left.
Qed.

Lemma spans_return_route E s : spans src dst E s ->
  forall e, In e E -> connected src dst (trees s) (dst e) (src e).
Proof.
  intros H e He. apply linked_iff_route.
  eapply link_trans; [apply (root_path H (dst e))|].
  rewrite <- (root_edge H e He). apply link_sym, (root_path H).
Qed.

Lemma root_connected E s : spans src dst E s ->
  forall x, connected src dst E (root s x) x.
Proof.
  intros H x. apply linked_iff_route, link_sym.
  eapply linked_map; [apply (tree_in_support E s H)|apply (root_path H)].
Qed.

Section Ring.
Context {K : Type} (zero one : K) (plus times minus : K -> K -> K) (opp : K -> K).
Context (alg : ring_theory zero one plus times minus opp (@eq K)).

Theorem acyclic_forest_integrates L F :
  acyclic src dst L -> exists p, realizes src dst minus L F p.
Proof.
  intro H. induction H as [|e L HL IH Hapart].
  - exists (fun _ => zero). intros e He. contradiction.
  - destruct IH as [p Hp].
    apply (integrate_bridge src dst zero one plus times minus opp alg L F p e).
    + intro x. apply decide_connected.
    + intro C. apply Hapart, linked_iff_route, C.
    + exact Hp.
Qed.

(* VI-T04 on every finite edge support. *)
Theorem finite_exact_iff_closed E F :
  exact src dst minus E F <-> closed_sums_zero src dst zero plus opp E F.
Proof.
  pose proof (scan_spans veq src dst [] E) as H.
  destruct (acyclic_forest_integrates _ F (forest_acyclic H)) as [p Hp].
  eapply (exact_iff_closed_forest src dst zero one plus times minus opp alg).
  - exact (tree_in_support _ _ H).
  - exact (spans_return_route _ _ H).
  - exact Hp.
Qed.

(* VI-T04/T05 with one fixed root per connected component, including the
   edgeless graph. Uniqueness is pointwise so the statement needs no
   extensionality axiom for functions. *)
Theorem finite_normalized_potential vs E F :
  let r := root (scan veq src dst vs E) in
  closed_sums_zero src dst zero plus opp E F <->
  exists p, realizes src dst minus E F p /\
    (forall x, p (r x) = zero) /\
    (forall q, realizes src dst minus E F q ->
      (forall x, q (r x) = zero) -> forall x, p x = q x).
Proof.
  cbv zeta. split.
  - intros Hz. destruct (proj2 (finite_exact_iff_closed E F) Hz) as [p Hp].
    pose proof (scan_spans veq src dst vs E) as H.
    pose proof (root_connected _ _ H) as Hr.
    destruct (normalize_potential src dst zero one plus times minus opp alg
      E F p _ Hp Hr (root_edge H)) as [Hq Hnorm].
    eexists. split; [exact Hq|]. split; [exact Hnorm|].
    intros q Hq' Hnorm'. exact (normalized_potential_unique src dst zero one plus times minus opp alg
      E F _ q _ Hr Hq Hq' Hnorm Hnorm').
  - intros [p [Hp _]]. apply finite_exact_iff_closed. now exists p.
Qed.

(* VI-T05 holds for the caller's forest, independently of the order in
   which scan would select the edges of the full graph. *)
Theorem any_spanning_forest_test (ieq : forall x y : I, {x=y}+{x<>y}) E L F :
  incl L E -> acyclic src dst L ->
  (forall e, In e E -> linked src dst L (src e) (dst e)) ->
  (exact src dst minus E F <-> forall e, In e E -> ~In e L ->
     exists back, route src dst L (dst e) back (src e) /\
                  signed_sum zero plus opp F ((e,true)::back) = zero).
Proof.
  intros Hin Hforest Hspan. destruct (acyclic_forest_integrates _ F Hforest) as [p Hp].
  apply (single_cycle_per_chord src dst zero one plus times minus opp alg E L F p).
  - exact Hin.
  - intros e _. destruct (in_dec ieq e L); auto.
  - intros e He _. apply connected_sym, linked_iff_route, Hspan, He.
  - exact Hp.
Qed.

Theorem finite_fundamental_cycle_test (ieq : forall x y : I, {x=y}+{x<>y}) vs E F :
  let L := trees (scan veq src dst vs E) in
  exact src dst minus E F <-> forall e, In e E -> ~In e L ->
    exists back, route src dst L (dst e) back (src e) /\
                 signed_sum zero plus opp F ((e,true)::back) = zero.
Proof.
  cbv zeta. pose proof (scan_spans veq src dst vs E) as H.
  apply any_spanning_forest_test; eauto using tree_in_support, forest_acyclic.
  intros e He. apply linked_iff_route, connected_sym, (spans_return_route _ _ H), He.
Qed.

End Ring.
End Graph.
