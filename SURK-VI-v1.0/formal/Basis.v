From Stdlib Require Import List Ring PeanoNat Lia.
Import ListNotations.

(* A finite coordinate chart on classes. Equality of classes and linearity
   are tested only at the listed indices, so unused ambient indices and
   pointwise equality of cochains need no extensionality assumptions. *)
Section CoordinateBasis.
Context {K I C : Type} (zero one : K) (plus mult minus : K -> K -> K) (opp : K -> K)
        (laws : ring_theory zero one plus mult minus opp eq).
Add Ring basis_scalars : laws.
Local Infix "+" := plus.
Local Infix "*" := mult.
Context (idec : forall i j : I, {i=j}+{i<>j}) (indices : list I)
        (coord : C -> I -> K) (fill : (I -> K) -> C)
        (step : K -> C -> C -> C) (same : C -> C -> Prop).

Record coordinate_chart : Prop := {
  chart_fill : forall h i, In i indices -> coord (fill h) i = h i;
  chart_step : forall c X Y i, In i indices ->
    coord (step c X Y) i = c * coord X i + coord Y i;
  chart_same : forall X Y,
    same X Y <-> forall i, In i indices -> coord X i = coord Y i
}.

Definition origin := fill (fun _ => zero).
Definition unit_at (j i : I) : K := if idec i j then one else zero.
Definition unit_family (js : list I) : list (I*C) :=
  map (fun j => (j, fill (unit_at j))) js.

(* A coefficient function assigns a scalar to each label. Entries outside
   the family are irrelevant to the sum and are excluded from uniqueness. *)
Fixpoint weighted_sum (f : I -> K) (family : list (I*C)) : C :=
  match family with
  | [] => origin
  | (j,v) :: tail => step (f j) v (weighted_sum f tail)
  end.

Variable chart : coordinate_chart.

Lemma partial_basis_coordinates (js : list I) (f : I -> K) i :
  NoDup js -> incl js indices -> In i indices ->
  let c := coord (weighted_sum f (unit_family js)) i in
  (In i js -> c = f i) /\ (~ In i js -> c = zero).
Proof.
  intros distinct. induction distinct as [|j js fresh distinct IH]; intros included active.
  - simpl. split; [contradiction|]. intros _. apply (chart_fill chart), active.
  - assert (tail : incl js indices) by (intros x Hx; apply included; now right).
    destruct (IH tail active) as [present absent].
    change (let c := coord (step (f j) (fill (unit_at j)) (weighted_sum f (unit_family js))) i in
            (In i (j :: js) -> c = f i) /\ (~ In i (j :: js) -> c = zero)).
    cbv zeta. rewrite (chart_step chart _ _ _ _ active),
      (chart_fill chart _ _ active). unfold unit_at.
    destruct (idec i j) as [->|diff].
    + rewrite (absent fresh). split; [intro; ring|]. intro missing; exfalso; apply missing; now left.
    + split.
      * intros [E|member]; [congruence|]. rewrite (present member). ring.
      * intro missing. rewrite absent; [ring|]. intro member; apply missing; now right.
Qed.

Lemma full_basis_coordinates f i : NoDup indices -> In i indices ->
  coord (weighted_sum f (unit_family indices)) i = f i.
Proof.
  intros distinct active.
  apply (proj1 (partial_basis_coordinates indices f i distinct (incl_refl _) active)), active.
Qed.

(* This is a basis in the class setoid: an ordered, duplicate-free index
   list, a spanning expansion, and uniqueness of every active coefficient. *)
Record finite_indexed_basis (family : list (I*C)) : Prop := {
  basis_labels : map fst family = indices;
  basis_distinct_labels : NoDup (map fst family);
  basis_spans : forall X, same X (weighted_sum (coord X) family);
  basis_unique : forall f g, same (weighted_sum f family) (weighted_sum g family) <->
                             forall i, In i indices -> f i = g i;
  basis_independent : forall f, same (weighted_sum f family) origin <->
                                forall i, In i indices -> f i = zero
}.

Theorem unit_cochains_form_basis :
  NoDup indices -> finite_indexed_basis (unit_family indices).
Proof.
  intro distinct. assert (labels : map fst (unit_family indices) = indices).
  { unfold unit_family. rewrite map_map. apply map_id. }
  constructor; [exact labels|now rewrite labels| | |].
  - intro X. apply (proj2 (chart_same chart _ _)). intros i Hi.
    symmetry; now apply full_basis_coordinates.
  - intros f g. rewrite (chart_same chart). split; intros H i Hi; specialize (H i Hi).
    + rewrite !full_basis_coordinates in H by assumption. exact H.
    + rewrite !full_basis_coordinates by assumption. exact H.
  - intro f. rewrite (chart_same chart). unfold origin. split; intros H i Hi; specialize (H i Hi).
    + rewrite full_basis_coordinates, (chart_fill chart) in H by assumption. exact H.
    + rewrite full_basis_coordinates, (chart_fill chart) by assumption. exact H.
Qed.

Theorem unit_basis_length : length (unit_family indices) = length indices.
Proof. apply length_map. Qed.

Theorem zero_coordinate_dimension :
  length indices = 0 -> forall X, same X origin.
Proof.
  intros empty X. apply (proj2 (chart_same chart _ _)).
  destruct indices; [intros i []|discriminate].
Qed.

Theorem nontrivial_iff_positive_dimension :
  one <> zero -> ((exists X, ~ same X origin) <-> 0 < length indices).
Proof.
  intro nonzero. split.
  - intros [X nontrivial]. destruct (Nat.eq_dec (length indices) 0) as [empty|positive].
    + exfalso. exact (nontrivial (zero_coordinate_dimension empty X)).
    + lia.
  - intro positive. assert (inhabited : exists i, In i indices).
    { destruct indices as [|i js]; [inversion positive|]. exists i; now left. }
    destruct inhabited as [i active]. exists (fill (unit_at i)). intro collapse.
    pose proof (proj1 (chart_same chart _ _) collapse i active) as E. unfold origin in E.
    rewrite !(chart_fill chart _ _ active) in E. unfold unit_at in E.
    destruct (idec i i); contradiction.
Qed.
End CoordinateBasis.
