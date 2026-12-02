From Stdlib Require Import Lists.List Arith.PeanoNat Lia.
From SURKV Require Import Epistemic.
Import ListNotations.
Set Universe Polymorphism.

Section Knowledge.
Context {W T : Type} (t : W -> T).
Definition gain B D := exists P, knows t D P /\ ~ knows t B P.
Definition removed B D := exists x, image t B x /\ ~ image t D x.

Theorem theory_equality B D :
  (theory_le t B D /\ theory_le t D B) <-> same (image t B) (image t D).
Proof. rewrite !theory_image. unfold subset, same. firstorder. Qed.

Definition restricted_le (L : (T -> Prop) -> Prop) B D :=
  forall P, L P -> knows t B P -> knows t D P.

Theorem restricted_image_criterion L B D :
  (forall x, (forall P, L P -> knows t B P -> P x) -> image t B x) ->
  (restricted_le L B D <-> subset (image t D) (image t B)).
Proof.
  intro separates. split.
  - intros H x [w [HD <-]]. apply separates. intros P adm KB. apply (H P adm KB w HD).
  - intros images P _ KB. apply (proj2 (theory_image t B D) images P KB).
Qed.

Theorem characteristic_separates (L : (T -> Prop) -> Prop) B :
  L (image t B) -> forall x, (forall P : T -> Prop, L P -> knows t B P -> P x) -> image t B x.
Proof.
  intros express x H. apply H; [exact express |].
  intros w HB. exists w; auto.
Qed.

Theorem classical_gain B D :
  (forall A : Prop, A \/ ~ A) -> (gain B D <-> removed B D).
Proof.
  intro em. split.
  - intros [P [KD notKB]].
    destruct (em (exists w, B w /\ ~ P (t w))) as [[w [HB bad]]|none].
    + exists (t w). exact (gain_with_counterexample t B D P w KD HB bad).
    + exfalso. apply notKB. intros w HB. destruct (em (P (t w))); [assumption |].
      exfalso. apply none. exists w; auto.
  - intros [x [old gone]]. exact (removed_value_gain t B D x old gone).
Qed.

(* Finite search can work in Prop: a complete list and local decisions suffice. *)
Lemma finite_search {A : Type} (Q : A -> Prop) (xs : list A) :
  (forall x, Q x \/ ~ Q x) ->
  (exists x, In x xs /\ Q x) \/ (forall x, In x xs -> ~ Q x).
Proof.
  intro dec. induction xs as [|a xs [[x [mem ok]]|none]].
  - right. intros x mem; inversion mem.
  - left. exists x; split; [right |]; assumption.
  - destruct (dec a) as [yes|no]; [left; exists a; split; [left |]; auto |].
    right. intros x [<-|mem]; auto.
Qed.

Theorem decidable_gain_witness (B D : W -> Prop) (P : T -> Prop) (worlds : list W) :
  (forall w, B w -> In w worlds) -> (forall w, B w \/ ~ B w) ->
  (forall w, P (t w) \/ ~ P (t w)) ->
  knows t D P -> ~ knows t B P -> removed B D.
Proof.
  intros enum decB decP KD notKB.
  destruct (finite_search (fun w => B w /\ ~ P (t w)) worlds)
    as [[w [_ [HB bad]]]|none].
  - intro w. destruct (decB w), (decP w); tauto.
  - exists (t w). apply (gain_with_counterexample t B D P w KD HB bad).
  - exfalso. apply notKB. intros w HB. specialize (none w (enum w HB)).
    destruct (decP w); tauto.
Qed.

Theorem strict_theory_gain B D :
  subset D B -> (forall A : Prop, A \/ ~ A) ->
  (gain B D <-> theory_le t B D /\ ~ theory_le t D B).
Proof.
  intros included em. split.
  - intros [P [KD failure]]. split; [intros Q H w HD; apply H, included, HD |].
    intro reverse. apply failure, (reverse P KD).
  - intros [_ fail]. destruct (em (gain B D)) as [g|none]; [exact g |].
    exfalso. apply fail. intros P KD. destruct (em (knows t B P)) as [KB|bad]; [exact KB |].
    exfalso. apply none. exists P; auto.
Qed.

Theorem sufficient_evidence (B C D : W -> Prop) :
  subset C D -> (same (image t (upd B C)) (image t (upd B D)) <->
    forall w, B w -> D w -> exists v, B v /\ C v /\ t v = t w).
