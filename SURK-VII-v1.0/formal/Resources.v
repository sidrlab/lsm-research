From SURKVII Require Export Substitution.
From SURKVII Require Import Streams.
Import ListNotations.
From Stdlib Require Import Lia.
Set Universe Polymorphism.
Inductive tree := Leaf (b : bool) | Query (i : nat) (zero one : tree).
Fixpoint answer (t : tree) (x : stream) : bool :=
  match t with Leaf b => b | Query i z o => if x i then answer o x else answer z x end.
Fixpoint trace (t : tree) (x : stream) : list nat :=
  match t with Leaf _ => [] | Query i z o => i :: (if x i then trace o x else trace z x) end.
Definition parity d (x : stream) := fold_right xorb false (prefix_word d x).
Definition parity_test d : Obs stream := fun x _ => parity d x.
(* VII-R01-01 *)
Lemma tree_trace_local t x y :
  (forall i, In i (trace t x) -> x i = y i) -> answer t x = answer t y.
Proof.
induction t as [b|i z IH_z o IH_o]; intro H; simpl; auto.
assert (E : x i = y i) by (apply H; simpl; auto).
rewrite <- E. destruct (x i) eqn:B; [apply IH_o|apply IH_z]; intros j J; apply H;
  simpl; right; now rewrite B.
Qed.
Definition flip_at (x : stream) i : stream :=
  fun j => if Nat.eqb j i then negb (x j) else x j.
Lemma flip_else x i j : j <> i -> flip_at x i j = x j.
Proof. intro E; unfold flip_at; now rewrite (proj2 (Nat.eqb_neq _ _) E). Qed.
Lemma parity_range_flip x i n k :
  k <= i -> i < k+n ->
  fold_right xorb false (map (flip_at x i) (seq k n)) =
    negb (fold_right xorb false (map x (seq k n))).
Proof.
  revert k; induction n as [|n IH]; intros k L R; [lia|]. simpl.
  destruct (Nat.eq_dec k i) as [->|E].
  - unfold flip_at at 1. rewrite Nat.eqb_refl.
    assert (F : map (flip_at x i) (seq (S i) n) = map x (seq (S i) n)).
    { apply map_ext_in; intros j J; apply flip_else; apply in_seq in J; lia. }
    rewrite F. destruct (x i), (fold_right xorb false (map x (seq (S i) n))); reflexivity.
  - rewrite flip_else by exact E. rewrite IH by lia.
    destruct (x k), (fold_right xorb false (map x (seq (S k) n))); reflexivity.
Qed.
Lemma parity_flip d x i : i < d -> parity d (flip_at x i) = negb (parity d x).
Proof. unfold parity, prefix_word; intro; apply parity_range_flip; lia. Qed.
Fixpoint parity_tree n k (b : bool) : tree :=
  match n with
  | 0 => Leaf b
  | S m => Query k (parity_tree m (S k) b) (parity_tree m (S k) (negb b))
  end.
Lemma parity_tree_spec n k b x :
  answer (parity_tree n k b) x = xorb b (fold_right xorb false (map x (seq k n))) /\
  length (trace (parity_tree n k b) x) = n.
Proof.
  revert k b; induction n as [|n IH]; intros k b; simpl.
  - destruct b; auto.
  - destruct (x k);
    [destruct (IH (S k) (negb b)) as [A B]|destruct (IH (S k) b) as [A B]];
    rewrite A, B; destruct b, (fold_right xorb false (map x (seq (S k) n))); auto.
Qed.
Lemma parity_lower {W} d (a : Obs W) (H : forall w i, i < d ->
    exists v, eqs (a v) (flip_at (a w) i)) t :
  (forall w, answer t (a w) = parity d (a w)) ->
  forall w, d <= length (trace t (a w)).
