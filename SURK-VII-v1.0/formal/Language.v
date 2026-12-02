From Stdlib Require Export Lists.List Bool.Bool Arith.PeanoNat.
Import ListNotations.
From Stdlib Require Import Lia.
Set Universe Polymorphism.

Definition stream := nat -> bool.
Definition Obs (W : Type) := W -> stream.
Definition Pred (W : Type) := W -> Prop.
Definition full : Obs stream := fun x => x.
Definition eqs (x y : stream) := forall i, x i = y i.
Definition pref (m : nat) (x y : stream) := forall i, i < m -> x i = y i.
Definition inclP {W} (U V : Pred W) := forall w, U w -> V w.
Definition sameP {W} (U V : Pred W) := forall w, U w <-> V w.
Definition whole {W : Type} : Pred W := fun _ => True.
Definition negP {W} (P : Pred W) : Pred W := fun w => ~ P w.
Definition atomP {W} (a : Obs W) k : Pred W := fun w => a w k = true.
Definition cylinder (u : list bool) (x : stream) :=
  forall i, i < length u -> x i = nth i u false.
Definition prefix_word (m : nat) (x : stream) := map x (seq 0 m).
Definition DecProp := forall P : Prop, {P} + {~ P}.
Definition CountChoice := forall (T : Type) (R : nat -> T -> Prop),
  (forall i, exists t, R i t) -> exists f : nat -> T, forall i, R i (f i).

Inductive form : Type :=
| Lit (b : bool) | Var (i : nat) | Neg (p : form)
| Con (p q : form) | Dis (p q : form).
Definition matrix := nat -> nat -> form.
Fixpoint ev (p : form) (x : stream) : bool :=
  match p with
  | Lit b => b | Var i => x i | Neg h => negb (ev h x)
  | Con h j => andb (ev h x) (ev j x)
  | Dis h j => orb (ev h x) (ev j x) end.
Fixpoint vars (p : form) : list nat :=
  match p with Lit _ => [] | Var i => [i] | Neg h => vars h
  | Con h j | Dis h j => vars h ++ vars j end.
Fixpoint subst (s : nat -> form) (p : form) : form :=
  match p with Lit b => Lit b | Var i => s i | Neg h => Neg (subst s h)
  | Con h j => Con (subst s h) (subst s j)
  | Dis h j => Dis (subst s h) (subst s j) end.
Definition oldidx (k : nat) := 2*k.
Definition newidx (k : nat) := S (oldidx k).
Fixpoint slot (i : nat) : (nat + nat)%type :=
  match i with 0 => inl 0 | S j =>
    match slot j with inl k => inr k | inr k => inl (S k) end end.
Definition tagged {W} (a q : Obs W) : Obs W := fun w i =>
  match slot i with inl j => a w j | inr k => q w k end.
Definition newvars (p : form) : list nat := flat_map
  (fun i => match slot i with inl _ => [] | inr k => [k] end) (vars p).
Definition horizon (p : form) := fold_right Nat.max 0 (map S (vars p)).
Definition schedule m p := fold_right Nat.max m (newvars p).
Definition replace_new (row : nat -> form) (p : form) :=
  subst (fun i => match slot i with inl j => Var j | inr k => row k end) p.

(* VII-L01-01 *)
Lemma slots k : slot (oldidx k) = inl k /\ slot (newidx k) = inr k.
(* Induct on k, unfold the two successive slots. *)
Proof.
induction k as [|k [H J]]; [split; reflexivity|].
assert (E : oldidx (S k) = S (newidx k)) by (unfold newidx, oldidx; lia).
assert (B : slot (oldidx (S k)) = inl (S k)).
{ rewrite E. change (match slot (newidx k) with inl j => inr j | inr j => inl (S j) end = inl (S k)). now rewrite J. }
split; [exact B|].
change (match slot (oldidx (S k)) with inl j => inr j | inr j => inl (S j) end = inr (S k)).
now rewrite B.
Qed.
(* VII-L01-02 *)
Lemma ev_local p x y : (forall i, In i (vars p) -> x i = y i) -> ev p x = ev p y.
(* Structural induction; use in_or_app at binary nodes. *)
Proof.
induction p; simpl; intro H; try reflexivity.
- apply H; auto.
- rewrite IHp; auto.
- rewrite IHp1, IHp2; auto using in_or_app.
- rewrite IHp1, IHp2; auto using in_or_app.
Qed.
(* VII-L01-03 *)
Lemma ev_subst s p x : ev (subst s p) x = ev p (fun i => ev (s i) x).
Proof.
induction p; simpl; congruence.
Qed.
Lemma max_list_bound xs m :
  m <= fold_right Nat.max m xs /\
  forall k, In k xs -> k <= fold_right Nat.max m xs.
