From SURKVII Require Export Semantics.
Import ListNotations.
From Stdlib Require Import Lia.
Set Universe Polymorphism.
Definition truth_bit (d : DecProp) (P : Prop) := if d P then true else false.
Lemma truth_bit_spec d P : truth_bit d P = true <-> P.
Proof. unfold truth_bit; destruct (d P); intuition discriminate. Qed.
Lemma truth_bit_ext d P Q : (P <-> Q) -> truth_bit d P = truth_bit d Q.
Proof. intro E; apply eq_true_iff_eq; rewrite !truth_bit_spec; exact E. Qed.
Lemma not_all_dec (d : DecProp) {T : Type} (P : T -> Prop) :
  ~ (forall x, P x) -> exists x, ~P x.
Proof.
  intro H; destruct (d (exists x, ~P x)) as [E|E]; auto.
  exfalso; apply H; intro x; destruct (d (P x)); firstorder.
Qed.
Lemma sameP_sym {W} (P Q : Pred W) : sameP P Q -> sameP Q P.
Proof. unfold sameP; firstorder. Qed.
Lemma finite_from_uniform {W} (a : Obs W) (K : Pred W) (p : W -> bool) n :
  (forall w v, K w -> K v -> pref n (a w) (a v) -> p w = p v) ->
  forall d : DecProp, exists h, forall w, K w -> ev h (a w) = p w.
Proof.
  intros E D. exists (formula_table n (fun u =>
    truth_bit D (exists w, K w /\ cylinder u (a w) /\ p w = true))).
  intros w K_w. rewrite formula_table_correct. apply eq_true_iff_eq.
  rewrite truth_bit_spec; split.
  - intros [v [K_v [C B]]]. rewrite <- B. apply E; auto.
    apply prefix_eq. apply cylinder_prefix in C; now rewrite prefix_length in C.
  - intro B; exists w; auto using cylinder_word.
Qed.

(* VII-L02-01 *)
Theorem t01_finite {W} (a : Obs W) P : DecProp -> (FiniteQ a P <->
  exists n (rows : list (list bool)), Forall (fun u => length u = n) rows /\
    forall w, P w <-> In (prefix_word n (a w)) rows).
Proof.
intro D; split.
- intros [p H]. exists (horizon p), (filter (fun u => ev p (padded_word u)) (words (horizon p))).
  split.
  + apply Forall_forall; intros u I; apply filter_In in I; apply words_spec; tauto.
  + intro w; rewrite <- (H w). unfold true_on; rewrite filter_In, words_spec, prefix_length.
    assert (E : ev p (padded_word (prefix_word (horizon p) (a w))) = ev p (a w)).
    { apply finite_horizon; intros i I. unfold padded_word; apply prefix_nth; exact I. }
    rewrite E; tauto.
- intros [n [rows [_ H]]].
  exists (formula_table n (fun u => truth_bit D (In u rows))).
  intro w. unfold true_on. rewrite formula_table_correct, truth_bit_spec. symmetry; auto.
Qed.
(* VII-L02-02 *)
Theorem t01_local {W} (a : Obs W) P : DecProp ->
  (LocalQ a P <-> OpenQ a P /\ OpenQ a (negP P)).
Proof.
intro D; split.
- intro L; split; intros w _ C; destruct (L w) as [n H]; exists n;
  intros v _ E; specialize (H v E); unfold negP in *; tauto.
- intros [A B] w. destruct (D (P w)) as [H|H].
  + destruct (A w I H) as [n E]; exists n; intros v J; specialize (E v I J); tauto.
  + destruct (B w I H) as [n E]; exists n; intros v J; specialize (E v I J); unfold negP in *; tauto.
Qed.
(* VII-L02-03 *)
Lemma stable_delta {W} (a : Obs W) P : DecProp -> StableQ a P -> RDelta a whole P.
(* For each bit use the union_N of intersections_{n>=N} of that colour.
   For openness of the complement of a countable intersection use DecProp
   to extract a failing index; the equivalence at a correct stage yields the bit. *)