Proof.
  intros A w.
  assert (InTrace : incl (seq 0 d) (trace t (a w))).
  { intros i I'; apply in_seq in I' as [_ J].
    destruct (in_dec Nat.eq_dec i (trace t (a w))) as [In'|Not]; auto.
    destruct (H w i J) as [v V].
    assert (E : answer t (a w) = answer t (a v)).
    { apply tree_trace_local. intros k K; rewrite V, flip_else; auto. congruence. }
    assert (P : parity d (a v) = parity d (flip_at (a w) i)).
    { unfold parity. f_equal. apply prefix_eq; intros k _; apply V. }
    rewrite !A, P, parity_flip in E by exact J.
    destruct (parity d (a w)); discriminate. }
  pose proof (NoDup_incl_length (seq_NoDup d 0) InTrace) as L.
  now rewrite length_seq in L.
Qed.
Lemma parity_single_query {W} (a q : Obs W) w :
  answer (Query (newidx 0) (Leaf false) (Leaf true)) (tagged a q w) = q w 0 /\
  length (trace (Query (newidx 0) (Leaf false) (Leaf true)) (tagged a q w)) = 1.
Proof. simpl [answer trace]; rewrite read_new; destruct (q w 0); reflexivity || auto. Qed.
Lemma parity_finite_preserved {W} (a : Obs W) d :
  agrees_level FiniteQ a (tagged a (fun w _ => parity d (a w))).
Proof.
  apply t04_finite; intro k. exists (formula_table d (fold_right xorb false)).
  intro w; unfold true_on, atomP, parity; now rewrite formula_table_correct.
Qed.
Lemma nonconstant_read {W} (a : Obs W) (p : W -> bool) t x y :
  p x <> p y -> (forall w, answer t (a w) = p w) ->
  forall w, 1 <= length (trace t (a w)).
Proof.
  intros E A w. destruct t as [b|i z o]; simpl in *; [congruence|lia].
Qed.

(* VII-R01-02 *)
Theorem c08_parity_queries d : 0 < d ->
  (forall t, (forall x, answer t x = parity d x) ->
     forall x, d <= length (trace t x)) /\
  (exists t, forall x, answer t x = parity d x /\ length (trace t x) = d) /\
  (exists t, forall x, answer t (tagged full (parity_test d) x) = parity d x /\
                      length (trace t (tagged full (parity_test d) x)) = 1) /\
  (forall t, (forall x, answer t (tagged full (parity_test d) x) = parity d x) ->
     forall x, 1 <= length (trace t (tagged full (parity_test d) x))) /\
  agrees_level FiniteQ full (tagged full (parity_test d)).
(* Flip one unread bit among 0..d-1; adaptive traces agree. Querying each bit
   once attains the bound. On extended input the new atom is read at newidx 0.
   The all-zero world and its single-bit flip at 0 rule out zero reads. *)
Proof.
intro D. split.
- intros t; apply (parity_lower d full). intros w i _; exists (flip_at w i); intro j; reflexivity.
- split.
  + exists (parity_tree d 0 false). intro x; apply parity_tree_spec.
  + split.
    * exists (Query (newidx 0) (Leaf false) (Leaf true)); apply parity_single_query.
    * split; [|apply parity_finite_preserved].
      intros t. eapply (nonconstant_read (tagged full (parity_test d)) (parity d) t
        (fun _ => false) (flip_at (fun _ => false) 0)).
      rewrite parity_flip by lia. destruct (parity d (fun _ => false)); discriminate.
Qed.
Definition oldvars p := flat_map
  (fun i => match slot i with inl j => [j] | inr _ => [] end) (vars p).
Definition distinct (xs : list nat) := nodup Nat.eq_dec xs.
Lemma subst_support s p i : In i (vars (subst s p)) ->
  exists j, In j (vars p) /\ In i (vars (s j)).
Proof.
  induction p; simpl; intro H; auto.
  - contradiction.
  - exists i0; auto.
  - apply in_app_iff in H as [H|H]; [apply IHp1 in H|apply IHp2 in H];
    destruct H as [j [A B]]; exists j; auto using in_or_app.
  - apply in_app_iff in H as [H|H]; [apply IHp1 in H|apply IHp2 in H];
    destruct H as [j [A B]]; exists j; auto using in_or_app.
Qed.

(* VII-R01-03 *)
Lemma support_covers (f : matrix) (h : nat -> form) m i :
  In i (vars (simulate f h m)) -> In i (oldvars (h m)) \/
  exists k, In k (newvars (h m)) /\ In i (vars (f (schedule m (h m)) k)).
Proof.
unfold simulate, replace_new. intro H. apply subst_support in H as [j [J B]].
destruct (slot j) as [k|k] eqn:E.
- left. simpl in B. destruct B as [<-|[]]. unfold oldvars.
  apply in_flat_map. exists j; rewrite E; simpl; auto.
- right. exists k; split; auto. unfold newvars.
  apply in_flat_map. exists j; rewrite E; simpl; auto.
Qed.
(* VII-R01-04 *)
Theorem t10_query_budget (f : matrix) (h : nat -> form) m :
  length (distinct (vars (simulate f h m))) <=
  length (distinct (oldvars (h m))) +
  fold_right Nat.add 0 (map (fun k =>
    length (distinct (vars (f (schedule m (h m)) k))))
    (distinct (newvars (h m)))).
Proof.
pose (sizes := fun k => distinct (vars (f (schedule m (h m)) k))).
assert (A : incl (distinct (vars (simulate f h m)))
  (distinct (oldvars (h m)) ++ flat_map sizes (distinct (newvars (h m))))).
{ intros i I'. unfold distinct in I'; apply nodup_In in I'.
  apply support_covers in I' as [I'|[k [K B]]]; apply in_or_app.
  - left; apply nodup_In; exact I'.
  - right; apply in_flat_map; exists k; unfold sizes, distinct; now rewrite !nodup_In. }
