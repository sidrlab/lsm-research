From Stdlib Require Import List Ring Permutation.
From SURKVI Require Import Forest Walks ForestWalk.
Import ListNotations.

Section Coordinates.
Context {I V K : Type} (veq : forall x y : V, {x=y}+{x<>y})
        (src dst : I -> V).
Context (zero one : K) (plus times minus : K -> K -> K) (opp : K -> K)
        (alg : ring_theory zero one plus times minus opp (@eq K)).
Add Ring coordinate_ring : alg.

(* Translate the target component each time the forest joins two roots.
   This computes an integrator in Type, without selecting a witness in Prop. *)
Fixpoint integrate (L : list I) (F : I -> K) : V -> K :=
 match L with
 | [] => fun _ => zero
 | e :: tail =>
   let p := integrate tail F in
   fun x => if decide_connected veq src dst tail (dst e) x
            then plus (p x) (residual src dst minus F p e)
            else p x
 end.

Lemma integrate_correct L F : acyclic src dst L ->
 realizes src dst minus L F (integrate L F).
Proof.
 intro forest. induction forest as [|e l Hl IH apart].
 - intros i H; contradiction.
 - intros i [<-|Hi]; simpl; unfold gradient; simpl.
   + destruct (decide_connected veq src dst l (dst e) (dst e)) as [_|D];
       [|exfalso; apply D, connected_refl].
     destruct (decide_connected veq src dst l (dst e) (src e)) as [C|_];
       [exfalso; apply apart, linked_iff_route, connected_sym, C|].
     unfold residual, gradient; ring.
   + rewrite (IH i Hi). unfold gradient.
     destruct (decide_connected veq src dst l (dst e) (dst i)) as [Hd|Hd],
              (decide_connected veq src dst l (dst e) (src i)) as [Hs|Hs]; try ring.
     * exfalso. apply Hs. eapply connected_trans; [exact Hd|].
       apply connected_sym, edge_connected, Hi.
     * exfalso. apply Hd. eapply connected_trans; [exact Hs|].
       apply edge_connected, Hi.
Qed.

Definition chart L F := residual src dst minus F (integrate L F).
Definition congruent E (F G : I -> K) :=
 exact src dst minus E (fun i => minus (F i) (G i)).

Lemma chart_tree L F : acyclic src dst L ->
 forall e, In e L -> chart L F e = zero.
Proof.
 intros H. apply (forest_residual_zero src dst zero one plus times minus opp alg).
 now apply integrate_correct.
Qed.

(* On every edge in the support, the coordinate can equally be evaluated
   with any integrator of the same forest data. *)
Lemma chart_spec E s F p : spans src dst E s ->
 realizes src dst minus (trees s) F p ->
 forall e, In e E -> chart (trees s) F e = residual src dst minus F p e.
Proof.
 intros H Hp e He. destruct (spans_return_route _ _ E s H e He) as [w Hw].
 unfold chart. rewrite <- (fundamental_cycle_sum src dst zero one plus times minus opp alg
   _ F _ e w (integrate_correct _ _ (forest_acyclic H)) Hw).
 exact (fundamental_cycle_sum src dst zero one plus times minus opp alg _ F p e w Hp Hw).
Qed.

Lemma partition_member E s (H : spans src dst E s) e :
 In e E <-> In e (trees s) \/ In e (chords s).
Proof.
 rewrite <- in_app_iff. split; apply Permutation_in.
 - apply (partition_edges H).
 - apply Permutation_sym, (partition_edges H).
Qed.

Theorem chart_class E s F G : spans src dst E s ->
 (congruent E F G <->
  forall e, In e (chords s) -> chart (trees s) F e = chart (trees s) G e).
Proof.
 intro H. set (p := integrate (trees s) F). set (q := integrate (trees s) G).
 pose proof (integrate_correct _ G (forest_acyclic H)) as Hg. fold q in Hg.
 split.
 - intros [v Hv] e He.
   assert (Hem : In e E) by (apply (partition_member _ _ H); now right).
   rewrite (chart_spec E s F (fun x => plus (q x) (v x)) H).
   + unfold chart, residual, gradient. fold q.
     specialize (Hv _ Hem). unfold gradient in Hv.
     replace (F e) with (plus (minus (F e) (G e)) (G e)) by ring.
     rewrite Hv. ring.
   + intros i Hi. pose proof (tree_in_support src dst E s H i Hi) as Hm.
     specialize (Hv i Hm); specialize (Hg i Hi). unfold gradient in *; cbn in Hv.
     replace (F i) with (plus (minus (F i) (G i)) (G i)) by ring.
     rewrite Hv, Hg. ring.
   + exact Hem.
 - intro same. exists (fun x => minus (p x) (q x)). intros i Hi.
   assert (eqr : chart (trees s) F i = chart (trees s) G i).
   { apply (partition_member _ _ H) in Hi as [Ht|Hc]; auto.
     rewrite !chart_tree by (apply (forest_acyclic H) || exact Ht). reflexivity. }
   unfold chart, residual, gradient in eqr. fold p q in eqr.
   unfold gradient; cbn beta.
   replace (minus (F i) (G i)) with
     (minus (plus (minus (F i) (minus (p (dst i)) (p (src i)))) (minus (p (dst i)) (p (src i)))) (G i)) by ring.
   rewrite eqr. ring.
Qed.

Theorem chart_linear E s k F G : spans src dst E s -> forall e, In e E ->
 chart (trees s) (fun i => plus (times k (F i)) (G i)) e =
 plus (times k (chart (trees s) F e)) (chart (trees s) G e).
Proof.
 intros H e He. set (p := integrate (trees s) F). set (q := integrate (trees s) G).
 rewrite (chart_spec E s _ (fun x => plus (times k (p x)) (q x)) H).
 - unfold chart, residual, gradient. fold p q. ring.
 - intros i Hi. rewrite (integrate_correct _ F (forest_acyclic H) _ Hi),
                        (integrate_correct _ G (forest_acyclic H) _ Hi).
   unfold gradient. fold p q. ring.
 - exact He.
Qed.

Lemma nodup_disjoint (l c : list I) : NoDup (l++c) -> forall e, In e l -> ~In e c.
Proof.
 induction l as [|x l IH]; simpl; [tauto|].
 intros N e [<-|He]; inversion N; subst.
 - intro H. apply H1, in_or_app; auto.
 - eapply IH; eauto.
Qed.

Variable ieq : forall x y : I, {x=y}+{x<>y}.
Definition fill (indices : list I) (h : I -> K) i :=
 if in_dec ieq i indices then h i else zero.

Theorem chart_onto E s h : spans src dst E s -> NoDup E ->
 forall e, In e (chords s) ->
 chart (trees s) (fill (chords s) h) e = h e.
Proof.
 intros H nd e He. pose proof (Permutation_NoDup (partition_edges H) nd) as N.
 rewrite (chart_spec E s _ (fun _ => zero) H).
 - unfold residual, gradient, fill. destruct (in_dec ieq e (chords s)); [ring|contradiction].
 - intros i Hi. unfold fill, gradient. destruct (in_dec ieq i (chords s)) as [C|C].
   + exfalso; eapply nodup_disjoint; eauto.
   + ring.
 - apply (partition_member _ _ H); now right.
Qed.
End Coordinates.