Proof.
intros D [h H].
assert (C : forall b : bool, RSigma a whole (fun w => if b then P w else ~ P w)).
{ intro b. exists (fun N w => forall n, N <= n -> ev (h n) (a w) = b).
  split.
  - intros N w _ E. unfold negP in E.
    destruct (not_all_dec D _ E) as [n I].
    assert (L : N <= n) by (destruct (Nat.le_gt_cases N n); [auto|exfalso; apply I; lia]).
    exists (horizon (h n)). intros v _ A G. apply I; intros _.
    rewrite (finite_horizon (h n) (a w) (a v) A). apply G; auto.
  - intros w _. destruct (H w) as [M R]. split.
    + intro B; exists M; intros n L; specialize (R n L).
      destruct b, (ev (h n) (a w)); simpl in *; intuition discriminate.
    + intros [N B]. specialize (B (Nat.max M N) ltac:(lia)).
      specialize (R (Nat.max M N) ltac:(lia)).
      destruct b; simpl; [tauto|intro V; apply R in V; congruence]. }
split; [exact (C true)|exact (C false)].
Qed.
Lemma finite_bound (A : nat -> nat -> Prop) n :
  (forall j, j < n -> exists m, forall t, m <= t -> A j t) ->
  exists m, forall t j, m <= t -> j < n -> A j t.
Proof.
  induction n as [|n IH]; intro H.
  - exists 0; lia.
  - destruct (IH ltac:(intros; apply H; lia)) as [m J].
    destruct (H n ltac:(lia)) as [r R]. exists (Nat.max m r).
    intros t j E L; destruct (Nat.eq_dec j n) as [->|N]; [apply R|apply J]; lia.
Qed.
Lemma least_nat (D : DecProp) (P : nat -> Prop) :
  (exists j, P j) -> exists j, P j /\ forall i, i < j -> ~ P i.
Proof.
  intros [j H]. induction j as [j IH] using (well_founded_induction Nat.lt_wf_0).
  destruct (D (exists i, i < j /\ P i)) as [[i [I E]]|N].
  - exact (IH i I E).
  - exists j; split; auto. intros i I E; apply N; now exists i.
Qed.

(* VII-L02-04 *)
Lemma delta_stable {W} (a : Obs W) P : DecProp -> RDelta a whole P -> StableQ a P.
(* Interleave closed covers of both colours. Each finite prefix table chooses
   first compatible j<=n with a default bit. Discard finitely many false
   positives using relative closedness; no global code for the cover is inferred. *)
