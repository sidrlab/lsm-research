From Stdlib Require Import List Ring Permutation RelationClasses.
From SURKVI Require Import Forest Walks ForestWalk Coordinates Basis.
Import ListNotations.

Section InteractionDimension.
Context {I V K : Type}
        (veq : forall x y : V, {x=y}+{x<>y}) (ieq : forall x y : I, {x=y}+{x<>y})
        (src dst : I -> V) (zero one : K) (plus times minus : K -> K -> K)
        (opp : K -> K) (alg : ring_theory zero one plus times minus opp eq).
Add Ring dimension_scalars : alg.

Definition weight_axpy (k : K) (F G : I -> K) i := plus (times k (F i)) (G i).
Definition chord_basis (s : @forest_state I V) :=
  unit_family zero one ieq (fill zero ieq (chords s)) (chords s).
Definition quotient_basis E (s : @forest_state I V) family :=
  finite_indexed_basis zero (chords s) (chart veq src dst zero plus minus (trees s))
     (fill zero ieq (chords s)) weight_axpy (congruent src dst minus E) family.

Lemma interaction_chart E s : spans src dst E s -> NoDup E ->
  coordinate_chart plus times (chords s) (chart veq src dst zero plus minus (trees s))
    (fill zero ieq (chords s)) weight_axpy (congruent src dst minus E).
Proof.
  intros H nd. constructor.
  - intro h. now apply (chart_onto veq src dst zero one plus times minus opp alg ieq E s).
  - intros k F G i Hi. apply (chart_linear veq src dst zero one plus times minus opp alg E s);
      [exact H|]. apply (partition_member src dst E s H); now right.
  - intros F G. exact (chart_class veq src dst zero one plus times minus opp alg E s F G H).
Qed.

Theorem interaction_class_equivalence E :
  Equivalence (congruent src dst minus E).
Proof.
  set (s := scan veq src dst [] E).
  assert (H : spans src dst E s) by apply scan_spans.
  pose proof (fun F G => chart_class veq src dst zero one plus times minus opp alg E s F G H) as eqc.
  constructor.
  - intro F. apply eqc; reflexivity.
  - intros F G FG. apply eqc. intros i Hi.
    symmetry; exact (proj1 (eqc F G) FG i Hi).
  - intros F G J FG GJ. apply eqc. intros i Hi.
    now rewrite (proj1 (eqc F G) FG i Hi), (proj1 (eqc G J) GJ i Hi).
Qed.

(* VI-T06 for any spanning forest. The basis elements are the cochains
   supported on the individual chords, taken modulo gradients. *)
Theorem fundamental_chord_basis E s :
  spans src dst E s -> NoDup E -> quotient_basis E s (chord_basis s).
Proof.
  intros H nd. unfold quotient_basis, chord_basis.
  apply (unit_cochains_form_basis zero one plus times minus opp alg);
    [now apply interaction_chart|].
  exact (NoDup_app_remove_l (trees s) (chords s) (Permutation_NoDup (partition_edges H) nd)).
Qed.

Theorem quotient_dimension vs E :
  NoDup vs -> NoDup E -> endpoints_in src dst vs E ->
  let s := scan veq src dst vs E in
  quotient_basis E s (chord_basis s) /\
  length (chord_basis s) = length E + length (roots s) - length vs.
Proof.
  intros nv ne endpoints; cbv zeta. split.
  - apply fundamental_chord_basis; [apply scan_spans|exact ne].
  - unfold chord_basis. rewrite unit_basis_length. exact (cycle_dimension_count veq nv endpoints).
Qed.

Lemma congruent_origin_exact E indices F :
  congruent src dst minus E F (origin zero (fill zero ieq indices)) <->
  exact src dst minus E F.
Proof.
  assert (Z : forall i, origin zero (fill zero ieq indices) i = zero).
  { intro i. unfold origin, fill. destruct (in_dec ieq i indices); reflexivity. }
  split; intros [p Hp]; exists p; intros i Hi; specialize (Hp i Hi); cbn beta in *.
  - rewrite Z in Hp. replace (minus (F i) zero) with (F i) in Hp by ring. exact Hp.
  - rewrite Z. replace (minus (F i) zero) with (F i) by ring. exact Hp.
Qed.

Theorem nonexact_iff_positive_rank vs E :
  one <> zero -> NoDup vs -> NoDup E -> endpoints_in src dst vs E ->
  ((exists F, ~ exact src dst minus E F) <->
   0 < length E + length (roots (scan veq src dst vs E)) - length vs).
Proof.
  intros nonzero nv ne endpoints. set (s := scan veq src dst vs E).
  pose proof (interaction_chart E s (scan_spans veq src dst vs E) ne) as C.
  pose proof (nontrivial_iff_positive_dimension zero one plus times ieq (chords s)
    _ _ _ _ C nonzero) as nontrivial.
  pose proof (cycle_dimension_count veq nv endpoints) as count.
  change (length (chords s) = length E + length (roots s) - length vs) in count.
  rewrite <- count, <- nontrivial. split; intros [F fails]; exists F.
  - intro iszero. apply fails. apply (proj1 (congruent_origin_exact E (chords s) F)), iszero.
  - intro potential. apply fails. apply (proj2 (congruent_origin_exact E (chords s) F)), potential.
Qed.

(* A forest has no free coordinate in every ring, including the zero ring. *)
Theorem forest_trivial_quotient vs E : acyclic src dst E ->
  beta veq src dst vs E = 0 /\ forall F, exact src dst minus E F.
Proof.
  intro H. split.
  - induction H as [|e E H IH disconnected]; [reflexivity|].
    now rewrite (proj2 (edge_increment veq src dst vs E e) disconnected).
  - intro F. exact (acyclic_forest_integrates veq src dst zero one plus times minus opp alg E F H).
Qed.
End InteractionDimension.
