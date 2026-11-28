From Stdlib Require Import List Lia Permutation.
Import ListNotations.
Set Implicit Arguments.

(* Edges are distinct identifiers with oriented endpoints.  A bipartite
   support uses the disjoint sum of the two vertex types. *)
Section Graph.
Context {I V : Type} (veq : forall x y : V, {x=y}+{x<>y})
        (src dst : I -> V).

Inductive linked (edges : list I) : V -> V -> Prop :=
| link_refl x : linked edges x x
| link_edge e : In e edges -> linked edges (src e) (dst e)
| link_sym x y : linked edges x y -> linked edges y x
| link_trans x y z : linked edges x y -> linked edges y z -> linked edges x z.

Lemma linked_map E D : incl E D -> forall x y, linked E x y -> linked D x y.
Proof. intros H x y L; induction L; eauto using linked. Qed.

Lemma linked_constant {T} E (p : V -> T) :
 (forall e, In e E -> p (src e) = p (dst e)) ->
 forall x y, linked E x y -> p x = p y.
Proof. intros H x y L; induction L; congruence || auto. Qed.

Record forest_state := State {
 root : V -> V; trees : list I; chords : list I; roots : list V
}.

Definition relabel (r : V -> V) (a b x : V) :=
 if veq (r x) b then a else r x.

Definition insert_edge (s : forest_state) (e : I) :=
 let a := root s (src e) in let b := root s (dst e) in
 if veq a b then State (root s) (trees s) (e :: chords s) (roots s)
 else State (relabel (root s) a b) (e :: trees s) (chords s)
            (remove veq b (roots s)).

Fixpoint scan (vertices : list V) (edges : list I) :=
 match edges with
 | [] => State (fun x => x) [] [] vertices
 | e :: tail => insert_edge (scan vertices tail) e
 end.

Inductive acyclic : list I -> Prop :=
| empty_forest : acyclic []
| bridge_edge e l : acyclic l -> ~linked l (src e) (dst e) -> acyclic (e::l).

Record spans (edges : list I) (s : forest_state) : Prop := {
 partition_edges : Permutation edges (trees s ++ chords s);
 forest_acyclic : acyclic (trees s);
 root_path : forall x, linked (trees s) x (root s x);
 root_edge : forall e, In e edges -> root s (src e) = root s (dst e)
}.

Theorem scan_spans vertices E : spans E (scan vertices E).
Proof.
 induction E as [|e E IH]; simpl.
 - constructor; simpl; eauto using linked, acyclic.
   intros; contradiction.
 - destruct (scan vertices E) as [r l c rs]. destruct IH as [P A R H].
   unfold insert_edge; simpl in *.
   assert (sub : incl l (e::l)) by (intros i Hi; now right).
   destruct (veq (r (src e)) (r (dst e))) as [same|different]; constructor; simpl.
   + eapply Permutation_trans; [apply perm_skip; exact P|apply Permutation_middle].
   + exact A.
   + exact R.
   + intros i [<-|Hi]; auto.
   + now apply perm_skip.
   + apply bridge_edge; auto. intro path. apply different.
     eapply linked_constant; [|exact path]. intros i Hi. apply H.
     eapply Permutation_in; [apply Permutation_sym; exact P|apply in_or_app; now left].
   + intro x. unfold relabel. destruct (veq (r x) (r (dst e))) as [rx|rx].
     * eapply link_trans; [apply (linked_map sub), R|]. rewrite rx.
       eapply link_trans; [apply link_sym, (linked_map sub), R|].
       eapply link_trans; [apply link_sym, (link_edge _ e); now left|].
       apply (linked_map sub), R.
     * apply (linked_map sub), R.
   + intros i [<-|Hi]; unfold relabel.
     * destruct (veq (r (src e)) (r (dst e))); try contradiction.
       destruct (veq (r (dst e)) (r (dst e))); congruence.
     * now rewrite (H i Hi).
Qed.

Lemma same_component vertices E x y :
 root (scan vertices E) x = root (scan vertices E) y <-> linked E x y.
