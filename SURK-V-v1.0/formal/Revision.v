From Stdlib Require Import Lists.List.
From SURKV Require Import Epistemic Evidence.
Import ListNotations.
Set Universe Polymorphism.

Section Revision.
Context {W I : Type} (B : W -> Prop) (C : I -> W -> Prop).
Definition replay (s : list I) := upd B (accepts C s).

Theorem replay_empty : same (replay []) B.
Proof. intro w. split; [intros [HB _]; exact HB |]. intro HB.
  split; [exact HB | intros i mem; inversion mem].
Qed.

Theorem replay_append s u : same (replay (s ++ u)) (upd (replay s) (accepts C u)).
Proof.
  intro w. unfold replay, upd, accepts.
  split.
  - intros [HB H]. repeat split; try assumption; intros i mem; apply H, in_app_iff; auto.
  - intros [[HB first] second]. split; [exact HB |].
    intros i mem. apply in_app_iff in mem. destruct mem; auto.
Qed.

Theorem replay_restrict s u : incl s u -> subset (replay u) (replay s).
Proof. intros inclS w [HB H]. split; [exact HB | intros i Hi; apply H, inclS, Hi]. Qed.

Theorem replay_reorder s u :
  (forall i, In i s <-> In i u) -> same (replay s) (replay u).
Proof.
  intros members w. split; apply replay_restrict; intros i; apply members.
Qed.

Theorem replay_nonrecovery s u w : ~ replay s w -> ~ replay (s ++ u) w.
Proof. intros excluded H. apply excluded. apply (proj1 (proj1 (replay_append s u w) H)). Qed.

Theorem withdraw_evidence (eqI : forall i j : I, {i = j} + {i <> j}) i s :
  subset (replay s) (replay (remove eqI i s)) /\
  forall w, replay (remove eqI i s) w <->
    B w /\ forall j, In j s -> j <> i -> C j w.
Proof.
  split.
  - apply replay_restrict. intros j Hj. exact (proj1 (in_remove _ _ _ _ Hj)).
  - intro w; split.
    + intros [HB retained]. split; [exact HB |]. intros j Hj diff.
      apply retained, in_in_remove; assumption.
    + intros [HB rest]. split; [exact HB |]. intros j Hj.
      destruct (in_remove _ _ _ _ Hj). apply rest; assumption.
Qed.
End Revision.

Section Reconstruction.
Context {W O T : Type} (o : W -> O) (t : W -> T) (B : W -> Prop).
Definition graph k x := exists w, B w /\ o w = k /\ t w = x.

Theorem functional_graph :
  determines o t B <-> forall k, image o B k -> exists! x, graph k x.
Proof.
  split.
  - intros det k [w [HB <-]]. exists (t w). split; [exists w; auto |].
    intros x H. eapply (determined_graph_unique o t B (o w)); [exact det | |exact H].
    exists w; auto.
  - intros total w v HB HV E.
    assert (src : image o B (o w)) by (exists w; auto).
    destruct (total _ src) as [x [_ uniq]]. transitivity x.
    + symmetry; apply uniq. exists w; auto.
    + apply uniq. exists v; auto.
Qed.

Definition observed := { k : O | image o B k }.
Definition decodes (d : observed -> T) :=
  forall k w, B w -> o w = proj1_sig k -> d k = t w.

Theorem image_decoder_iff
  (describe : forall R : T -> Prop, (exists! x, R x) -> {x : T | R x}) :
  determines o t B <->
  exists d, decodes d /\ forall e, decodes e -> forall k, d k = e k.
Proof.
  split.
  - intro H. pose proof (proj1 functional_graph H) as total.
    pose (d := fun k : observed => proj1_sig
      (describe (graph (proj1_sig k)) (total _ (proj2_sig k)))).
    assert (dec : decodes d).
    { intros k w HB obs. unfold d.
      destruct (describe _ _) as [x [v [HV [Ev Tv]]]]. simpl.
      rewrite <- Tv. apply H; try assumption. congruence. }
    exists d. split; [exact dec |]. intros e De k.
    destruct (proj2_sig k) as [w [HB Eq]]. rewrite (dec k w HB Eq). symmetry; apply (De k w HB Eq).
  - intros [d [dec _]] w v HB HV E.
    assert (src : image o B (o w)) by (exists w; auto).
    pose (k := exist _ (o w) src : observed).
    transitivity (d k); [symmetry; apply (dec k w HB eq_refl) |].
    apply (dec k v HV). simpl; symmetry; exact E.
Qed.
End Reconstruction.

Theorem rectangular_projection {A Z} (a0 : A -> Prop) (z0 C : Z -> Prop) :
  (exists z, z0 z /\ C z) ->
  same (image (@fst A Z) (upd (box a0 z0) (fun p => C (snd p)))) a0 /\
  same (image (@fst A Z) (box a0 z0)) a0.
Proof.
  intro nonempty. split; [apply rectangular_no_gain, nonempty |].
  destruct nonempty as [z [Hz _]]. intro x; split.
  - intros [[a y] [[Ha _] <-]]. exact Ha.
  - intro Ha. exists (x,z). split; [split; assumption | reflexivity].
Qed.

Theorem decoder_from_section {W O T} (o : W -> O) (t : W -> T) (B : W -> Prop)
  (represent : observed o B -> W) :
  (forall k, B (represent k) /\ o (represent k) = proj1_sig k) ->
  determines o t B ->
  exists d : observed o B -> T, decodes o t B d /\
    forall e, decodes o t B e -> forall k, d k = e k.
Proof.
  intros section det. exists (fun k => t (represent k)). split.
  - intros k w HB obs. destruct (section k) as [valid at_k].
    apply det; try assumption. congruence.
  - intros e ok k. destruct (section k) as [valid at_k]. symmetry. apply (ok k _ valid at_k).
Qed.
