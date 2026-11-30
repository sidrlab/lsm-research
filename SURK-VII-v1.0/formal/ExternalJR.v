From SURKVII Require Import DescriptiveSpec Streams JRReduction.
Import ListNotations.
From Stdlib Require Import Lia.
Set Universe Polymorphism.
Definition EventuallyZero (x : stream) := exists n, forall i, n <= i -> x i = false.
(* VII-XJR-01 *)
Lemma fin_not_delta : DecProp -> ~ RDelta full whole EventuallyZero.
(* Complement is INF. Diagonal prefix construction excludes a stabilizing
   binary learner; convert delta to learner with delta_stable. This part can
   share a proved lower-bound module with C03, without importing T09. *)
Proof.
intros D E. apply (proj2 (c03_inf D)).
apply (delta_stable _ _ D). apply (delta_equiv full whole (negP EventuallyZero) infinitely_one).
- intros x _. unfold negP, EventuallyZero. split.
  + intro H. destruct (D (infinitely_one x)) as [I'|I']; [exact I'|].
    exfalso; apply H. destruct (not_all_dec D _ I') as [n N]. exists n.
    intros i L. destruct (x i) eqn:B; auto. exfalso; apply N; exists i; auto.
  + intros H [n N]. destruct (H n) as [i [L B]]; rewrite (N i L) in B; discriminate.
- split; [exact (proj2 E)|].
  apply (sigma_equiv full whole EventuallyZero); [|exact (proj1 E)].
  intros x _; unfold negP; destruct (D (EventuallyZero x)); tauto.
Qed.
(* VII-XJR-02 *)
Lemma reduced_delta K (h : stream -> stream) (P : Pred stream) :
  DecProp -> CountChoice -> (forall x, K (h x)) -> cont_on whole h ->
  RDelta full K P -> RDelta full whole (fun x => P (h x)).
Proof.
intros _D _C R H [A B].
assert (Pull : forall U, RSigma full K U -> RSigma full whole (fun x => U (h x))).
{ intros U [L [Closed Cover]]. exists (fun j x => L j (h x)); split.
  - intros j x _ X. destruct (Closed j (h x) (R x) X) as [n N].
    assert (Bound : forall k, k < n -> exists m, forall s, m <= s ->
        forall y, pref s x y -> h x k = h y k).
    { intros k _. destruct (H x I k) as [m M]. exists m.
      intros s L' y P'; apply (M y I); eapply pref_weaken; eauto. }
    destruct (finite_bound _ n Bound) as [m M].
    exists m; intros y _ E. apply (N (h y) (R y)).
    intros i I'; apply (M m i); auto.
  - intros x _; apply Cover, R. }
split; [exact (Pull _ A)|exact (Pull _ B)].
Qed.
Record jr_node := {
  center : stream;
  region : Pred stream;
  label : list bool
}.
Definition child i (b : bool) := if b then 2*i+2 else 2*i+1.
Definition parent i := Nat.div2 (i-1).
Definition side i := Nat.even i.
Lemma parent_child i b : parent (child i b) = i.
Proof.
  destruct b; unfold parent, child;
    [replace (2*i+2-1) with (S (2*i)) by lia|replace (2*i+1-1) with (2*i) by lia];
    auto using Nat.div2_succ_double, Nat.div2_double.
Qed.
Lemma side_child i b : side (child i b) = b.
Proof.
  unfold child, side. destruct b.
  - rewrite Nat.even_add, Nat.even_mul. reflexivity.
  - rewrite Nat.even_add, Nat.even_mul. reflexivity.
Qed.
Lemma parent_lt i : 0 < i -> parent i < i.
Proof.
  intro H; unfold parent.
  destruct i; [lia|]. replace (S i-1) with i by lia.
  destruct i; [unfold Nat.div2; lia|].
  pose proof (Nat.le_div2 i); lia.
Qed.
Definition node_at (root : jr_node) (ns : list jr_node) i := nth i ns root.

Section Tree.
Context (D : DecProp) (C : CountChoice) (K : Pred stream) (g : stream -> stream).
Hypothesis KC : ClosedQ full K.
Hypothesis SO : forall U, OpenQ full U -> RSigma full K (fun x => U (g x)).

Definition node_good t := inclP (region t) K /\ ClosedQ full (region t) /\
  region t (center t) /\ cylinder (label t) (g (center t)).
Definition stage_good ns :=
  0 < length ns /\ Forall node_good ns /\
  forall t, In t ns -> irred K g (region t) (center t) (map label ns).
Definition link (i : nat) (A : list (list bool)) (p t : jr_node) :=
  inclP (region t) (region p) /\
  (forall y, region t y -> pref i (center t) y) /\
  (if side i then (forall y, region t y -> outside A (g y)) else center t = center p).
Definition step (root : jr_node) ns ts := exists t,
  ts = ns ++ [t] /\ stage_good ts /\
  link (length ns) (map label ns) (node_at root ns (parent (length ns))) t.

Lemma prefix_region_closed X x i : ClosedQ full X ->
  ClosedQ full (fun y => X y /\ pref i x y).
Proof.
  intro H. eapply open_equiv; [|apply closed_and; [exact H|apply cylinder_closed|exact D]].
  intros y _. unfold negP. assert (E : cylinder (prefix_word i x) y <-> pref i x y).
  { rewrite cylinder_prefix, prefix_length, prefix_eq; split; apply pref_sym. }
  now rewrite E.
Qed.
Lemma root_exists : ~ Pieces K g -> exists root, stage_good [root].
Proof.
  intro H.
  assert (E : ~ small K g K) by exact H.
  destruct (fresh_word D C K g K [] ltac:(firstorder) KC ltac:(intros x _ u []) E)
    as [x [u [X [U [_ I']]]]].
  exists {|center:=x; region:=K; label:=u|}.
  split; [simpl; lia|]. split.
  - constructor; [repeat split; auto; firstorder|constructor].
  - intros t [<-|[]]; exact I'.
Qed.
Lemma extend_stage root ns : stage_good ns -> exists ts, step root ns ts.
Proof.
  intros [Nonempty [NG All]].
  pose (i := length ns). pose (A := map label ns).
  pose (p := node_at root ns (parent i)).
  assert (I' : In p ns) by (unfold p, node_at; apply nth_In, parent_lt; exact Nonempty).
  pose proof (All p I') as P. change (irred K g (region p) (center p) A) in P.
  rewrite Forall_forall in NG. destruct (NG p I') as [InK [Closed [Has HasLabel]]].
  destruct (side i) eqn:B.
  - assert (E : ~ small K g (fun x => region p x /\ outside A (g x))).
    { intro N; apply (P 0). eapply small_mono; [|exact N]; firstorder. }
    destruct (outside_closed_part D C K g SO (region p) A InK Closed E)
      as [X [Below [ClosedX [Outside Big]]]].
    assert (XK : inclP X K) by (intros y Y; now apply InK, Below).
    destruct (protect_list D C K g KC SO X A (map (fun s => (region s,center s)) ns)
      XK ClosedX Outside Big ltac:(intros Q q M; apply in_map_iff in M as [s [F In']];
      injection F as <- <-; apply All, In')) as [x [u [X_x [U [_ [Ir Keep]]]]]].
    pose (t := {|center:=x; region:=fun y => X y /\ pref i x y; label:=u|}).
    exists (ns++[t]),t. split; [reflexivity|]. split.
    + split; [rewrite length_app; simpl; lia|]. split.
      * apply Forall_app; split; [now apply Forall_forall|].
        constructor; [|constructor]. unfold node_good; cbn.
        split; [intros y [Y _]; apply XK,Y|]. split; [apply prefix_region_closed, ClosedX|].
        split; [split; auto using pref_refl|exact U].
      * intros v V. rewrite map_app. apply in_app_iff in V as [V|[<-|[]]].
        -- apply (irred_targets_mono K g _ _ (u::A)).
           ++ intros y L; apply in_app_iff in L as [L|[<-|[]]]; simpl; auto.
           ++ apply Keep; apply in_map_iff; now exists v.
        -- apply (irred_targets_mono K g _ _ (u::A)).
           ++ intros y L; apply in_app_iff in L as [L|[<-|[]]]; simpl; auto.
           ++ apply irred_narrow. intros n No; apply (Ir n).
              eapply small_mono; [|exact No].
              intros y [Y [N F]]. split; [exact Y|]. split; [|exact F].
              apply outside_cons; split; [now apply Outside|apply (N u); simpl; auto].
    + unfold link. fold i A p. rewrite B. unfold t; cbn.
      split; [intros y [Y _]; now apply Below|]. split; [intros y [_ E']; exact E'|].
      intros y [Y _]; apply Outside,Y.
  - pose (t := {|center:=center p; region:=fun y => region p y /\ pref i (center p) y;
       label:=label p|}).
    assert (L : In (label p) A) by (apply in_map; exact I').
    exists (ns++[t]),t. split; [reflexivity|]. split.
    + split; [rewrite length_app; simpl; lia|]. split.
      * apply Forall_app; split; [now apply Forall_forall|].
        constructor; [|constructor]. unfold node_good; cbn.
        split; [intros y [Y _]; apply InK,Y|]. split; [apply prefix_region_closed, Closed|].
        split; [split; auto using pref_refl|exact HasLabel].
      * intros v V. rewrite map_app.
        assert (Same : incl (A ++ [label t]) A).
        { intros y E'; apply in_app_iff in E' as [E'|[<-|[]]]; auto. }
        apply (irred_targets_mono K g _ _ A); [exact Same|].
        apply in_app_iff in V as [V|[<-|[]]]; [apply All,V|apply irred_narrow,P].
    + unfold link. fold i A p. rewrite B. unfold t; cbn. firstorder.
Qed.

Lemma tree_stages (Choice : DepChoice) root : stage_good [root] ->
  exists f : nat -> list jr_node,
    f 0 = [root] /\ (forall n, stage_good (f n)) /\ (forall n, step root (f n) (f (S n))).
Proof.
  intro H.
  pose (R := fun ns ts => (stage_good ns /\ step root ns ts) \/ (~ stage_good ns /\ ts = ns)).
  assert (Total : forall ns, exists ts, R ns ts).
  { intro ns; destruct (D (stage_good ns)) as [P|P].
    - destruct (extend_stage root ns P) as [ts S']; exists ts; now left.
    - exists ns; now right. }
  destruct (Choice _ R Total [root]) as [f [F G]]. exists f; split; [exact F|].
  assert (J : forall n, stage_good (f n)).
  { induction n; [now rewrite F|].
    destruct (G n) as [[_ [t [_ [E _]]]]|[E _]]; [exact E|contradiction]. }
  split; [exact J|]. intro n; destruct (G n) as [[_ S']|[N _]]; [exact S'|].
  exfalso; apply N,J.
Qed.

Lemma checked_tree (Choice : DepChoice) : ~ Pieces K g ->
  exists nodes : nat -> jr_node,
    (forall i, node_good (nodes i)) /\
    (forall i b, link (child i b) (map label (map nodes (seq 0 (child i b))))
      (nodes i) (nodes (child i b))).
Proof.
  intro No. destruct (root_exists No) as [root R].
  destruct (tree_stages Choice root R) as [f [F [Good Step]]].
  assert (Len : forall n, length (f n) = S n).
  { induction n; [now rewrite F|]. destruct (Step n) as [t [T _]].
    rewrite T, length_app, IHn; simpl; lia. }
  pose (nodes := fun n => node_at root (f n) n).
  assert (Nth : forall n m, n <= m -> node_at root (f m) n = nodes n).
  { intros n m L; induction L; [reflexivity|]. destruct (Step m) as [t [T _]].
    unfold node_at in *. rewrite T, app_nth1; [exact IHL|rewrite Len; lia]. }
  exists nodes; split.
  - intro n. destruct (Good n) as [_ [G _]]. rewrite Forall_forall in G.
    apply G, nth_In. rewrite Len; lia.
  - intros i b. pose (j := child i b).
    assert (L : 0 < j) by (unfold j, child; destruct b; lia).
    assert (P : parent j = i) by apply parent_child.
    assert (Pos : i < j) by (rewrite <- P; apply parent_lt,L).
    change (link j (map label (map nodes (seq 0 j))) (nodes i) (nodes j)).
    destruct j as [|j]; [lia|].
    destruct (Step j) as [t [T [_ Link]]]. rewrite Len in Link. rewrite P in Link.
    rewrite Nth in Link by lia.
    assert (Self : nodes (S j) = t).
    { unfold nodes, node_at. rewrite T, app_nth2, Len, Nat.sub_diag; [reflexivity|rewrite Len; lia]. }
    assert (Map : f j = map nodes (seq 0 (S j))).
    { apply (nth_ext _ _ root root); rewrite ?length_map, ?length_seq, Len; [reflexivity|].
      intros k J. assert (E' : k < S j) by exact J.
      rewrite (nth_indep (map nodes (seq 0 (S j))) root (nodes 0)) by (rewrite length_map, length_seq; exact E').
      rewrite map_nth, seq_nth by exact E'. apply Nth; lia. }
    change (link (S j) (map label (map nodes (seq 0 (S j)))) (nodes i) (nodes (S j))).
    rewrite <- Map, Self. exact Link.
Qed.
End Tree.

Fixpoint branch (x : stream) n :=
  match n with 0 => 0 | S m => child (branch x m) (x m) end.
Lemma branch_bound x n : n <= branch x n.
Proof. induction n; [lia|]. simpl; unfold child; destruct (x n); lia. Qed.
Lemma branch_prefix x y n : pref n x y -> branch x n = branch y n.
Proof.
  induction n; [reflexivity|]. intro E. simpl.
  rewrite (E n) by lia. f_equal. apply IHn; apply (pref_weaken n (S n)); [lia|exact E].
Qed.

(* VII-XJR-03 *)
Lemma jr_bad_reduction : DecProp -> CountChoice -> DepChoice ->
  forall K g, extset K -> ExtStream g -> Compact full K ->
  (forall U, OpenQ full U -> RSigma full K (fun x => U (g x))) ->
  ~ Pieces K g ->
  exists (u : Pred stream) (h : stream -> stream),
    OpenQ full u /\ cont_on whole h /\
    (forall x, K (h x)) /\ (forall x, EventuallyZero x <-> u (g (h x))).
(* Hard external obligation. Use the corrected proof by Kacena, Motto Ros
   and Semmes, Lemma 5 / metric Theorem 1. Track closed witnesses, fresh
   open targets, irreducibility, nested neighbourhoods with vanishing
   diameter and branch limits in compact K. Or instantiate an audited
   library theorem with compact metrizable K and Cantor target. In either
   route verify truth directions and FIN polarity. *)
Proof.
intros D C DC K g EK Ext CK SO No.
pose proof (compact_is_closed K D EK CK) as Cl.
destruct (checked_tree D C K g Cl SO DC No) as [nodes [NG Link]].
pose (h := fun x i => center (nodes (branch x (S i))) i).
pose (open_target := fun y => exists n, cylinder (label (nodes n)) y).
assert (Sub : forall x n m, n <= m ->
  inclP (region (nodes (branch x m))) (region (nodes (branch x n)))).
{ intros x n m L; induction L; [firstorder|].
  intros y Y. apply IHL. exact (proj1 (Link (branch x m) (x m)) y Y). }
assert (Close : forall x n, pref n (center (nodes (branch x n))) (h x)).
{ intros x n i I. unfold h.
  pose proof (branch_bound x (S i)) as B.
  assert (E : region (nodes (branch x (S i))) (center (nodes (branch x n)))).
  { apply (Sub x (S i) n); [lia|exact (proj1 (proj2 (proj2 (NG _))))]. }
  pose proof (proj1 (proj2 (Link (branch x i) (x i)))) as Narrow.
  symmetry. apply (Narrow _ E i); simpl in B; lia. }
assert (Limit : forall x n, region (nodes (branch x n)) (h x)).
{ intros x n. destruct (D (region (nodes (branch x n)) (h x))) as [X|X]; auto.
  exfalso. destruct (proj1 (proj2 (NG (branch x n))) (h x) I X) as [m M].
  pose (j := Nat.max n m); apply (M (center (nodes (branch x j))) I).
  - apply pref_sym. eapply pref_weaken; [|apply Close]; unfold j; lia.
  - apply (Sub x n j); [unfold j; lia|exact (proj1 (proj2 (proj2 (NG _))))]. }
exists open_target,h. split.
- intros y _ [j J]. exists (length (label (nodes j))); intros z _ P.
  exists j; eapply cylinder_transfer; eauto.
- split.
  + intros x _ i. exists (S i); intros y _ E.
    unfold h; now rewrite (branch_prefix x y (S i) E).
  + split.
    * intros x; exact (proj1 (NG _) _ (Limit x 0)).
    * intro x. split.
      -- intros [n N].
         assert (Eq : forall m, n <= m -> center (nodes (branch x m)) = center (nodes (branch x n))).
         { intros m L; induction L; [reflexivity|].
           pose proof (proj2 (proj2 (Link (branch x m) (x m)))) as Z.
           rewrite side_child, (N m L) in Z. simpl. now rewrite (N m L), Z, IHL. }
         exists (branch x n). assert (E : eqs (h x) (center (nodes (branch x n)))).
         { intro i; pose (j := Nat.max n (S i)).
           rewrite <- (Eq j ltac:(unfold j; lia)).
           symmetry; apply (Close x j i); unfold j; lia. }
         eapply cylinder_transfer; [exact (proj2 (proj2 (proj2 (NG _))))|].
         intros i _; symmetry; apply (Ext _ _ E).
      -- intro H. destruct H as [n N].
         destruct (D (EventuallyZero x)) as [X|X]; [exact X|]. exfalso.
         assert (E : exists m, n <= m /\ x m = true).
         { destruct (D (exists m, n <= m /\ x m = true)) as [E|E]; auto.
           exfalso; apply X. exists n; intros i L; destruct (x i) eqn:B; auto.
           exfalso; apply E; exists i; auto. }
         destruct E as [m [L B]].
         pose proof (proj2 (proj2 (Link (branch x m) (x m)))) as O.
         rewrite side_child, B in O.
         pose proof (Limit x (S m)) as Lm.
         change (region (nodes (child (branch x m) (x m))) (h x)) in Lm.
         rewrite B in Lm. specialize (O (h x) Lm).
         apply (O (label (nodes n))); [|exact N].
         apply in_map, in_map, in_seq. pose proof (branch_bound x (S m)) as Bound.
         change (S m <= child (branch x m) (x m)) in Bound. rewrite B in Bound; lia.
Qed.
(* VII-XJR-04 *)
Theorem jr_compact_independent : DecProp -> CountChoice -> DepChoice -> JRcompact.
(* A bad reduction pulls the purported delta preimage back to FIN. *)
Proof.
intros D C DC K g EK Ext Comp H.
destruct (D (Pieces K g)) as [P|P]; auto. exfalso.
destruct (jr_bad_reduction D C DC K g EK Ext Comp
  (fun O E => proj1 (H O E)) P) as [u [h [O [Cont [R E]]]]].
apply (fin_not_delta D).
eapply delta_equiv; [intros x _; symmetry; apply E|].
exact (reduced_delta K h (fun x => u (g x)) D C R Cont (H u O)).
Qed.