Proof.
 pose proof (scan_spans vertices E) as H. destruct H as [P A R H].
 assert (sub : incl (trees (scan vertices E)) E).
 { intros i Hi; eapply Permutation_in; [apply Permutation_sym; exact P|apply in_or_app; now left]. }
 split.
 - intro eqr. eapply link_trans; [apply (linked_map sub), R|].
   rewrite eqr. apply link_sym, (linked_map sub), R.
 - apply linked_constant, H.
Qed.

Definition endpoints_in (vs : list V) (edges : list I) :=
 forall e, In e edges -> In (src e) vs /\ In (dst e) vs.

Lemma remove_one rs b : NoDup rs -> In b rs ->
 S (length (remove veq b rs)) = length rs /\ NoDup (remove veq b rs).
Proof.
 intros N; induction N as [|x xs fresh N IH]; simpl; [tauto|].
 intros [eqb|Hb].
 - subst x. destruct (veq b b); [rewrite notin_remove by exact fresh; auto|congruence].
 - destruct (veq b x) as [->|D]; [contradiction|].
   destruct (IH Hb) as [size nd]. simpl; split; [lia|].
   constructor; auto. intro K; apply in_remove in K; tauto.
Qed.

Record counted (vs : list V) (edges : list I) (s : forest_state) : Prop := {
 roots_distinct : NoDup (roots s);
 roots_cover : forall x, In x vs -> In (root s x) (roots s);
 roots_fixed : forall b, In b (roots s) -> In b vs /\ root s b = b;
 component_count : length (trees s) + length (roots s) = length vs
}.

Theorem scan_counts vs E : NoDup vs -> endpoints_in vs E -> counted vs E (scan vs E).
Proof.
 intros N; induction E as [|e E IH]; intro valid; simpl.
 - constructor; simpl; auto.
 - destruct (valid e (or_introl eq_refl)) as [Hs Ht].
   specialize (IH ltac:(intros i Hi; apply valid; now right)).
   destruct (scan vs E) as [r l c rs]; destruct IH as [nd cover fixed count].
   unfold insert_edge; simpl in *.
   destruct (veq (r (src e)) (r (dst e))) as [eqr|diff].
   + constructor; auto.
   + destruct (remove_one _ nd (cover _ Ht)) as [size nd'].
     constructor; simpl; auto.
     * intro x; unfold relabel. destruct (veq (r x) (r (dst e))).
       ** intros; apply in_in_remove; auto.
       ** intros; apply in_in_remove; auto.
     * intros b Hb. apply in_remove in Hb as [Hb D].
       destruct (fixed b Hb) as [B F]. split; auto. unfold relabel; rewrite F.
       destruct (veq b (r (dst e))); congruence.
     * lia.
Qed.

Definition beta vs E := length (chords (scan vs E)).

Theorem cycle_dimension_count vs E : NoDup vs -> endpoints_in vs E ->
 beta vs E = length E + length (roots (scan vs E)) - length vs.
Proof.
 intros N valid. pose proof (component_count (scan_counts N valid)).
 pose proof (Permutation_length (partition_edges (scan_spans vs E))).
 unfold beta. rewrite length_app in *. lia.
Qed.

Theorem edge_increment vs E e :
 (linked E (src e) (dst e) -> beta vs (e::E) = S (beta vs E)) /\
 (~linked E (src e) (dst e) -> beta vs (e::E) = beta vs E).
Proof.
 unfold beta; simpl; unfold insert_edge.
 destruct (veq (root (scan vs E) (src e)) (root (scan vs E) (dst e))) as [H|H];
 simpl; split; auto; intro K; exfalso.
 - apply K, (proj1 (same_component vs E _ _)), H.
 - apply H, (proj2 (same_component vs E _ _)), K.
Qed.

(* Processing the old support first gives nested cycle coordinates. *)
Lemma chord_extension vs extra old :
 exists new, chords (scan vs (extra ++ old)) = new ++ chords (scan vs old).
Proof.
 induction extra as [|e es [new IH]]; [now exists []|].
 simpl. unfold insert_edge. destruct (veq _ _); simpl; rewrite IH.
 - now exists (e::new).
 - now exists new.
Qed.
End Graph.
