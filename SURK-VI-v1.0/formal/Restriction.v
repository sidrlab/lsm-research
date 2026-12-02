From Stdlib Require Import List Permutation Ring Lia.
From SURKVI Require Import Forest Walks ForestWalk Coordinates Basis.
Import ListNotations.
Set Implicit Arguments.

Section Lists.
Context {T : Type}.

Lemma disjoint_parts (a b : list T) :
  NoDup (a ++ b) -> forall x, In x a -> ~In x b.
Proof.
  induction a as [|y a IH]; intros H x Hx; [contradiction|].
  inversion H as [|? ? fresh Htail]; subst.
  destruct Hx as [<-|Hx]; [intro Hb; apply fresh, in_or_app; auto|].
  apply (IH Htail _ Hx).
Qed.

Lemma nodup_map_on {B} (f : T -> B) l :
  NoDup l ->
  (forall x y, In x l -> In y l -> f x = f y -> x = y) ->
  NoDup (map f l).
Proof.
  intros N. induction N as [|a l fresh N IH]; intros inj; simpl; constructor.
  - intros [b [Hb Hin]]%in_map_iff. apply fresh.
    replace a with b by (apply inj; simpl; auto). exact Hin.
  - apply IH. intros. apply inj; simpl; auto.
Qed.

Lemma reorder_subsupport (eqI : forall x y : T, {x=y}+{x<>y}) (E old : list T) :
  NoDup E -> NoDup old -> incl old E ->
  exists extra, Permutation E (extra ++ old).
Proof.
  intros NE NO sub. set (outside := fun x => if in_dec eqI x old then false else true).
  assert (Hout : forall x, outside x = true <-> ~In x old).
  { intro x. unfold outside. destruct (in_dec eqI x old); intuition discriminate. }
  exists (filter outside E). apply NoDup_Permutation; auto.
  - apply NoDup_app; auto using NoDup_filter.
    intros x Hx. apply filter_In in Hx as [_ H]. now apply Hout.
  - intro x. rewrite in_app_iff, filter_In, Hout.
    destruct (in_dec eqI x old); intuition.
Qed.
End Lists.

Section Graph.
Context {I V : Type} (veq : forall x y : V, {x=y}+{x<>y}) (src dst : I -> V).

Lemma roots_count_le vs E D :
  NoDup vs -> endpoints_in src dst vs E -> endpoints_in src dst vs D ->
  incl D E -> length (roots (scan veq src dst vs E)) <= length (roots (scan veq src dst vs D)).
Proof.
  intros nv validE validD sub.
  pose proof (scan_counts veq nv validE) as HE.
  pose proof (scan_counts veq nv validD) as HD.
  set (a := scan veq src dst vs E) in *.
  set (b := scan veq src dst vs D) in *.
  rewrite <- (length_map (root b) (roots a)).
  apply NoDup_incl_length.
  - apply nodup_map_on; [apply (roots_distinct HE)|].
    intros x y Hx Hy Hxy.
    destruct (roots_fixed HE x Hx) as [_ Fx]. destruct (roots_fixed HE y Hy) as [_ Fy].
    rewrite <- Fx, <- Fy. apply (proj2 (same_component veq src dst vs E x y)).
    apply (linked_map sub), (proj1 (same_component veq src dst vs D x y)), Hxy.
  - intros x [y [<- Hy]]%in_map_iff. apply (roots_cover HD).
    apply (proj1 (roots_fixed HE y Hy)).
Qed.

Theorem beta_permutation vs E D : NoDup vs -> endpoints_in src dst vs E ->
  Permutation E D -> beta veq src dst vs E = beta veq src dst vs D.
