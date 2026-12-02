From SURKV Require Import Epistemic.
Set Universe Polymorphism.

Section FutureFamily.
Context {W T I : Type} {R : I -> Type} (t : W -> T) (r : forall i, W -> R i).
Variable visible : I -> Prop.
Definition agrees v w := forall i, visible i -> r i v = r i w.
Definition matches (B D : W -> Prop) :=
  forall w, B w -> exists v, D v /\ t v = t w /\ agrees v w.
Definition restrict_by (tests : forall i, R i -> Prop) w :=
  forall i, visible i -> tests i (r i w).

Lemma match_preserves B D (H : W -> Prop) :
  matches B D -> (forall v w, agrees v w -> H w -> H v) ->
  subset (image t (upd B H)) (image t (upd D H)).
Proof.
  intros simulation invariant x [w [[HB ok] <-]].
  destruct (simulation w HB) as [v [HD [Et Er]]].
  exists v. split; [split; [exact HD | exact (invariant v w Er ok)] | exact Et].
Qed.

Theorem family_future_equivalence B D :
  (matches B D /\ matches D B) <->
  forall tests, same (image t (upd B (restrict_by tests)))
                     (image t (upd D (restrict_by tests))).
Proof.
  split.
  - intros [forward reverse] tests x.
    assert (invariant : forall v w, agrees v w -> restrict_by tests w -> restrict_by tests v).
    { intros v w E H i active. rewrite (E i active). apply H, active. }
    split; [apply (match_preserves B D _ forward invariant) |
            apply (match_preserves D B _ reverse invariant)].
  - intros allTests. split; intros w Hw;
      specialize (allTests (fun i value => value = r i w) (t w)).
    + assert (src : image t (upd B (restrict_by (fun i value => value = r i w))) (t w)).
      { exists w. repeat split; auto. }
      destruct (proj1 allTests src) as [v [[HD obs] Et]]. exists v; auto.
    + assert (src : image t (upd D (restrict_by (fun i value => value = r i w))) (t w)).
      { exists w. repeat split; auto. }
      destruct (proj2 allTests src) as [v [[HB obs] Et]]. exists v; auto.
Qed.

Theorem family_joint_queries B D :
  (matches B D /\ matches D B) <->
  forall H, (forall v w, agrees v w -> H w -> H v) ->
    same (image t (upd B H)) (image t (upd D H)).
Proof.
  split.
  - intros [forward reverse] H invariant x. split; apply match_preserves; assumption.
  - intro all. apply family_future_equivalence. intro tests. apply all.
    intros v w E H i active. rewrite (E i active). apply H, active.
Qed.
End FutureFamily.