Proof.
  induction xs as [|a xs [H J]]; simpl.
  - split; [lia|tauto].
  - split; [lia|]. intros k [<-|I]; [lia|specialize (J k I); lia].
Qed.
Lemma pref_weaken m n x y : m <= n -> pref n x y -> pref m x y.
Proof. unfold pref; intros H E i I; apply E; lia. Qed.
Lemma pref_refl n x : pref n x x.
Proof. unfold pref; intros; reflexivity. Qed.
Lemma pref_sym n x y : pref n x y -> pref n y x.
Proof. unfold pref; intros H i I; symmetry; auto. Qed.
Lemma pref_trans n x y z : pref n x y -> pref n y z -> pref n x z.
Proof. unfold pref; intros H J i I; now rewrite H, J. Qed.
Lemma eqs_sym x y : eqs x y -> eqs y x.
Proof. unfold eqs; intros H i; symmetry; apply H. Qed.
Lemma eqs_trans x y z : eqs x y -> eqs y z -> eqs x z.
Proof. unfold eqs; intros H J i; now rewrite H, J. Qed.
Lemma prefix_length n x : length (prefix_word n x) = n.
Proof. unfold prefix_word; now rewrite length_map, length_seq. Qed.
Lemma prefix_nth n x i : i < n -> nth i (prefix_word n x) false = x i.
Proof.
  intro H; unfold prefix_word.
  rewrite (nth_indep (map x (seq 0 n)) false (x 0)) by now rewrite length_map, length_seq.
  rewrite map_nth, seq_nth by exact H. reflexivity.
Qed.
Lemma prefix_eq n x y : prefix_word n x = prefix_word n y <-> pref n x y.
Proof.
  split.
  - intros E i I; rewrite <- (prefix_nth n x i I), E, prefix_nth by exact I; reflexivity.
  - intro E. unfold prefix_word. apply map_ext_in. intros i I.
    apply in_seq in I; apply E; lia.
Qed.
Lemma cylinder_prefix u x : cylinder u x <-> prefix_word (length u) x = u.
Proof.
  split.
  - intro H. apply (nth_ext _ _ false false); rewrite ?prefix_length; auto.
    intros i I; rewrite ?prefix_length in I; rewrite prefix_nth by exact I; auto.
  - intros E i I; rewrite <- (prefix_nth _ _ _ I), E; reflexivity.
Qed.
Lemma cylinder_word n x : cylinder (prefix_word n x) x.
Proof. apply cylinder_prefix; now rewrite prefix_length. Qed.
Lemma cylinder_transfer u x y : cylinder u x -> pref (length u) x y -> cylinder u y.
Proof. intros C E i I; rewrite <- (E i I); auto. Qed.
Definition padded_word (u : list bool) : stream := fun i => nth i u false.
Lemma cylinder_padded u : cylinder u (padded_word u).
Proof. unfold cylinder, padded_word; intros; reflexivity. Qed.

(* VII-L01-04 *)
Lemma finite_horizon p x y : pref (horizon p) x y -> ev p x = ev p y.
Proof.
intros E. apply ev_local. intros i I. apply E.
pose proof (proj2 (max_list_bound (map S (vars p)) 0) (S i)
  (in_map S (vars p) i I)). unfold horizon; lia.
Qed.
Fixpoint words n : list (list bool) :=
  match n with
  | 0 => [[]]
  | S k => map (cons false) (words k) ++ map (cons true) (words k)
  end.
Lemma words_spec n u : In u (words n) <-> length u = n.
Proof.
  revert u; induction n as [|n IH]; intros [|b u]; simpl; try tauto.
  - intuition discriminate.
  - rewrite in_app_iff, !in_map_iff. split; [intros [[v [E I]]|[v [E I]]]; discriminate|lia].
  - rewrite in_app_iff, !in_map_iff. split.
    + intros [[v [E I]]|[v [E I]]]; injection E as B F; subst; apply IH in I; lia.
    + intro E; assert (I : In u (words n)) by (apply IH; lia).
      destruct b; [right|left]; now exists u.
Qed.
Fixpoint row_formula (i : nat) (u : list bool) : form :=
  match u with
  | [] => Lit true
  | b :: v => Con (if b then Var i else Neg (Var i)) (row_formula (S i) v)
  end.
Lemma row_correct i u x : ev (row_formula i u) x = true <->
  forall j, j < length u -> x (i+j) = nth j u false.