Proof.
  intros nv validE P.
  assert (sub : incl E D) by (intros e He; eapply Permutation_in; eauto).
  assert (revsub : incl D E) by (intros e He; eapply Permutation_in; [apply Permutation_sym; exact P|exact He]).
  assert (validD : endpoints_in src dst vs D) by (intros e He; apply validE, revsub, He).
  pose proof (roots_count_le nv validE validD revsub).
  pose proof (roots_count_le nv validD validE sub).
  rewrite (cycle_dimension_count veq nv validE), (cycle_dimension_count veq nv validD).
  pose proof (Permutation_length P). lia.
Qed.

Lemma tree_extension vs extra old :
  incl (trees (scan veq src dst vs old)) (trees (scan veq src dst vs (extra ++ old))).
Proof.
  induction extra as [|e es IH]; [apply incl_refl|].
  simpl. unfold insert_edge. destruct (veq _ _); simpl; auto using incl_tl.
Qed.

Record nested_forests (E old : list I) (big small : @forest_state I V) (new : list I) : Prop := {
  large_spans : spans src dst E big;
  small_spans : spans src dst old small;
  old_trees_in : incl (trees small) (trees big);
  new_chords : chords big = new ++ chords small
}.

(* Old edges are scanned first in the reordered support. The invariant
   beta is measured on the original order specified by the caller. *)
Theorem choose_nested_forests (ieq : forall x y : I, {x=y}+{x<>y}) vs E old :
  NoDup vs -> endpoints_in src dst vs E -> NoDup E -> NoDup old -> incl old E ->
  exists big new, nested_forests E old big (scan veq src dst vs old) new /\
    beta veq src dst vs E = length new + beta veq src dst vs old.
Proof.
  intros nv valid NE NO sub. destruct (reorder_subsupport ieq NE NO sub) as [extra P].
  pose proof (scan_spans veq src dst vs (extra ++ old)) as H.
  destruct (chord_extension veq src dst vs extra old) as [new C].
  exists (scan veq src dst vs (extra ++ old)), new. split.
  - constructor; auto using scan_spans, tree_extension. destruct H as [part acyc paths edges].
    constructor; auto.
    + eapply Permutation_trans; eauto.
    + intros e He. apply edges. eapply Permutation_in; eauto.
  - rewrite (beta_permutation nv valid P). unfold beta. rewrite C, length_app. reflexivity.
Qed.

End Graph.

Section Restriction.
Context {I V K : Type} (veq : forall x y : V, {x=y}+{x<>y})
        (ieq : forall x y : I, {x=y}+{x<>y}) (src dst : I -> V).
Context (zero one : K) (plus times minus : K -> K -> K) (opp : K -> K)
        (alg : ring_theory zero one plus times minus opp eq).
Add Ring restriction_ring : alg.

(* Functions are compared only on the specified support. Restrict by
   retaining the representative. A target representative extends by zero. *)
Theorem restriction_surjective E old : incl old E ->
 (forall F G, congruent src dst minus E F G -> congruent src dst minus old F G) /\
 (forall h : I -> K, exists F, (forall i, In i old -> F i = h i) /\
                                (forall i, ~In i old -> F i = zero)).
Proof.
 intro sub; split.
 - intros F G [p H]. exists p; intros i Hi; apply H, sub, Hi.
 - intro h. exists (fill zero ieq old h). unfold fill. split; intros i H;
   destruct (in_dec ieq i old); tauto.
Qed.

Lemma nonexact_restriction E old F : incl old E ->
 ~ exact src dst minus old F -> ~ exact src dst minus E F.
Proof.
 intros sub obstruction [p Hp]. apply obstruction.
 exists p; intros i Hi; apply Hp, sub, Hi.
Qed.

(* The concrete map masks unused coordinates. Its linearity and
   surjectivity are both stated in the target quotient. *)
Theorem restriction_of_classes E old : incl old E ->
 let R := fill zero ieq old in
 (forall F G, congruent src dst minus E F G -> congruent src dst minus old (R F) (R G)) /\
 (forall k F G, congruent src dst minus old
    (R (fun i => plus (times k (F i)) (G i)))
    (fun i => plus (times k (R F i)) (R G i))) /\
 (forall G, exists F, congruent src dst minus old (R F) G).