Proof.
  intro CD. split.
  - intros E w HB HD. assert (witness : image t (upd B D) (t w)) by (exists w; split; [split; assumption | reflexivity]).
    destruct (proj2 (E _) witness) as [v [[Hv Cv] eqv]]. exists v; auto.
  - intros H x. split.
    + intros [w [[HB HC] <-]]. exists w. split; [split; auto | reflexivity].
    + intros [w [[HB HD] <-]]. destruct (H w HB HD) as [v [Hv [Cv E]]].
      exists v. split; [split; assumption | exact E].
Qed.

Definition enumerates (A : T -> Prop) xs := NoDup xs /\ forall x, In x xs <-> A x.

Theorem finite_gain_count B D xs ys :
  subset D B -> enumerates (image t B) xs -> enumerates (image t D) ys ->
  (forall x, In x ys \/ ~ In x ys) ->
  length ys <= length xs /\ (0 < length xs - length ys <-> gain B D).
Proof.
  intros DB [uniqueX reprX] [uniqueY reprY] member.
  assert (inclYX : incl ys xs).
  { intros x H. apply reprX, (image_mono t D B DB), reprY, H. }
  pose proof (NoDup_incl_length uniqueY inclYX) as le. split; [exact le |].
  destruct (finite_search (fun x => ~ In x ys) xs) as [[x [old gone]]|none].
  - intro x; destruct (member x); tauto.
  - split.
    + intros _. apply (removed_value_gain t B D x); [apply reprX, old |].
      intro mem. apply gone, reprY, mem.
    + intros _. destruct (Nat.lt_ge_cases (length ys) (length xs)) as [lt|ge]; [lia |].
      exfalso. apply gone. apply (NoDup_length_incl uniqueY ge inclYX), old.
  - assert (inclXY : incl xs ys).
    { intros x H. destruct (member x); [assumption | exfalso; apply (none x H); assumption]. }
    pose proof (NoDup_incl_length uniqueX inclXY).
    split; [lia |]. intros [P [KD bad]]. exfalso. apply bad.
    apply (proj2 (theory_image t D B)); [|exact KD]. intros x Hx.
    apply reprY, inclXY, reprX, Hx.
Qed.
(* A finite carrier gives finite images in the classical set-theoretic
   reading even when image membership is not computationally decidable. *)
Lemma finite_subcollection (A : T -> Prop) (pool : list T) :
  (forall Q : Prop, Q \/ ~ Q) ->
  exists xs, NoDup xs /\ forall x, In x xs <-> In x pool /\ A x.
Proof.
  intro em. induction pool as [|a pool [xs [unique spec]]].
  - exists []; split; [constructor | simpl; tauto].
  - destruct (em (A a /\ ~ In a xs)) as [[yes fresh]|skip].
    + exists (a :: xs). split; [constructor; assumption |].
      intro x. simpl. rewrite spec. split; [intros [<-|H]; tauto |].
      intros [[<-|mem] ok]; tauto.
    + exists xs. split; [exact unique |]. intro x. rewrite spec. simpl.
      split; [tauto |]. intros [[<-|mem] ok]; [|tauto].
      destruct (em (In a xs)) as [H|H]; [apply spec, H | tauto].
Qed.

Theorem finite_target_gain (pool : list T) B D :
  (forall Q : Prop, Q \/ ~ Q) -> (forall x, In x pool) -> subset D B ->
  exists xs ys, enumerates (image t B) xs /\ enumerates (image t D) ys /\
    length ys <= length xs /\ (0 < length xs - length ys <-> gain B D).
Proof.
  intros em all DB.
  assert (enum : forall A, exists xs, enumerates A xs).
  { intro A. destruct (finite_subcollection A pool em) as [xs [unique spec]].
    exists xs. split; [exact unique |]. intro x. rewrite spec. specialize (all x). tauto. }
  destruct (enum (image t B)) as [xs old], (enum (image t D)) as [ys new].
  exists xs, ys. split; [exact old |]. split; [exact new |].
  apply finite_gain_count; auto.
Qed.

Theorem common_representative B C :
  same (image t (upd B C)) (upd (image t B) (image t C)) <->
  forall x, image t B x -> image t C x -> exists w, B w /\ C w /\ t w = x.
Proof.
  split.
  - intros H x HB HC. destruct (proj2 (H x) (conj HB HC)) as [w [[b c] e]].
    exists w; auto.
  - intros H x. split; [apply image_intersection_inclusion |].
    intros [b c]. destruct (H x b c) as [w [HB [HC e]]].
    exists w; split; [split |]; assumption.
Qed.
End Knowledge.
