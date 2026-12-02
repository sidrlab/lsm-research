From SURKVII Require Export JointApprox Extension.
From Stdlib Require Import Logic.ConstructiveEpsilon.
Import ListNotations.
From Stdlib Require Import Lia.
Set Universe Polymorphism.
Definition has_one (x : stream) := exists j, x j = true.
Definition infinitely_one (x : stream) := forall k, exists j, k <= j /\ x j = true.
Definition pointed := {x : stream | has_one x}.
Definition read_point (w : pointed) := proj1_sig w.
Definition first_even (w : pointed) := exists i, Nat.even i = true /\
  read_point w i = true /\ forall j, j < i -> read_point w j = false.
Lemma least_bit x : has_one x -> exists i, x i = true /\ forall j, j < i -> x j = false.
Proof.
  intros [i E]. induction i as [i IH] using (well_founded_induction Nat.lt_wf_0).
  destruct (find x (seq 0 i)) eqn:F.
  - apply find_some in F as [I' B]; apply in_seq in I'; apply (IH n); lia || exact B.
  - exists i; split; auto. intros j J. apply (find_none _ _ F), in_seq; lia.
Qed.
Lemma first_unique x i j : x i = true -> x j = true ->
  (forall k, k < i -> x k = false) -> (forall k, k < j -> x k = false) -> i = j.
Proof.
  intros A B C D. destruct (Nat.lt_trichotomy i j) as [L|[L|L]]; auto.
  - rewrite (D i L) in A; discriminate.
  - rewrite (C j L) in B; discriminate.
Qed.
Definition impulse n : stream := fun i => Nat.eqb i n.
Lemma impulse_hit n : impulse n n = true.
Proof. apply Nat.eqb_refl. Qed.
Lemma impulse_before n i : i < n -> impulse n i = false.
Proof. unfold impulse; rewrite Nat.eqb_neq; lia. Qed.
Definition point_impulse n : pointed := exist _ (impulse n) (ex_intro _ n (impulse_hit n)).
Lemma impulse_pref x n m :
  (forall i, i < m -> x i = false) -> m <= n -> pref m x (impulse n).
Proof. intros X L i I'; rewrite X, impulse_before by lia; reflexivity. Qed.
Lemma first_impulse n : first_even (point_impulse n) <-> Nat.even n = true.
Proof.
  split.
  - intros [i [E [B Z]]]. simpl in *. replace i with n in E; [exact E|].
    symmetry; eapply first_unique; eauto using impulse_hit, impulse_before.
  - intro E; exists n; simpl; auto using impulse_hit, impulse_before.
Qed.

(* VII-M01-01 *)
Theorem c01_first_gap : LocalQ read_point first_even /\ ~ FiniteQ read_point first_even.
(* Find least index, then take the prefix through it. To refute a single
   formula place the first 1 beyond its support at two consecutive positions. *)
Proof.
split.
- intros [x X]. destruct (least_bit x X) as [i [B Z]]. exists (S i).
  intros [y Y] E. change (pref (S i) x y) in E.
  assert (V : y i = true) by (rewrite <- E; [exact B|lia]).
  assert (N : forall j, j < i -> y j = false) by (intros; rewrite <- E; [auto|lia]).
  split; intros [j [A [C D]]]; simpl in *.
  + assert (j = i) by (eapply first_unique; eauto). subst j. exists i; simpl; auto.
  + assert (j = i) by (eapply first_unique; eauto). subst j. exists i; simpl; auto.
- intro F. destruct F as [p P]. pose (n := horizon p).
  assert (H : pref n (impulse n) (impulse (S n))).
  { apply impulse_pref; auto using impulse_before; lia. }
  pose proof (finite_horizon p _ _ H) as E.
  pose proof (P (point_impulse n)) as A. pose proof (P (point_impulse (S n))) as B.
  unfold true_on in A, B. simpl in A, B. rewrite E in A.
  rewrite first_impulse in A, B. rewrite Nat.even_succ, <- Nat.negb_even in B.
  destruct (Nat.even n); simpl in *; intuition discriminate.
Qed.
Fixpoint any_one k n : form :=
  match n with 0 => Lit false | S m => Dis (Var k) (any_one (S k) m) end.
Lemma any_one_spec k n x : ev (any_one k n) x = true <->
  exists j, k <= j /\ j < k+n /\ x j = true.
Proof.
  revert k; induction n as [|n IH]; intro k; simpl.
  - split; [discriminate|intros [j [? [? _]]]; lia].
  - rewrite orb_true_iff, IH. split.
    + intros [E|[j [L [R E]]]]; [exists k|exists j]; repeat split; auto; lia.
    + intros [j [L [R E]]]. destruct (Nat.eq_dec j k) as [->|N]; auto.
      right; exists j; repeat split; auto; lia.
Qed.
Lemma tail_settles (D : DecProp) x k :
  exists N, forall n, N <= n ->
  (ev (any_one k n) x = true <-> exists j, k <= j /\ x j = true).
Proof.
  destruct (D (exists j, k <= j /\ x j = true)) as [[j [L B]]|No].
  - exists (S j); intros n N; rewrite any_one_spec; split; [intros; now exists j|].
    intros _; exists j; repeat split; auto; lia.
  - exists 0; intros n _; rewrite any_one_spec; split.
    + intros [j [L [_ B]]]; exists j; auto.
    + contradiction.
Qed.

Lemma c02_not_local : ~ LocalQ full has_one.
Proof.
  intro H. destruct (H (fun _ => false)) as [n N].
  assert (E : pref n (full (fun _ => false)) (full (impulse n))).
  { apply impulse_pref; auto. }
  assert (O : has_one (impulse n)) by (exists n; apply impulse_hit).
  destruct (proj2 (N (impulse n) E) O) as [j J]; discriminate.
Qed.
Lemma c02_classical (D : DecProp) : StableQ full has_one.
Proof.
  exists (any_one 0). intro x.
  destruct (tail_settles D x 0) as [n N]. exists n; intros m M.
  unfold full. rewrite (N m M). unfold has_one. firstorder lia.
Qed.
Lemma c02_requires_lpo :
  StableQ full has_one -> forall x : stream, has_one x \/ ~ has_one x.
Proof.
  intros [h H] x; destruct (H x) as [n N].
  specialize (N n (Nat.le_refl n)).
  destruct (ev (h n) (full x)); intuition discriminate.
Qed.
(* VII-M01-03 *)
Lemma late_zero_stage h : settles full infinitely_one h ->
  forall u : list bool, forall t, exists n, t <= n /\
    ev (h n) (fun i => nth i u false) = false.
Proof.
intros H u t. destruct (H (padded_word u)) as [N R].
exists (Nat.max t N); split; [lia|].
destruct (ev (h (Nat.max t N)) (full (padded_word u))) eqn:E; auto.
exfalso. apply (R (Nat.max t N) (Nat.le_max_r _ _)) in E. destruct (E (length u)) as [j [J B]].
unfold padded_word in B; rewrite nth_overflow in B by lia; discriminate.
Qed.
Definition choose_nat (D : DecProp) (P : nat -> Prop) (H : exists n, P n) : {n | P n} :=
  constructive_indefinite_description_nat P (fun n => D (P n)) H.
Lemma append_order u v x y : cylinder (u ++ v) x -> cylinder u y ->
  pref (length u) x y.
Proof. intros X Y i I'; rewrite (cylinder_append u v x X i I'), (Y i I'); reflexivity. Qed.
Lemma growing_union (f : nat -> list bool)
  (A : forall n, exists v, f (S n) = f n ++ v /\ 0 < length v) :
  exists x, forall n, cylinder (f n) x.
Proof.
  assert (E : forall n m, n <= m -> exists u, f m = f n ++ u).
  { intros n m L; induction L.
    - exists []; now rewrite app_nil_r.
    - destruct IHL as [u U]; destruct (A m) as [v [V _]].
      exists (u ++ v); now rewrite V, U, app_assoc. }
  assert (L : forall n, n <= length (f n)).
  { induction n; [lia|]. destruct (A n) as [v [V J]]; rewrite V, length_app; lia. }
  exists (fun i => nth i (f (S i)) false).
  intros n i I'. destruct (Nat.le_ge_cases n (S i)).
  - destruct (E n (S i) H) as [u U]; rewrite U, app_nth1 by exact I'; reflexivity.
  - destruct (E (S i) n H) as [u U]; rewrite U, app_nth1; [reflexivity|specialize (L (S i)); lia].
Qed.
Lemma no_infinite_zero_prefix x : infinitely_one x -> ~ (forall i, x i = false).
Proof. intros H E. destruct (H 0) as [j [_ B]]; congruence. Qed.
Lemma inf_saturated : DetQ full infinitely_one.
Proof. intros x y E; unfold infinitely_one, full in *; split; intros H k;
  destruct (H k) as [j [L B]]; exists j; split; auto; congruence. Qed.

(* VII-M01-04 *)
Theorem c03_inf : DecProp -> DetQ full infinitely_one /\ ~ StableQ full infinitely_one.
(* Freeze a late false stage on u followed by zeros up to max(length u,
   horizon(h n)); append 1, grow the stage strictly and take the union. *)
Proof.
intro D; split; [apply inf_saturated|].
intros [h H].
pose (late := fun u s => choose_nat D _ (late_zero_stage h H u s)).
pose (next := fun (p : list bool * nat) =>
  let '(u,s) := p in let n := proj1_sig (late u s) in
  (u ++ repeat false (horizon (h n)) ++ [true], S n)).
pose (path := fix path n := match n with 0 => ([],0) | S k => next (path k) end).
pose (f := fun n => fst (path n)).
assert (step : forall n, exists u, f (S n) = f n ++ u /\ 0 < length u).
{ intro n. unfold f; change (exists u, fst (next (path n)) = fst (path n) ++ u /\ 0 < length u).
  destruct (path n) as [u s]. cbn [next fst]. eexists; split; [reflexivity|].
  rewrite length_app; simpl; lia. }
destruct (growing_union f step) as [x X].
assert (Grow : forall n, n <= length (f n) /\ n <= snd (path n)).
{ induction n as [|n [A B]]; [simpl; lia|].
  change (S n <= length (fst (next (path n))) /\ S n <= snd (next (path n))).
  unfold f in A; destruct (path n) as [u s].
  cbn [next fst snd] in *. destruct (late u s) as [j [J Z]]; simpl.
  rewrite !length_app; simpl; lia. }
assert (Info : forall n, exists j i, n <= j /\ n <= i /\ x i = true /\ ev (h j) x = false).
{ intro n.
  pose proof (X (S n)) as Cyl. pose proof (Grow n) as [G B].
  change (cylinder (fst (next (path n))) x) in Cyl.
  unfold f in G; destruct (path n) as [u s].
  cbn [next fst snd] in *. destruct (late u s) as [j [J Z]]; simpl in Cyl.
  exists j, (length u + horizon (h j)). split; [lia|]. split; [lia|]. split.
  - apply (cylinder_prefix _) in Cyl.
    assert (E : x (length u + horizon (h j)) = nth (length u + horizon (h j))
      (u ++ repeat false (horizon (h j)) ++ [true]) false).
    { rewrite <- Cyl. apply eq_sym, prefix_nth. rewrite !length_app, repeat_length; simpl; lia. }
    rewrite E, app_nth2 by lia. replace (length u + horizon (h j) - length u) with (horizon (h j)) by lia.
    rewrite app_nth2, repeat_length, Nat.sub_diag by (rewrite repeat_length; lia). reflexivity.
  - rewrite <- Z. apply finite_horizon. intros i I'.
    unfold padded_word. rewrite Cyl.
    + destruct (Nat.lt_ge_cases i (length u)) as [L|L]; [apply app_nth1; exact L|].
      rewrite app_nth2, nth_overflow with (l:=u) by lia.
      rewrite app_nth1, nth_repeat; [reflexivity|rewrite repeat_length; lia].
    + rewrite !length_app, repeat_length; simpl; lia. }
assert (Inf : infinitely_one x) by (intro n; destruct (Info n) as [j [i [_ [L [B _]]]]]; exists i; auto).
destruct (H x) as [N M]. destruct (Info N) as [j [i [J [_ [_ Z]]]]].
apply (M j J) in Inf; unfold full in Inf; congruence.
Qed.
Definition tailq (d : DecProp) : Obs stream := fun x k =>
  if d (exists j, k <= j /\ x j = true) then true else false.
(* VII-M01-05 *)
Theorem c05_tails (d : DecProp) : bitcols StableQ full (tailq d) /\
  StableQ (tagged full (tailq d)) infinitely_one /\ ~ StableQ full infinitely_one.
Proof.
split.
- intro k; exists (any_one k). intro x.
  destruct (tail_settles d x k) as [n N]. exists n. intros m M.
  rewrite (N m M). unfold atomP, tailq; destruct (d (exists j, k <= j /\ x j = true)); intuition discriminate.
- split.
  + exists (fun n => Var (newidx n)). intro x.
    destruct (d (infinitely_one x)) as [Inf|Inf].
    * exists 0; intros n _. simpl; rewrite read_new. unfold tailq; destruct (d _); intuition.
    * destruct (not_all_dec d _ Inf) as [k K]. exists k.
      intros n N. simpl; rewrite read_new. unfold tailq; destruct (d _) as [[j [L B]]|M].
      -- exfalso; apply K; exists j; split; auto; lia.
      -- intuition discriminate.
  + exact (proj2 (c03_inf d)).
Qed.
Definition moving : matrix := fun n k => Lit (Nat.eqb n k).
(* VII-M01-06 *)
Theorem c06_moving : (forall k, exists N, forall n, N <= n ->
  ev (moving n k) (fun _ => false) = false) /\
  ~ good (fun _ : unit => fun _ => false) (fun _ : unit => fun _ => false) moving.
Proof.
split.
- intro k; exists (S k); intros n N; simpl; apply Nat.eqb_neq; lia.
- intro G; destruct (G tt) as [n N]. specialize (N n n (Nat.le_refl _) (Nat.le_refl _)).
  simpl in N; rewrite Nat.eqb_refl in N; discriminate.
Qed.
(* A gap is the count of zeros before the next 1. The stream image is INF,
   with no arbitrary enumerable oracle encoding its points. *)
Fixpoint pos (g : nat -> nat) (k : nat) : nat :=
  match k with 0 => g 0 | S j => S (pos g j + g (S j)) end.
Definition gapObs : Obs (nat -> nat) := fun g i =>
  existsb (fun k => Nat.eqb (pos g k) i) (seq 0 (S i)).
Definition parityObs : Obs (nat -> nat) := fun g k => Nat.even (pos g k).
Definition ones (u : list bool) := length (filter (fun b => b) u).
Lemma positions_step g k : pos g k < pos g (S k).
Proof. simpl; lia. Qed.
Lemma positions_mono g i j : i <= j -> pos g i <= pos g j.
Proof. induction 1; [lia|pose proof (positions_step g m); lia]. Qed.
Lemma positions_strict g i j : i < j -> pos g i < pos g j.
Proof. intro L; pose proof (positions_mono g (S i) j L); pose proof (positions_step g i); lia. Qed.
Lemma positions_bound g k : k <= pos g k.
Proof. induction k; [lia|pose proof (positions_step g k); lia]. Qed.
Lemma gap_at g i : gapObs g i = true <-> exists k, pos g k = i.
Proof.
  unfold gapObs. rewrite existsb_exists. split.
  - intros [k [_ E]]. exists k; now apply Nat.eqb_eq.
  - intros [k E]; exists k; split; [apply in_seq; pose proof (positions_bound g k); lia|now apply Nat.eqb_eq].
Qed.
Lemma gap_infinite g : infinitely_one (gapObs g).
Proof. intro k; exists (pos g k); split; [apply positions_bound|apply gap_at; now exists k]. Qed.
Lemma next_hit x (H : infinitely_one x) s :
  { i | s <= i /\ x i = true /\ forall j, s <= j -> j < i -> x j = false }.
Proof.
  assert (D : forall i, {s <= i /\ x i = true} + {~ (s <= i /\ x i = true)}).
  { intro i. destruct (Nat.leb s i) eqn:L, (x i) eqn:B;
    try apply Nat.leb_le in L; try apply Nat.leb_gt in L; intuition discriminate || lia. }
  destruct (epsilon_smallest (fun i => s <= i /\ x i = true) D (H s))
    as [i [[L B] Min]].
  exists i. repeat split; auto. intros j J N. destruct (x j) eqn:E; auto.
  pose proof (Min j (conj J E)); lia.
Defined.
Lemma gap_realization x : infinitely_one x -> Realizes gapObs x.
Proof.
  intro H.
  pose (next s := proj1_sig (next_hit x H s)).
  pose (hit := fix hit k := match k with 0 => next 0 | S j => next (S (hit j)) end).
  pose (g := fun k => match k with 0 => hit 0 | S j => hit (S j) - S (hit j) end).
  assert (good : forall s, s <= next s /\ x (next s) = true /\
      forall j, s <= j -> j < next s -> x j = false).
  { intro s; exact (proj2_sig (next_hit x H s)). }
  assert (P : forall k, pos g k = hit k).
  { induction k; [reflexivity|]. simpl pos. rewrite IHk.
    change (S (hit k + (next (S (hit k)) - S (hit k))) = next (S (hit k))).
    pose proof (proj1 (good (S (hit k)))); lia. }
  exists g; intro i; apply eq_true_iff_eq; rewrite gap_at; split.
  - intro B.
    assert (E : forall k, i <= hit k -> exists j, hit j = i).
    { induction k as [|k IH]; intro L.
      - destruct (good 0) as [_ [_ V]]. exists 0.
        change (next 0 = i). change (i <= next 0) in L.
        destruct (Nat.eq_dec (next 0) i); auto. rewrite V in B by lia; discriminate.
      - destruct (Nat.le_gt_cases i (hit k)) as [L'|L']; auto.
        destruct (good (S (hit k))) as [_ [_ V]]. exists (S k).
        change (next (S (hit k)) = i). change (i <= next (S (hit k))) in L.
        destruct (Nat.eq_dec (next (S (hit k))) i); auto. rewrite V in B by lia; discriminate. }
    destruct (E i ltac:(rewrite <- P; apply positions_bound)) as [j J]; exists j; now rewrite P.
  - intros [k E]. rewrite P in E; rewrite <- E. destruct k; apply (proj1 (proj2 (good _))).
Qed.

(* VII-M01-07 *)
Lemma gap_image : DecProp -> sameP (Realizes gapObs) infinitely_one.
(* Prove pos strictly increasing and >=k, then select the successive least
   indices of 1 for the converse. Construct gaps by differences minus one. *)
Proof.
intros _D x; split.
- intros [g E] k. destruct (gap_infinite g k) as [j [L B]]; exists j; split; auto; congruence.
- apply gap_realization.
Qed.
Lemma prefix_positions g h k n : pos g k < n -> pref n (gapObs g) (gapObs h) ->
  pos g k = pos h k.
Proof.
  revert n; induction k as [|k IH]; intros n L E.
  - assert (hit : gapObs h (pos g 0) = true).
    { rewrite <- E by lia; apply gap_at; now exists 0. }
    apply gap_at in hit as [j J].
    destruct (Nat.eq_dec j 0) as [->|N]; [congruence|].
    pose proof (positions_strict h 0 j ltac:(lia)) as Lt.
    assert (back : gapObs g (pos h 0) = true).
    { rewrite E by lia; apply gap_at; now exists 0. }
    apply gap_at in back as [i I'].
    pose proof (positions_mono g 0 i ltac:(lia)); lia.
  - pose proof (positions_step g k).
    assert (prev : pos g k = pos h k) by (apply (IH n); auto; lia).
    assert (hit : gapObs h (pos g (S k)) = true).
    { rewrite <- E by lia; apply gap_at; now exists (S k). }
    apply gap_at in hit as [j J].
    assert (Lt : k < j).
    { destruct (Nat.le_gt_cases j k) as [M|M]; auto.
      pose proof (positions_mono h j k M); lia. }
    destruct (Nat.eq_dec j (S k)) as [->|N]; [congruence|].
    pose proof (positions_strict h (S k) j ltac:(lia)) as A.
    assert (back : gapObs g (pos h (S k)) = true).
    { rewrite E by lia; apply gap_at; now exists (S k). }
    apply gap_at in back as [i I'].
    assert (B : k < i).
    { destruct (Nat.le_gt_cases i k) as [M|M]; auto.
      pose proof (positions_mono g i k M); pose proof (positions_step h k); lia. }
    pose proof (positions_mono g (S k) i ltac:(lia)); lia.
Qed.

(* VII-M01-08 *)
Lemma gap_local : bitcols LocalQ gapObs parityObs.
(* Prefix through pos g k fixes all first k+1 occurrence positions. *)
Proof.
intros k g. exists (S (pos g k)). intros h E.
unfold atomP, parityObs. rewrite (prefix_positions g h k (S (pos g k))) by (auto; lia); tauto.
Qed.
(* VII-M01-09 *)
Lemma local_family_stable {W} (a q : Obs W) : DecProp -> CountChoice ->
  bitcols LocalQ a q -> agrees_level StableQ a (tagged a q).
(* Inverse images of tagged cylinders are old open, as are arbitrary unions.
   Pull the two closed covers in t01_stable back separately along this
   continuous profile map. The reverse direction embeds old syntax. *)
Proof.
intros D C L. apply (t05_open a q D C).
intros U O. apply open_is_stable; [exact D|].
intros w _ U_w. destruct (O w I U_w) as [n N].
assert (A : forall i, i < n -> exists m, forall t, m <= t -> forall v,
    pref t (a w) (a v) -> tagged a q w i = tagged a q v i).
{ intros i _. unfold tagged. destruct (slot i) as [k|k].
  - exists (S k); intros t T v E; apply E; lia.
  - destruct (L k w) as [m M]. exists m; intros t T v E.
    apply eq_true_iff_eq, M. eapply pref_weaken; eauto. }
destruct (finite_bound _ n A) as [m M]. exists m; intros v _ E.
apply (N v I); intros i I'; eapply M; eauto.
Qed.
Lemma cylinder_last u x : cylinder (u ++ [true]) x -> x (length u) = true.
Proof.
  intro C. specialize (C (length u) ltac:(rewrite length_app; simpl; lia)).
  rewrite app_nth2, Nat.sub_diag in C by lia; exact C.
Qed.
Lemma extending_cylinder u x n : cylinder u x -> length u <= n ->
  exists v, prefix_word n x = u ++ v.
Proof.
  intros U N. apply cylinder_prefix in U.
  exists (map x (seq (length u) (n-length u))).
  unfold prefix_word in *.
  transitivity (map x (seq 0 (length u + (n-length u)))).
  - f_equal; f_equal; lia.
  - rewrite seq_app, map_app; simpl; now rewrite U.
Qed.

(* VII-M01-10 *)
Lemma cylinder_in_closed_cover (H : nat -> Pred (nat -> nat)) :
  DecProp -> CountChoice -> (forall j, ClosedQ gapObs (H j)) ->
  (forall g, exists j, H j g) -> exists j u,
    (exists g, cylinder u (gapObs g)) /\
    forall g, cylinder u (gapObs g) -> H j g.
(* If each closed piece has empty interior, recursively choose an avoiding
   extension and append 1. The union lies in INF and avoids every H_j.
   Enumerate candidate words by naturals to choose extensions. *)
Proof.
intros D C Closed Cover.
destruct (D (exists j u, (exists g, cylinder u (gapObs g)) /\
  forall g, cylinder u (gapObs g) -> H j g)) as [E|No]; auto.
exfalso.
assert (next_exists : forall j u, (exists g, cylinder u (gapObs g)) ->
  exists v, (exists g, cylinder (u ++ v ++ [true]) (gapObs g)) /\
    forall g, cylinder (u ++ v ++ [true]) (gapObs g) -> ~ H j g).
{ intros j u R.
  assert (E : exists g, cylinder u (gapObs g) /\ ~H j g).
  { destruct (D (exists g, cylinder u (gapObs g) /\ ~H j g)) as [W|W]; [exact W|].
    exfalso; apply No. exists j,u; split; auto.
    intros g G; destruct (D (H j g)); [auto|exfalso; apply W; now exists g]. }
  destruct E as [g [G B]]. destruct (Closed j g I B) as [n N].
  destruct (gap_infinite g (Nat.max n (length u))) as [i [L I']].
  destruct (extending_cylinder u (gapObs g) i G ltac:(lia)) as [v V].
  exists v. assert (P : prefix_word (S i) (gapObs g) = u ++ v ++ [true]).
  { now rewrite prefix_snoc, V, I', app_assoc. }
  split.
  - exists g. rewrite <- P; apply cylinder_word.
  - intros h J. apply (N h I). rewrite <- P in J. apply cylinder_prefix in J.
    rewrite prefix_length in J. eapply pref_weaken; [|apply prefix_eq; symmetry; exact J]; lia. }
assert (choose : forall j u, exists v : list bool,
  (exists g, cylinder u (gapObs g)) ->
  (exists g, cylinder (u ++ v ++ [true]) (gapObs g)) /\
    forall g, cylinder (u ++ v ++ [true]) (gapObs g) -> ~ H j g).
{ intros j u. destruct (D (exists g, cylinder u (gapObs g))) as [E|E].
  - destruct (next_exists j u E) as [v V]; now exists v.
  - exists []; contradiction. }
(* Countable choice is only needed to select extensions for all finite words. *)
assert (select : forall j, exists F : list bool -> list bool, forall u,
  (exists g, cylinder u (gapObs g)) ->
  (exists g, cylinder (u ++ F u ++ [true]) (gapObs g)) /\
    forall g, cylinder (u ++ F u ++ [true]) (gapObs g) -> ~ H j g).
{ intro j.
  destruct (C (list bool) (fun n v =>
    let u := word_decode n in (exists g, cylinder u (gapObs g)) ->
    (exists g, cylinder (u ++ v ++ [true]) (gapObs g)) /\
      forall g, cylinder (u ++ v ++ [true]) (gapObs g) -> ~ H j g)
    (fun n => choose j (word_decode n))) as [sel Sel].
  exists (fun u => sel (word_code u)); intro u; specialize (Sel (word_code u)); simpl in Sel.
  change (let w := word_decode (word_code u) in (exists g, cylinder w (gapObs g)) ->
    (exists g, cylinder (w ++ sel (word_code u) ++ [true]) (gapObs g)) /\
    forall g, cylinder (w ++ sel (word_code u) ++ [true]) (gapObs g) -> ~ H j g) in Sel.
  now rewrite (word_codec u) in Sel. }
destruct (C (list bool -> list bool) _ select) as [F Step].
pose (path := fix path n := match n with 0 => [] | S k => path k ++ F k (path k) ++ [true] end).
assert (G : forall n, exists g, cylinder (path n) (gapObs g)).
{ induction n; [exists (fun _ => 0); intros i L; simpl in L; lia|].
  apply (proj1 (Step n _ IHn)). }
assert (P : forall n, exists v, path (S n) = path n ++ v /\ 0 < length v).
{ intro n; exists (F n (path n) ++ [true]); split; [reflexivity|rewrite length_app; simpl; lia]. }
destruct (growing_union path P) as [x X].
assert (L : forall n, n <= length (path n)).
{ induction n; [lia|]. destruct (P n) as [v [E B]]. rewrite E, length_app; lia. }
assert (Inf : infinitely_one x).
{ intro n; exists (length (path n ++ F n (path n))); split.
  - rewrite length_app; specialize (L n); lia.
  - apply cylinder_last. rewrite <- app_assoc. exact (X (S n)). }
destruct (gap_realization x Inf) as [g E].
destruct (Cover g) as [j J]. apply (proj2 (Step j _ (G j)) g); [|exact J].
intros i I'; rewrite <- E; exact (X (S j) i I').
Qed.
Lemma ones_append u v : ones (u ++ v) = ones u + ones v.
Proof. unfold ones; now rewrite filter_app, length_app. Qed.
Lemma ones_next x n :
  ones (prefix_word (S n) x) = ones (prefix_word n x) + (if x n then 1 else 0).
Proof. rewrite prefix_snoc, ones_append; destruct (x n); reflexivity. Qed.
Lemma count_mono x i j : i <= j -> ones (prefix_word i x) <= ones (prefix_word j x).
Proof. induction 1; [lia|rewrite ones_next; lia]. Qed.
Lemma count_zeros x i j : i <= j -> (forall k, i <= k -> k < j -> x k = false) ->
  ones (prefix_word j x) = ones (prefix_word i x).
Proof.
  intro L; induction L; intro E; [reflexivity|].
  rewrite ones_next, E by lia. rewrite IHL; [lia|intros; apply E; lia].
Qed.
Lemma count_at_position g k : ones (prefix_word (pos g k) (gapObs g)) = k.
Proof.
  induction k as [|k IH].
  - transitivity (ones (prefix_word 0 (gapObs g))); [|reflexivity].
    apply count_zeros; [lia|]. intros j _ L. destruct (gapObs g j) eqn:E; auto.
    apply gap_at in E as [i E]. pose proof (positions_mono g 0 i ltac:(lia)); lia.
  - pose proof (positions_step g k) as B.
    assert (Hit : gapObs g (pos g k) = true) by (apply gap_at; now exists k).
    assert (Z : forall i, S (pos g k) <= i -> i < pos g (S k) -> gapObs g i = false).
    { intros i L R. destruct (gapObs g i) eqn:E; auto. apply gap_at in E as [j J].
      destruct (Nat.le_gt_cases j k).
      - pose proof (positions_mono g j k H); lia.
      - assert (Kj : S k <= j) by lia.
        pose proof (positions_mono g (S k) j Kj); lia. }
    rewrite (count_zeros _ _ _ B Z), ones_next, Hit, IH; lia.
Qed.
Lemma position_from_count g n k :
  gapObs g n = true -> ones (prefix_word n (gapObs g)) = k -> pos g k = n.
Proof.
  intros E K. apply gap_at in E as [i <-]. rewrite count_at_position in K; now subst.
Qed.
Definition extend_at u n : stream :=
  fun i => if Nat.ltb i (length u) then nth i u false else Nat.leb n i.
Lemma extend_at_spec u n : length u <= n ->
  infinitely_one (extend_at u n) /\ cylinder u (extend_at u n) /\
  extend_at u n n = true /\ ones (prefix_word n (extend_at u n)) = ones u.
Proof.
  intro L.
  assert (Tail : forall i, n <= i -> extend_at u n i = true).
  { intros i I'; unfold extend_at.
    rewrite (proj2 (Nat.ltb_ge i (length u)) ltac:(lia)), (proj2 (Nat.leb_le _ _) I'); reflexivity. }
  assert (C : cylinder u (extend_at u n)).
  { intros i I'; unfold extend_at; rewrite (proj2 (Nat.ltb_lt _ _) I'); reflexivity. }
  split.
  - intro k; exists (Nat.max n k); split; [lia|apply Tail; lia].
  - split; [exact C|]. split; [apply Tail; lia|].
    rewrite (count_zeros _ _ _ L).
    + apply cylinder_prefix in C; now rewrite C.
    + intros i I' J; unfold extend_at.
      rewrite (proj2 (Nat.ltb_ge _ _) I'), (proj2 (Nat.leb_gt _ _) J); reflexivity.
Qed.

(* VII-M01-11 *)
Lemma next_parity_escape (u : list bool) (p : form) : exists g h,
  cylinder u (gapObs g) /\ cylinder u (gapObs h) /\
  ev p (gapObs g) = ev p (gapObs h) /\
  parityObs g (ones u) <> parityObs h (ones u).
(* After u, pad with zeros past horizon p. Insert the next 1 at opposite
   parities, then infinitely many 1s. ones u is the zero-based next index. *)
Proof.
pose (n := Nat.max (length u) (horizon p)).
destruct (extend_at_spec u n ltac:(unfold n; lia)) as [I1 [C1 [B1 O1]]].
destruct (extend_at_spec u (S n) ltac:(unfold n; lia)) as [I2 [C2 [B2 O2]]].
destruct (gap_realization _ I1) as [g E]; destruct (gap_realization _ I2) as [h F].
assert (X : pos g (ones u) = n).
{ apply position_from_count; [now rewrite <- E|].
  rewrite <- O1. f_equal. apply prefix_eq; intros i _; symmetry; apply E. }
assert (Y : pos h (ones u) = S n).
{ apply position_from_count; [now rewrite <- F|].
  rewrite <- O2. f_equal. apply prefix_eq; intros i _; symmetry; apply F. }
exists g,h; split; [intros i I'; rewrite <- E; auto|].
split; [intros i I'; rewrite <- F; auto|].
split.
- apply finite_horizon; intros i L. rewrite <- E, <- F. unfold extend_at.
  destruct (Nat.ltb i (length u)); auto.
  rewrite (proj2 (Nat.leb_gt n i)), (proj2 (Nat.leb_gt (S n) i)); unfold n; lia || reflexivity.
- unfold parityObs. rewrite X, Y, Nat.even_succ, <- Nat.negb_even. destruct (Nat.even n); discriminate.
Qed.
(* VII-M01-12 *)
Theorem c07_preserves_no_joint : DecProp -> CountChoice ->
  agrees_level StableQ gapObs (tagged gapObs parityObs) /\ ~ joint gapObs parityObs.
(* Positive half: gap_local + local_family_stable. Negative: joint_cover,
   cylinder_in_closed_cover, instantiate finite formula at k=ones u and use
   next_parity_escape. No JR, no appeal to T09 in this counterexample. *)
Proof.
intros D C. split; [apply local_family_stable; auto using gap_local|].
intro J. destruct (joint_cover _ _ D J) as [K [Cl [_ [Cov A]]]].
destruct (cylinder_in_closed_cover K D C Cl Cov) as [m [u [_ H]]].
destruct (A m (ones u)) as [p P].
destruct (next_parity_escape u p) as [g [h [G [I' [E N]]]]].
apply N. rewrite <- (P g (H g G)), <- (P h (H h I')); exact E.
Qed.
(* VII-M01-13 *)
Theorem c07_not_sigma_compact : DecProp -> CountChoice -> ~ SigmaCompact gapObs.
(* Compact pieces are closed on the realized subspace; on each, gap_local
   yields compact_local_table for every k. A cylinder contradicts escape. *)
Proof.
intros D C [L [A B]].
pose (K := fun j g => L j (gapObs g)).
assert (Cl : forall j, ClosedQ gapObs (K j)).
{ intro j. destruct (A j) as [Com Ext].
  intros g _ No. destruct (compact_is_closed (L j) D Ext Com (gapObs g) I No) as [n N].
  exists n; intros h _; apply N, I. }
assert (Cov : forall g, exists j, K j g).
{ intro g; apply B. exists g; intro i; reflexivity. }
destruct (cylinder_in_closed_cover K D C Cl Cov) as [j [u [_ H]]].
assert (Inside : forall x, L j x -> Realizes gapObs x).
{ intros x X; apply B; now exists j. }
destruct (A j) as [Com Ext].
destruct (compact_local_table full (L j) (fun x =>
  truth_bit D (exists g, eqs x (gapObs g) /\ parityObs g (ones u) = true)) D Com) as [p P].
{ intros x X. destruct (Inside x X) as [g E].
  exists (S (pos g (ones u))). intros y Y F. apply truth_bit_ext.
  assert (C' : forall h v, eqs x (gapObs h) -> eqs y (gapObs v) ->
    parityObs h (ones u) = parityObs v (ones u)).
  { intros h v Eh Ev. unfold parityObs.
    assert (G : pos g (ones u) = pos h (ones u)).
    { eapply (prefix_positions g h _ (S (pos g (ones u)))); [lia|].
      intros i _; now rewrite <- E, <- Eh. }
    rewrite <- G. f_equal.
    eapply (prefix_positions g v _ (S (pos g (ones u)))); [lia|].
    intros i I'; now rewrite <- E, <- Ev, F. }
  destruct (Inside y Y) as [v V].
  split.
  - intros [h [Eh B']]. exists v; split; auto. now rewrite <- (C' h v Eh V).
  - intros [h [Eh B']]. exists g; split; auto. now rewrite (C' g h E Eh). }
assert (P' : forall g, K j g -> ev p (gapObs g) = parityObs g (ones u)).
{ intros g G. change (ev p (full (gapObs g)) = parityObs g (ones u)).
  rewrite (P _ G). apply eq_true_iff_eq; rewrite truth_bit_spec; split.
  - intros [h [E T]]. pose proof (prefix_positions g h (ones u) (S (pos g (ones u)))
      ltac:(lia) ltac:(intros i _; apply E)) as Eq.
    unfold parityObs in *; congruence.
  - intro T; exists g; split; auto; intro i; reflexivity. }
destruct (next_parity_escape u p) as [g [h [G [I' [E N]]]]].
apply N; now rewrite <- (P' g (H g G)), <- (P' h (H h I')).
Qed.

Definition empty_tail {W} (q : Obs W) : Pred W := fun w => exists k, q w k = false.
(* VII-M01-14 *)
Theorem c05_open_witness (d : DecProp) :
  OpenQ (tagged full (tailq d)) (empty_tail (tailq d)) /\
  ~ StableQ full (empty_tail (tailq d)) /\ ~ joint full (tailq d).
(* Empty tail is FIN, the complement of C03; StableQ is closed under Neg.
   T07 would preserve INF, contradicting the two halves of c05_tails. *)
Proof.
assert (E : sameP (empty_tail (tailq d)) (negP infinitely_one)).
{ intro x; split.
  - intros [k Z] Inf. unfold tailq in Z; destruct (d _); [discriminate|firstorder].
  - intros N. destruct (not_all_dec d _ N) as [k K]. exists k.
    unfold tailq; destruct (d _); [contradiction|reflexivity]. }
split.
- intros x _ [k K]. exists (S (newidx k)); intros y _ P. exists k.
  rewrite <- (read_new full (tailq d) y k), <- (P (newidx k)) by lia.
  now rewrite read_new.
- split.
  + intro S'. apply (proj2 (c03_inf d)).
    destruct (stable_equiv _ _ _ E S') as [h H]. exists (fun n => Neg (h n)).
    intro x; destruct (H x) as [n N]; exists n. intros m L.
    simpl. specialize (N m L). unfold negP in N.
    destruct (d (infinitely_one x)), (ev (h m) (full x)); simpl in *; intuition discriminate.
  + intro J. apply (proj2 (c03_inf d)).
    apply (t07_joint_preserves _ _ J). exact (proj1 (proj2 (c05_tails d))).
Qed.