Proof.
 intros sub; cbv zeta.
 assert (masked : forall h i, In i old -> fill zero ieq old h i = h i).
 { intros h i Hi. unfold fill. destruct (in_dec ieq i old); tauto. }
 split; [|split].
 - intros F G [p Hp]. exists p. intros i Hi.
   rewrite !masked by exact Hi. apply Hp, sub, Hi.
 - intros k F G. exists (fun _ => zero); intros i Hi. cbn beta.
   rewrite !masked by exact Hi. unfold gradient; ring.
 - intro G. exists G, (fun _ => zero). intros i Hi. cbn beta.
   rewrite masked by exact Hi. unfold gradient; ring.
Qed.

Context {E old : list I} {big small : @forest_state I V} {new : list I}.
Variable nested : nested_forests src dst E old big small new.
Variable ne : NoDup E.

Local Abbreviation large_chart := (chart veq src dst zero plus minus (trees big)).
Local Abbreviation small_chart := (chart veq src dst zero plus minus (trees small)).

Lemma nested_chart_agrees F i : In i old -> small_chart F i = large_chart F i.
Proof.
 intro Hi. apply (chart_spec veq src dst zero one plus times minus opp alg
                   old small F _ (small_spans nested)); auto.
 intros e He. apply (integrate_correct veq src dst zero one plus times minus opp alg
   _ F (forest_acyclic (large_spans nested))), (old_trees_in nested), He.
Qed.

Lemma old_exact_iff_coordinates F :
 exact src dst minus old F <->
 forall i, In i (chords small) -> large_chart F i = zero.
Proof.
 split.
 - intros [p Hp] i Hi. assert (Ho : In i old).
   { apply (partition_member src dst _ _ (small_spans nested)); auto. }
   rewrite <- (nested_chart_agrees F i Ho).
   rewrite (chart_spec veq src dst zero one plus times minus opp alg _ _ F p (small_spans nested)).
   + unfold residual. rewrite (Hp i Ho). ring.
   + intros j Hj. apply Hp, (tree_in_support src dst _ _ (small_spans nested)), Hj.
   + exact Ho.
 - intro H. exists (integrate veq src dst zero plus minus (trees small) F).
   intros i Hi. destruct (proj1 (partition_member src dst _ _ (small_spans nested) i) Hi) as [Ht|Hc].
   + apply (integrate_correct veq src dst zero one plus times minus opp alg _ F
           (forest_acyclic (small_spans nested))), Ht.
   + specialize (H i Hc). rewrite <- (nested_chart_agrees F i Hi) in H.
     unfold chart, residual in H.
     set (d := gradient _ _ _ _ i) in *.
     replace (F i) with (plus (minus (F i) d) d) by ring.
     rewrite H. ring.
Qed.

Lemma kernel_indices_distinct : NoDup (new ++ chords small).
Proof.
 rewrite <- (new_chords nested).
 exact (NoDup_app_remove_l _ _ (Permutation_NoDup (partition_edges (large_spans nested)) ne)).
Qed.

Definition kernel_carrier := {F : I -> K | exact src dst minus old F}.
Definition kernel_coord (X : kernel_carrier) := large_chart (proj1_sig X).
Definition kernel_same (X Y : kernel_carrier) :=
 congruent src dst minus E (proj1_sig X) (proj1_sig Y).

Definition kernel_fill (h : I -> K) : kernel_carrier.
Proof.
 refine (exist _ (fill zero ieq (chords big) (fill zero ieq new h)) _).
 apply old_exact_iff_coordinates. intros i Hi.
 rewrite (chart_onto veq src dst zero one plus times minus opp alg ieq _ _ _
                (large_spans nested) ne).
 - unfold fill. destruct (in_dec ieq i new) as [Hnew|Hnew]; auto.
   exfalso. exact (disjoint_parts new (chords small) kernel_indices_distinct i Hnew Hi).
 - rewrite (new_chords nested); apply in_or_app; auto.