pose proof (NoDup_incl_length (NoDup_nodup Nat.eq_dec _) A) as L.
rewrite length_app in L. unfold sizes in L.
assert (E : forall xs : list nat, length (flat_map sizes xs) =
    fold_right Nat.add 0 (map (fun k => length (sizes k)) xs)).
{ induction xs as [|k xs IH]; simpl; [reflexivity|now rewrite length_app, IH]. }
fold sizes in L. now rewrite E in L.
Qed.
Definition far : Obs stream := fun x k => x (2*k+1).
Definition input_bound (f : matrix) := forall n k, k <= n ->
  forall i, In i (vars (f n k)) -> i < n.
(* VII-R01-05 *)
Theorem c09_budget : joint full far /\
  ~ (exists f, good full far f /\ input_bound f).
(* Positive f_{n,k}=Var (2*k+1). Negative: choose n beyond previous prefix,
   complete n bits, evaluate the diagonal cell, and force its opposite at
   2*n+1. The extending words form an infinite stream. *)
Proof.
split.
- exists (fun _ k => Var (2*k+1)); intro x; exists 0; intros; reflexivity.
- intros [f [Good Lim]].
  pose (row := fun u : list bool => length u).
  pose (next := fun u : list bool =>
    u ++ repeat false (S (length u)) ++ [negb (ev (f (row u) (row u)) (padded_word u))]).
  pose (path := fix path n := match n with 0 => [] | S k => next (path k) end).
  assert (Step : forall n, exists u, path (S n) = path n ++ u /\ 0 < length u).
  { intro n; unfold next; eexists; split; [reflexivity|rewrite length_app; simpl; lia]. }
  destruct (growing_union path Step) as [x X].
  assert (L : forall n, n <= length (path n)).
  { induction n; [lia|]. destruct (Step n) as [u [A B]]; rewrite A, length_app; lia. }
  destruct (Good x) as [N M].
  pose (u := path N). pose (n := length u).
  assert (M' : ev (f n n) x = x (2*n+1)).
  { apply M; [apply L|lia]. }
  assert (E : ev (f n n) x = ev (f n n) (padded_word u)).
  { apply ev_local. intros i I'. apply X, (Lim n n (Nat.le_refl _) i I'). }
  pose proof (X (S N)) as C.
  change (cylinder (next u) x) in C. unfold next in C; fold n in C.
  assert (Bad : x (2*n+1) = negb (ev (f n n) (padded_word u))).
  { assert (H : forall a b, cylinder ((a : list bool) ++ [b]) x -> x (length a) = b).
    { intros a b A. specialize (A (length a) ltac:(rewrite length_app; simpl; lia)).
      rewrite app_nth2, Nat.sub_diag in A by lia; exact A. }
    replace (2*n+1) with (length (u ++ repeat false (S n))) by
      (rewrite length_app, repeat_length; unfold n; lia).
    apply H. rewrite <- app_assoc. exact C. }
  rewrite E, Bad in M'. destruct (ev (f n n) (padded_word u)); discriminate.
