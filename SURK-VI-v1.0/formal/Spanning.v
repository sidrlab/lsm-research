From Stdlib Require Import List Permutation Ring Lia.
From SURKVI Require Import Forest Walks ForestWalk Coordinates.
Import ListNotations.

Section ForestOrder.
Context {I V : Type} (veq : forall x y : V, {x=y}+{x<>y})
        (src dst : I -> V).
Local Abbreviation run := (scan veq src dst).

Theorem scan_forest vs L : acyclic src dst L ->
 trees (run vs L) = L /\ chords (run vs L) = [].
Proof.
 intro H. induction H as [|e l Hl [T C] apart]; simpl; auto.
 unfold insert_edge. destruct (veq _ _) as [same|different].
 - exfalso. apply apart, (proj1 (same_component veq src dst vs l _ _)), same.
 - simpl; now rewrite T, C.
Qed.

(* The list order is arbitrary. Every prescribed spanning forest is
   obtainable by processing its edges before the other edges. *)
Theorem realize_spanning_forest vs L extra :
 acyclic src dst L -> (forall e, In e extra -> linked src dst L (src e) (dst e)) ->
 trees (run vs (extra ++ L)) = L /\ chords (run vs (extra ++ L)) = extra.
Proof.
 intros forest. induction extra as [|e es IH]; intro reaches; simpl.
 - apply scan_forest, forest.
 - destruct (IH ltac:(intros i Hi; apply reaches; now right)) as [T C].
   unfold insert_edge. destruct (veq _ _) as [same|apart].
   + simpl; now rewrite T,C.
   + exfalso. apply apart, (proj2 (same_component veq src dst vs (es++L) _ _)).
     eapply linked_map; [apply incl_appr, incl_refl|apply reaches; now left].
Qed.

Lemma scan_vertex_enumeration vs ws E :
 root (run vs E) = root (run ws E) /\ trees (run vs E) = trees (run ws E) /\
 chords (run vs E) = chords (run ws E).
Proof.
 induction E as [|e E [R [T C]]]; simpl; auto. unfold insert_edge; rewrite R.
 destruct (veq _ _); simpl; now rewrite ?T, ?C, ?R.
Qed.

Theorem isolated_vertex vs E v : NoDup vs -> ~In v vs -> endpoints_in src dst vs E ->
 beta veq src dst (v::vs) E = beta veq src dst vs E /\
 length (roots (run (v::vs) E)) = S (length (roots (run vs E))).
Proof.
 intros nd fresh ends.
 destruct (scan_vertex_enumeration (v::vs) vs E) as [_ [T C]].
 unfold beta; rewrite C; split; auto.
 pose proof (component_count (scan_counts veq nd ends)) as A.
 assert (ends' : endpoints_in src dst (v::vs) E).
 { intros i Hi; destruct (ends i Hi); split; now right. }
 pose proof (component_count (scan_counts veq (NoDup_cons v fresh nd) ends')) as B.
 rewrite T in B. simpl in B; lia.
Qed.
Theorem insertion_component_count vs E e :
 NoDup vs -> endpoints_in src dst vs (e::E) ->
 let count := fun l => length (roots (run vs l)) in
 (linked src dst E (src e) (dst e) -> count (e::E) = count E) /\
 (~linked src dst E (src e) (dst e) -> S (count (e::E)) = count E).
Proof.
 intros nv valid; cbv zeta.
 assert (ends : endpoints_in src dst vs E) by (intros i Hi; apply valid; now right).
 pose proof (scan_counts veq nv ends) as old.
 pose proof (proj2 (valid e (or_introl eq_refl))) as member.
 pose proof (remove_one veq _ (roots_distinct old) (roots_cover old _ member)) as [size _].
 simpl. unfold insert_edge. destruct (veq _ _) as [same|apart]; simpl; split; auto.
 - intro D. exfalso. apply D, (proj1 (same_component veq src dst vs E _ _)), same.
 - intro C. exfalso. apply apart, (proj2 (same_component veq src dst vs E _ _)), C.
Qed.
End ForestOrder.

Section NewCoordinate.
Context {I V K : Type} (ieq : forall x y : I, {x=y}+{x<>y})
        (veq : forall x y : V, {x=y}+{x<>y}) (src dst : I -> V).
Context (zero one : K) (plus times minus : K -> K -> K) (opp : K -> K)
        (alg : ring_theory zero one plus times minus opp (@eq K)).
Add Ring insertion_ring : alg.

Theorem internal_edge_free vs E e F k :
 ~In e E -> linked src dst E (src e) (dst e) ->
 let s := scan veq src dst vs (e::E) in
 exists G, (forall i, In i E -> G i = F i) /\
   In e (chords s) /\ chart veq src dst zero plus minus (trees s) G e = k.
Proof.
 intros fresh path; cbv zeta.
 set (old := scan veq src dst vs E).
 set (p := integrate veq src dst zero plus minus (trees old) F).
 set (G := fun i => if ieq i e then plus k (gradient src dst minus p e) else F i).
 assert (agree : forall i, In i E -> G i = F i).
 { intros i Hi. unfold G. destruct (ieq i e); [subst; contradiction|reflexivity]. }
 exists G. split; auto.
 pose proof (scan_spans veq src dst vs (e::E)) as H.
 assert (same := proj2 (same_component veq src dst vs E _ _) path).
 fold old in same.
 change (spans src dst (e::E) (insert_edge veq src dst old e)) in H.
 change (In e (chords (insert_edge veq src dst old e)) /\
   chart veq src dst zero plus minus (trees (insert_edge veq src dst old e)) G e = k).
 unfold insert_edge in H |- *. destruct (veq _ _) as [eqr|apart]; [|contradiction].
 split; [now left|].
 rewrite (chart_spec veq src dst zero one plus times minus opp alg _ _ G p H).
 - unfold residual, G. destruct (ieq e e); [ring|contradiction].
 - intros i Hi. simpl in Hi. rewrite agree.
   + apply (integrate_correct veq src dst zero one plus times minus opp alg _ F
              (forest_acyclic (scan_spans veq src dst vs E))), Hi.
   + apply (tree_in_support src dst _ _ (scan_spans veq src dst vs E)), Hi.
 - now left.
Qed.
End NewCoordinate.