Defined.

Definition kernel_step (k : K) (X Y : kernel_carrier) : kernel_carrier.
Proof.
 refine (exist _ (fun i => plus (times k (proj1_sig X i)) (proj1_sig Y i)) _).
 destruct X as [F [p Hp]], Y as [G [q Hq]]. simpl.
 exists (fun x => plus (times k (p x)) (q x)). intros i Hi.
 rewrite (Hp i Hi), (Hq i Hi); unfold gradient; ring.
Defined.

Theorem restriction_kernel_chart :
 coordinate_chart plus times new kernel_coord kernel_fill kernel_step kernel_same.
Proof.
 constructor.
 - intros h i Hi. unfold kernel_coord, kernel_fill; cbn [proj1_sig].
   rewrite (chart_onto veq src dst zero one plus times minus opp alg ieq _ _ _
                  (large_spans nested) ne).
   + unfold fill. destruct (in_dec ieq i new); tauto.
   + rewrite (new_chords nested); apply in_or_app; auto.
 - intros k X Y i Hi. unfold kernel_coord, kernel_step; cbn [proj1_sig].
   apply (chart_linear veq src dst zero one plus times minus opp alg _ _ _ _ _ (large_spans nested)).
   apply (partition_member src dst _ _ (large_spans nested)); right.
   rewrite (new_chords nested); apply in_or_app; auto.
 - intros X Y. unfold kernel_same, kernel_coord.
   rewrite (chart_class veq src dst zero one plus times minus opp alg _ _ _ _ (large_spans nested)),
           (new_chords nested). split.
   + intros H i Hi. apply H, in_or_app; auto.
   + intros H i Hi. apply in_app_iff in Hi as [Hnew|Ho]; auto.
     rewrite (proj1 (old_exact_iff_coordinates _) (proj2_sig X) i Ho),
             (proj1 (old_exact_iff_coordinates _) (proj2_sig Y) i Ho). reflexivity.
Qed.

Theorem restriction_kernel_basis :
 finite_indexed_basis zero new kernel_coord kernel_fill kernel_step kernel_same
   (unit_family zero one ieq kernel_fill new).
Proof.
 apply (unit_cochains_form_basis zero one plus times minus opp alg);
   [apply restriction_kernel_chart|].
 exact (NoDup_app_remove_r _ _ kernel_indices_distinct).
Qed.

End Restriction.

Section KernelDimension.
Context {I V K : Type} (veq : forall x y : V, {x=y}+{x<>y})
        (ieq : forall x y : I, {x=y}+{x<>y}) (src dst : I -> V).
Context (zero one : K) (plus times minus : K -> K -> K) (opp : K -> K)
        (alg : ring_theory zero one plus times minus opp eq).

Theorem restriction_kernel_dimension vs E old (nd : NoDup E) :
 NoDup vs -> endpoints_in src dst vs E -> NoDup old -> incl old E ->
 let rank := beta veq src dst vs in
 rank old <= rank E /\
 exists big new (nested : nested_forests src dst E old big (scan veq src dst vs old) new),
   let extend := kernel_fill veq ieq alg nested nd in
   let basis := unit_family zero one ieq extend new in
   finite_indexed_basis zero new (kernel_coord veq zero plus (big:=big))
     extend (kernel_step alg) (kernel_same (E:=E)) basis /\
   length basis = rank E - rank old.
Proof.
 intros nv valid no sub. cbv zeta.
 destruct (choose_nested_forests veq ieq nv valid nd no sub) as [big [new [H count]]].
 split; [lia|]. exists big, new, H; split.
 - apply restriction_kernel_basis.
 - rewrite unit_basis_length; lia.
Qed.
End KernelDimension.