Qed.

Definition wordWorld (d : nat) := { u : list bool | length u = d }.
Definition wordObs d : Obs (wordWorld d) := fun w i => nth i (proj1_sig w) false.
Definition wordParity d : Obs (wordWorld d) := fun w _ => parity d (wordObs d w).
(* VII-R01-06 *)
Theorem c08_finite_queries d : 0 < d ->
  (forall t, (forall w, answer t (wordObs d w) = wordParity d w 0) ->
       forall w, d <= length (trace t (wordObs d w))) /\
  (exists t, forall w, answer t (wordObs d w) = wordParity d w 0 /\
       length (trace t (wordObs d w)) = d) /\
  (exists t, forall w, answer t (tagged (wordObs d) (wordParity d) w) = wordParity d w 0 /\
       length (trace t (tagged (wordObs d) (wordParity d) w)) = 1) /\
  (forall t, (forall w, answer t (tagged (wordObs d) (wordParity d) w) = wordParity d w 0) ->
       forall w, 1 <= length (trace t (tagged (wordObs d) (wordParity d) w))) /\
  agrees_level FiniteQ (wordObs d) (tagged (wordObs d) (wordParity d)).
(* For the finite-model lower bound flip an unread bit in a length-d word,
   retaining its length proof; the two padded tails stay false. *)
Proof.
intro D.
assert (F : forall w i, i < d -> exists v, eqs (wordObs d v) (flip_at (wordObs d w) i)).
{ intros w i L. exists (exist _ (prefix_word d (flip_at (wordObs d w) i)) (prefix_length _ _)).
  intro j; unfold wordObs; simpl. destruct (Nat.lt_ge_cases j d) as [A|A].
  - apply prefix_nth, A.
  - rewrite nth_overflow by (rewrite prefix_length; exact A).
    rewrite flip_else by lia. unfold wordObs. rewrite nth_overflow; [reflexivity|now rewrite (proj2_sig w)]. }
split.
- intros t; apply (parity_lower d (wordObs d)), F.
- split.
  + exists (parity_tree d 0 false). intro x; apply parity_tree_spec.
  + split.
    * exists (Query (newidx 0) (Leaf false) (Leaf true)); apply parity_single_query.
    * split; [|apply parity_finite_preserved].
      intros t.
      assert (X : wordWorld d) by (exists (repeat false d); apply repeat_length).
      destruct (F X 0 D) as [Y E].
      eapply (nonconstant_read (tagged (wordObs d) (wordParity d)) (fun w => wordParity d w 0) t X Y).
      unfold wordParity. assert (P : parity d (wordObs d Y) = parity d (flip_at (wordObs d X) 0)).
      { unfold parity; f_equal; apply prefix_eq; intros j _; apply E. }
      rewrite P, parity_flip by lia; destruct (parity d (wordObs d X)); discriminate.
Qed.