Proof.
intros D [[A [AC AH]] [B [BC BH]]].
pose (K := fun j : nat => match slot j with inl i => A i | inr i => B i end).
pose (color := fun j : nat => match slot j with inl _ => true | inr _ => false end).
assert (KC : forall j, ClosedQ a (K j)) by (intro j; unfold K; destruct (slot j); [apply AC|apply BC]).
assert (KH : forall w, exists j, K j w).
{ intro w. destruct (D (P w)) as [H|H].
  - apply (AH w I) in H as [i I']; exists (oldidx i); unfold K; now rewrite (proj1 (slots i)).
  - apply (BH w I) in H as [i I']; exists (newidx i); unfold K; now rewrite (proj2 (slots i)). }
assert (KB : forall w j, K j w -> (color j = true <-> P w)).
{ intros w j. unfold K, color. destruct (slot j) as [i|i]; intro H.
  - assert (P w) by (apply (AH w I); now exists i). tauto.
  - assert (~P w) by (apply (BH w I); now exists i). intuition discriminate. }
pose (compatible := fun (u : list bool) j => exists w, K j w /\ cylinder u (a w)).
pose (table := fun n u => match find (fun j => truth_bit D (compatible u j)) (seq 0 (S n))
  with Some j => color j | None => false end).
exists (fun n => formula_table n (table n)). intro w.
destruct (least_nat D (fun j => K j w) (KH w)) as [j [J minJ]].
assert (early : forall i, i < j -> exists m, forall t, m <= t ->
  ~ compatible (prefix_word t (a w)) i).
{ intros i I'. destruct (KC i w I (minJ i I')) as [m E]. exists m.
  intros t T [v [V C]]. apply (E v I); [|exact V].
  apply (pref_weaken m t). exact T. apply pref_sym, prefix_eq.
  apply cylinder_prefix in C; now rewrite prefix_length in C. }
destruct (finite_bound _ j early) as [m M]. exists (Nat.max m j).
intros n N. rewrite formula_table_correct. unfold table.
assert (F : find (fun i => truth_bit D (compatible (prefix_word n (a w)) i))
  (seq 0 (S n)) = Some j).
{ assert (I' : j < S n) by lia.
  assert (C : compatible (prefix_word n (a w)) j) by (exists w; auto using cylinder_word).
  assert (No : forall i, i < j ->
    truth_bit D (compatible (prefix_word n (a w)) i) = false).
  { intros i L. destruct (truth_bit D (compatible (prefix_word n (a w)) i)) eqn:E; auto.
    apply truth_bit_spec in E; exfalso; exact (M n i ltac:(lia) L E). }
  assert (Search : forall l i, i <= j -> j < i+l ->
    find (fun t => truth_bit D (compatible (prefix_word n (a w)) t)) (seq i l) = Some j).
  { induction l as [|l IH]; intros i L R.
  - lia.
  - simpl. destruct (Nat.eq_dec i j) as [->|E].
    + apply (truth_bit_spec D) in C; now rewrite C.
    + rewrite No by lia. apply IH; lia. }
  apply Search; simpl; lia. }
rewrite F; now apply KB.
Qed.
(* VII-L02-05 *)
Theorem t01_stable {W} (a : Obs W) P : DecProp ->
  (StableQ a P <-> RDelta a whole P).
Proof.
intro D; split; auto using stable_delta, delta_stable.
Qed.
(* VII-L02-06 *)
Theorem t01_full {W} (a : Obs W) P : DetQ a P <->
  exists U : Pred stream, (forall x y, eqs x y -> (U x <-> U y)) /\
    forall w, P w <-> U (a w).
(* Use image of true worlds; values outside the realized image are immaterial. *)
Proof.
split.
- intro H. exists (fun x => exists w, eqs x (a w) /\ P w). split.
  + intros x y E; split; intros [w [F I]]; exists w; split; auto;
    eapply eqs_trans; eauto using eqs_sym.
  + intro w; split.
    * intro I; exists w; split; [intro i; reflexivity|auto].
    * intros [v [E J]]; now apply (H w v E).
- intros [U [E H]] w v F; rewrite !H; auto.
Qed.
Lemma finite_local {W} (a : Obs W) P : FiniteQ a P -> LocalQ a P.
Proof.
  intros [p H] w. exists (horizon p); intros v E.
  rewrite <- (H w), <- (H v). unfold true_on; now rewrite (finite_horizon p (a w) (a v) E).
Qed.
Lemma stable_det {W} (a : Obs W) P : StableQ a P -> DetQ a P.
Proof.
  intros [h H] w v E. destruct (H w) as [n N]; destruct (H v) as [m M].
  rewrite <- (N (Nat.max n m)), <- (M (Nat.max n m)) by lia.
  rewrite (ev_local (h (Nat.max n m)) (a w) (a v)) by (intros i _; apply E); tauto.
Qed.

(* VII-L02-07 *)
Theorem t01_chain {W} (a : Obs W) (P : Pred W) : DecProp ->
  (FiniteQ a P -> LocalQ a P) /\ (LocalQ a P -> StableQ a P) /\
  (StableQ a P -> DetQ a P).
Proof.
intro D; split; [apply finite_local|]. split; [|apply stable_det].
intro L. destruct (proj1 (t01_local a P D) L) as [A B].
apply delta_stable; [exact D|]. split.
- exists (fun _ => P). split; [intro j; exact B|]. intros w _; split; [intro H; now exists 0|intros [j H]; exact H].
- exists (fun _ => negP P). split.
  + intros j w _ H. unfold negP in H. destruct (D (P w)) as [E|E]; [|tauto].
    destruct (A w I E) as [n N]. exists n; intros v _ F G; apply G, (N v I F).
  + intros w _; split; [intro H; now exists 0|intros [j H]; exact H].
Qed.
Lemma cylinder_append u v x : cylinder (u ++ v) x -> cylinder u x.
Proof.
  intros H i I. rewrite <- (app_nth1 u v false I).
  apply H; rewrite length_app; lia.
Qed.
Lemma cylinder_snoc u b x : cylinder u x -> x (length u) = b -> cylinder (u ++ [b]) x.
Proof.
  intros C E i I. rewrite length_app in I; simpl in I.
  destruct (Nat.lt_ge_cases i (length u)) as [L|L].
  - rewrite app_nth1 by exact L; auto.
  - rewrite app_nth2 by exact L.
    replace i with (length u) by lia. now rewrite Nat.sub_diag.
Qed.
Lemma prefix_snoc n x : prefix_word (S n) x = prefix_word n x ++ [x n].
Proof.
  unfold prefix_word. replace (S n) with (n+1) by lia.
  now rewrite seq_app, map_app, Nat.add_0_l.
Qed.

(* VII-L02-08 *)
Lemma compact_full_stream : DecProp -> Compact full whole.
(* Classical binary tree proof for an arbitrary cover of cylinders without a
   finite subcover. Recurse on a child still without a finite subcover. *)
Proof.
intros D U Cover.
pose (covered := fun u => exists us, Forall U us /\
  forall x, cylinder u x -> exists v, In v us /\ cylinder v x).
assert (merge : forall u, covered (u ++ [false]) -> covered (u ++ [true]) -> covered u).
{ intros u [xs [X FX]] [ys [Y FY]]. exists (xs ++ ys); split; [now apply Forall_app|].
  intros x C. destruct (x (length u)) eqn:E.
  - destruct (FY x (cylinder_snoc u true x C E)) as [v [V H]].
    exists v; split; auto using in_or_app.
  - destruct (FX x (cylinder_snoc u false x C E)) as [v [V H]].
    exists v; split; auto using in_or_app. }
destruct (D (covered [])) as [[us [H F]]|N].
- exists us; split; auto. intros x _; apply F. intros i I; simpl in I; lia.
- pose (next := fun u => truth_bit D (covered (u ++ [false]))).
  assert (away : forall u, ~ covered u -> ~ covered (u ++ [next u])).
  { intros u H. unfold next, truth_bit; destruct (D (covered (u ++ [false]))); auto. }
  pose (path := fix path n : list bool :=
    match n with 0 => [] | S k => path k ++ [next (path k)] end).
  pose (x := fun n => next (path n)).
  assert (P : forall n, prefix_word n x = path n).
  { induction n; [reflexivity|]. rewrite prefix_snoc, IHn; reflexivity. }
  assert (A : forall n, ~ covered (path n)).
  { induction n; [exact N|]. apply away; exact IHn. }
  destruct (Cover x I) as [u [R C]]. apply cylinder_prefix in C; unfold full in C.
  exfalso. apply (A (length u)). rewrite <- P, C.
  exists [u]; split. { constructor; [exact R|constructor]. } intros y Y; exists u; simpl; auto.
Qed.
(* VII-L02-09 *)
Lemma compact_local_table {W} (a : Obs W) K (p : W -> bool) :
  DecProp -> Compact a K ->
  (forall w, K w -> exists n, forall v, K v -> pref n (a w) (a v) -> p w = p v) ->
  exists h, forall w, K w -> ev h (a w) = p w.
(* Compactness selects finitely many monochromatic cylinders. Maximum length
   gives a table with arbitrary values on absent words, including the empty case. *)
Proof.
intros D C L.
pose (U := fun u : list bool => forall w v, K w -> K v ->
    cylinder u (a w) -> cylinder u (a v) -> p w = p v).
assert (Cov : forall w, K w -> exists u, U u /\ cylinder u (a w)).
{ intros w W'. destruct (L w W') as [n H]. exists (prefix_word n (a w)).
  split; [|apply cylinder_word]. intros y z Y Z E F.
  apply cylinder_prefix in E, F; rewrite prefix_length in E, F.
  rewrite <- (H y Y (proj1 (prefix_eq n _ _) (eq_sym E))).
  apply H; [exact Z|apply prefix_eq; symmetry; exact F]. }
destruct (C U Cov) as [us [H J]].
apply (finite_from_uniform a K p (fold_right Nat.max 0 (map (@length bool) us))); [|exact D].
intros w v W' V E. destruct (J w W') as [u [I' A]].
rewrite Forall_forall in H.
apply (H u I' w v W' V A).
eapply cylinder_transfer; [exact A|].
eapply pref_weaken; [|exact E]. apply (proj2 (max_list_bound _ _)).
now apply in_map.
Qed.
(* VII-L02-10 *)
Theorem t02_compact {W} (a : Obs W) : DecProp -> Compact a whole ->
  forall P, LocalQ a P <-> FiniteQ a P.
Proof.
intros D C P; split; [|apply finite_local].
intro L. destruct (compact_local_table a whole (fun w => truth_bit D (P w)) D C) as [h H].
- intros w _; destruct (L w) as [n N]; exists n; intros v _ E. apply truth_bit_ext; now apply N.
- exists h; intro w; unfold true_on. rewrite H by exact I; apply truth_bit_spec.
Qed.
Lemma closed_fiber {W} (a : Obs W) (D : DecProp) x (P : Prop) :
  ClosedQ a (fun w => eqs x (a w) /\ P).
Proof.
  intros w _ H. unfold negP in H. destruct (D P) as [J|J].
  - assert (N : ~ eqs x (a w)) by tauto.
    destruct (not_all_dec D _ N) as [i E]. exists (S i).
    intros v _ F [G _]. apply E; rewrite (F i) by lia; apply G.
  - exists 0; intros v _ _ [_ K]; contradiction.
Qed.

(* VII-L02-11 *)
Theorem t02_countable {W} (a : Obs W) : DecProp ->
  (exists e : nat -> stream, forall w, exists n, eqs (e n) (a w)) ->
  forall P, StableQ a P <-> DetQ a P.
Proof.
intros D [e E] P; split; [apply stable_det|].
intro H. apply (delta_stable a P D). split.
- exists (fun j w => eqs (e j) (a w) /\ exists v, eqs (e j) (a v) /\ P v).
  split; [intro j; apply closed_fiber, D|].
  intros w _; split.
  + intro P_w; destruct (E w) as [n F]; exists n; split; auto; now exists w.
  + intros [n [F [v [G P_v]]]]; apply (H w v); auto.
    eapply eqs_trans; eauto using eqs_sym.
- exists (fun j w => eqs (e j) (a w) /\ exists v, eqs (e j) (a v) /\ ~P v).
  split; [intro j; apply closed_fiber, D|].
  intros w _; unfold negP; split.
  + intro P_w; destruct (E w) as [n F]; exists n; split; auto; now exists w.
  + intros [n [F [v [G P_v]]]] P_w; apply P_v; apply (H w v); auto.
    eapply eqs_trans; eauto using eqs_sym.
Qed.
Lemma compact_is_closed H : DecProp -> (forall x y, eqs x y -> (H x <-> H y)) -> Compact full H -> ClosedQ full H.
Proof.
  intros D Ext C x _ X.
  pose (U := fun u => ~ cylinder u x).
  assert (Cover : forall y, H y -> exists u, U u /\ cylinder u y).
  { intros y Y. assert (E : ~ eqs y x) by (intro B; apply X, (Ext y x B), Y).
    destruct (not_all_dec D _ E) as [i N]. exists (prefix_word (S i) y).
    split; [|apply cylinder_word]. intro J. apply N; symmetry.
    apply cylinder_prefix in J. rewrite prefix_length in J.
    apply (proj1 (prefix_eq (S i) x y) J); lia. }
  destruct (C U Cover) as [us [A B]].
  exists (fold_right Nat.max 0 (map (@length bool) us)).
  intros y _ E Y. destruct (B y Y) as [u [I' P]].
  rewrite Forall_forall in A. apply (A u I').
  eapply cylinder_transfer; [exact P|]. apply pref_sym.
  eapply pref_weaken; [|exact E]. apply (proj2 (max_list_bound _ _)), in_map, I'.
Qed.

(* VII-L02-12 *)
Theorem t02_finite_image {W} (a : Obs W) : DecProp ->
  (exists xs : list stream, forall w, exists x, In x xs /\ eqs x (a w)) ->
  forall P, DetQ a P -> FiniteQ a P.
Proof.
intros D [xs X] P H.
assert (sep : forall xs ys : list stream, exists n, forall x y, In x xs -> In y ys ->
  pref n x y -> eqs x y).
{ assert (row : forall x ys, exists n, forall y, In y ys -> pref n x y -> eqs x y).
  { intros x ys; induction ys as [|y ys [n N]].
    - exists 0; inversion 1.
    - destruct (D (eqs x y)) as [A|A].
      + exists n; intros z [<-|J]; auto.
      + destruct (not_all_dec D _ A) as [i I']; exists (Nat.max (S i) n).
        intros z [<-|J] E; [exfalso; apply I', E; lia|].
        apply N; auto. eapply pref_weaken; [|exact E]; lia. }
  intros l r; induction l as [|x l [n N]]; [exists 0; inversion 1|].
  destruct (row x r) as [m M]. exists (Nat.max n m).
  intros y z [<-|J] I' E.
  - apply M; auto. eapply pref_weaken; [|exact E]; lia.
  - eapply N; eauto. eapply pref_weaken; [|exact E]; lia. }
destruct (sep xs xs) as [n N]. destruct (finite_from_uniform a whole
  (fun w => truth_bit D (P w)) n) as [h J].
- intros w v _ _ E; apply truth_bit_ext, H.
  destruct (X w) as [x [A F]]; destruct (X v) as [y [B G]].
  assert (C : eqs x y).
  { apply N; auto. intros i L; now rewrite F, G, E. }
  intro i; now rewrite <- F, <- G, C.
- exact D.
- exists h; intro w; unfold true_on; rewrite J by exact I; apply truth_bit_spec.
Qed.