Proof.
  revert i; induction u as [|b u IH]; intro i; simpl.
  - split; [lia|auto].
  - rewrite andb_true_iff, IH.
    assert (E : ev (if b then Var i else Neg (Var i)) x = true <-> x i = b).
    { destruct b; simpl; [tauto|apply negb_true_iff]. }
    rewrite E. split.
    + intros [B H] [|j] J; [now rewrite Nat.add_0_r|].
      replace (i + S j) with (S i + j) by lia. apply H; lia.
    + intro H; split.
      * specialize (H 0 ltac:(lia)); now rewrite Nat.add_0_r in H.
      * intros j J; replace (S i+j) with (i+S j) by lia; apply (H (S j)); lia.
Qed.
Definition rows_formula (us : list (list bool)) : form :=
  fold_right (fun u h => Dis (row_formula 0 u) h) (Lit false) us.
Lemma rows_correct us x :
  ev (rows_formula us) x = true <-> exists u, In u us /\ cylinder u x.
Proof.
  induction us as [|u us IH]; cbn [rows_formula fold_right ev].
  - split; [discriminate|intros [v [I _]]; contradiction].
  - rewrite orb_true_iff, row_correct, IH. unfold cylinder; firstorder (subst; auto).
Qed.
Definition formula_table n (table : list bool -> bool) :=
  rows_formula (filter table (words n)).
Lemma formula_table_correct n table x : ev (formula_table n table) x = table (prefix_word n x).
Proof.
  apply eq_true_iff_eq. unfold formula_table. rewrite rows_correct. split.
  - intros [u [I C]]. apply filter_In in I as [I T].
    apply words_spec in I. apply cylinder_prefix in C. now rewrite I in C; rewrite C.
  - intro T. exists (prefix_word n x); split; [|apply cylinder_word].
    apply filter_In; split; [apply words_spec, prefix_length|exact T].
Qed.

(* VII-L01-05 *)
Lemma table_formula n (table : list bool -> bool) :
  exists p, forall x, ev p x = table (prefix_word n x).
(* Enumerate the 2^n words. A row is a conjunction of literals; empty row = true. *)
Proof.
exists (formula_table n table); apply formula_table_correct.
Qed.
(* VII-L01-06 *)
Lemma schedule_bounds m p : m <= schedule m p /\
  forall k, In k (newvars p) -> k <= schedule m p.
Proof.
apply max_list_bound.
Qed.
Fixpoint word_code (u : list bool) : nat :=
  match u with [] => 0 | b :: v => S ((if b then 1 else 0) + 2 * word_code v) end.
Fixpoint word_read fuel n : list bool :=
  match fuel, n with
  | S t, S k => Nat.odd k :: word_read t (Nat.div2 k)
  | _, _ => []
  end.
Definition word_decode n := word_read n n.
Lemma word_codec u : word_decode (word_code u) = u.
Proof.
  assert (R : forall v fuel, length v <= fuel -> word_read fuel (word_code v) = v).
  { intro v; induction v as [|b v IH]; intros [|fuel] L; try reflexivity; try (simpl in L; lia).
    change (Nat.odd ((if b then 1 else 0) + 2*word_code v) ::
      word_read fuel (Nat.div2 ((if b then 1 else 0)+2*word_code v)) = b::v).
    assert (Odd : Nat.odd (2 * word_code v) = false) by (rewrite Nat.odd_mul; reflexivity).
    destruct b; [change (1+2*word_code v) with (S (2*word_code v))|change (0+2*word_code v) with (2*word_code v)];
      rewrite ?Nat.odd_succ, ?Nat.even_mul, ?Odd, ?Nat.div2_succ_double, ?Nat.div2_double;
      cbn; f_equal; apply IH; simpl in L; lia. }
  apply R. induction u as [|b u IH]; [reflexivity|].
  change (S (length u) <= S ((if b then 1 else 0)+2*word_code u)); lia.
Qed.

(* VII-L01-07 *)
Lemma replace_correct {W} (a q : Obs W) w row p :
  (forall k, In k (newvars p) -> ev (row k) (a w) = q w k) ->
  ev (replace_new row p) (a w) = ev p (tagged a q w).
(* Do not require correctness for an atom absent from p. *)
Proof.
intro H. unfold replace_new, tagged. rewrite ev_subst. apply ev_local.
intros i I; destruct (slot i) as [j|k] eqn:E; simpl; auto.
apply H. unfold newvars. apply in_flat_map. exists i; rewrite E; simpl; auto.
Qed.
