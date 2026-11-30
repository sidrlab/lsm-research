From SURKVII Require Export Levels JointApprox.
From Stdlib Require Import Arith.Cantor.
Import ListNotations.
From Stdlib Require Import Lia.
Set Universe Polymorphism.
Definition PullOpen {W} (a b : Obs W) :=
  forall U : Pred W, OpenQ b U -> StableQ a U.
Definition GraphCriterion {W} (a q : Obs W) := bitcols DetQ a q /\
  exists g, ExtStream g /\ Lift a (tagged a q) g /\
    forall O : Pred stream, RelOpen full (Realizes (tagged a q)) O ->
      RDelta full (Realizes a) (fun x => O (g x)).
(* Relative predicates may have any value outside the image. On the image an
   open is automatically extensional, even at streams equal only pointwise. *)
(* VII-E01-01 *)
Lemma realized_lift {W} (a q : Obs W) : DecProp -> bitcols DetQ a q ->
  exists g, ExtStream g /\ Lift a (tagged a q) g.
(* For a new bit ask whether some representative has bit true. Pick no world
   in Type. Fill unrealized inputs consistently, respecting eqs. *)
Proof.
intros D H.
pose (g := fun (x : stream) i => match slot i with
  | inl k => x k
  | inr k => truth_bit D (exists w, eqs x (a w) /\ q w k = true)
  end).
exists g; split.
- intros x y E i; unfold g; destruct (slot i); [apply E|].
  apply truth_bit_ext. split; intros [w [J B]]; exists w; split; auto;
    eapply eqs_trans; eauto using eqs_sym.
- intros w i; unfold g, tagged; destruct (slot i) as [k|k]; auto.
  apply eq_true_iff_eq; rewrite truth_bit_spec. split.
  + intros [v [E B]]; apply (H k w v E); exact B.
  + intro B; exists w; split; auto; intro j; reflexivity.
Qed.
(* VII-E01-02 *)
Lemma open_is_stable {W} (b : Obs W) U : DecProp -> OpenQ b U -> StableQ b U.
(* Enumerate prefix words; at stage n disjoin the first n good cylinders. *)
Proof.
intros D H.
pose (cyl_inside := fun u => forall w, cylinder u (b w) -> U w).
pose (h := fun n => rows_formula (filter (fun u => truth_bit D (cyl_inside u))
  (flat_map words (seq 0 (S n))))).
exists h. intro w. destruct (D (U w)) as [W'|W'].
- destruct (H w I W') as [m E]. exists m. intros n N.
  change (ev (h n) (b w) = true <-> U w).
  unfold h; rewrite rows_correct. split; auto. intro T.
  exists (prefix_word m (b w)); split; [|apply cylinder_word].
  apply filter_In; split.
  + apply in_flat_map; exists m; split; [apply in_seq; lia|apply words_spec, prefix_length].
  + apply truth_bit_spec. intros v V. apply (E v I), prefix_eq.
    apply cylinder_prefix in V; now rewrite prefix_length in V.
- exists 0. intros n _. change (ev (h n) (b w) = true <-> U w). unfold h; rewrite rows_correct. split; [|contradiction].
  intros [u [E C]]. apply filter_In in E as [_ E].
  apply truth_bit_spec in E. exact (E w C).
Qed.
Lemma sigma_equiv {W} (a : Obs W) K P Q :
  (forall w, K w -> (P w <-> Q w)) -> RSigma a K P -> RSigma a K Q.
Proof.
  intros E [H [C A]]. exists H; split; auto.
  intros w K_w; now rewrite <- (E w K_w), A.
Qed.
Lemma delta_equiv {W} (a : Obs W) K P Q :
  (forall w, K w -> (P w <-> Q w)) -> RDelta a K P -> RDelta a K Q.
Proof.
  intros E [A B]; split.
  - eapply sigma_equiv; eauto.
  - eapply sigma_equiv; [|exact B]. intros w K_w. unfold negP; now rewrite E.
Qed.

(* VII-E01-03 *)
Lemma pull_closed_sigma {W} (a b : Obs W) : DecProp -> PullOpen a b ->
  forall K, ClosedQ b K -> RSigma a whole K.
Proof.
intros D H K C.
destruct (stable_delta a (negP K) D (H _ C)) as [_ S'].
eapply sigma_equiv; [|exact S']. intros w _. unfold negP.
destruct (D (K w)); tauto.
Qed.
Lemma sigma_countable_union {W} (a : Obs W) K (C : CountChoice) (H : nat -> Pred W) :
  (forall j, RSigma a K (H j)) -> RSigma a K (fun w => exists j, H j w).
Proof.
  intro A. destruct (C (nat -> Pred W) _ A) as [G E].
  exists (fun n => match Cantor.of_nat n with (i,j) => G i j end).
  split.
  - intro n. destruct (Cantor.of_nat n) as [i j]. apply (proj1 (E i)).
  - intros w K_w; split.
    + intros [i I']. apply (proj2 (E i) w K_w) in I' as [j J].
      exists (Cantor.to_nat (i,j)); now rewrite Cantor.cancel_of_to.
    + intros [n N]. destruct (Cantor.of_nat n) as [i j]. exists i.
      apply (proj2 (E i) w K_w); now exists j.
Qed.

(* VII-E01-04 *)
Lemma pull_delta_delta {W} (a b : Obs W) : DecProp -> CountChoice ->
  PullOpen a b -> forall P, RDelta b whole P -> RDelta a whole P.
(* For each closed member obtain an old closed cover; use countable choice
   explicitly and flatten pairs. Repeat for the second colour. *)
Proof.
intros D C E P [A B]. split.
- destruct A as [H [Cl S']].
  eapply sigma_equiv; [intros w W'; symmetry; exact (S' w W')|].
  apply sigma_countable_union; [exact C|intro j; apply (pull_closed_sigma a b D E), Cl].
- destruct B as [H [Cl S']].
  eapply sigma_equiv; [intros w W'; symmetry; exact (S' w W')|].
  apply sigma_countable_union; [exact C|intro j; apply (pull_closed_sigma a b D E), Cl].
Qed.
Definition on_image {W} (a : Obs W) (P : Pred W) : Pred stream :=
  fun x => exists w, eqs x (a w) /\ P w.
(* VII-E01-05 *)
Lemma open_image_descent {W} (a : Obs W) U :
  OpenQ a U -> RelOpen full (Realizes a) (on_image a U).
(* The prefix witness at a representative also works for every other name. *)
Proof.
intros O x _ [w [X U_w]]. destruct (O w I U_w) as [n N].
exists n. intros y [v Y] P. exists v; split; auto.
apply (N v I). intros i I'; now rewrite <- X, <- Y, P.
Qed.
Lemma open_saturated {W} (a : Obs W) U :
  OpenQ a U -> DetQ a U.
Proof.
  intros H w v E; split; intro U_w.
  - destruct (H w I U_w) as [n N]. apply (N v I); intros i _; apply E.
  - destruct (H v I U_w) as [n N]. apply (N w I); intros i _; symmetry; apply E.
Qed.
Lemma closed_saturated {W} (a : Obs W) U :
  DecProp -> ClosedQ a U -> DetQ a U.
Proof.
  intros D H w v E. pose proof (open_saturated a _ H w v E) as J.
  unfold negP in J. destruct (D (U w)), (D (U v)); tauto.
Qed.
Lemma sigma_saturated {W} (a : Obs W) U :
  DecProp -> RSigma a whole U -> DetQ a U.
Proof.
  intros D [H [C J]] w v E. rewrite (J w I), (J v I).
  split; intros [j T]; exists j; now apply (closed_saturated a (H j) D (C j) w v E).
Qed.
Lemma image_at {W} (a : Obs W) P :
  DetQ a P -> forall w, on_image a P (a w) <-> P w.
Proof.
  intros H w; split.
  - intros [v [E T]]; now apply (H w v E).
  - intro T; exists w; split; [intro i; reflexivity|exact T].
Qed.
Lemma image_ext {W} (a : Obs W) P x y : eqs x y -> (on_image a P x <-> on_image a P y).
Proof.
  intro E; split; intros [w [B H]]; exists w; split; auto;
    eapply eqs_trans; eauto using eqs_sym.
Qed.
Lemma realizes_ext {W} (a : Obs W) x y : eqs x y -> (Realizes a x <-> Realizes a y).
Proof.
  intro E; split; intros [w B]; exists w; eapply eqs_trans; eauto using eqs_sym.
Qed.
Lemma image_complement {W} (a : Obs W) P :
  DetQ a P -> forall x, Realizes a x -> (on_image a (negP P) x <-> negP (on_image a P) x).
Proof.
  intros D x [w E].
  rewrite (image_ext a (negP P) x (a w) E), (image_at a (negP P)).
  - unfold negP. now rewrite (image_ext a P x (a w) E), (image_at a P D).
  - intros u v B; unfold negP; now rewrite (D u v B).
Qed.
Lemma open_equiv {W} (a : Obs W) K P Q :
  (forall w, K w -> (P w <-> Q w)) -> RelOpen a K P -> RelOpen a K Q.
Proof.
  intros E H w K_w Q_w. destruct (H w K_w (proj2 (E w K_w) Q_w)) as [n N].
  exists n; intros v K_v B. apply (E v K_v), (N v K_v B).
Qed.
Lemma sigma_image {W} (a : Obs W) U :
  DecProp -> RSigma a whole U -> RSigma full (Realizes a) (on_image a U).
Proof.
  intros D [H [C E]]. exists (fun j => on_image a (H j)).
  split.
  - intro j. unfold RClosed.
    apply (open_equiv full (Realizes a) (on_image a (negP (H j)))); [exact (image_complement a (H j) (closed_saturated a (H j) D (C j)))|].
    apply (open_image_descent a (negP (H j))), C.
  - intros x _. split.
    + intros [w [B V]]. apply (E w I) in V as [j J]; exists j; now exists w.
    + intros [j [w [B V]]]. exists w; split; auto. apply (E w I); now exists j.
Qed.

(* VII-E01-06 *)
Lemma delta_image_descent {W} (a : Obs W) U : DecProp -> CountChoice ->
  RDelta a whole U -> RDelta full (Realizes a) (on_image a U).
(* A relatively closed set is saturated classically. Transport the two
   closed covers, proving image(complement) = complement(image) ON Realizes. *)
Proof.
intros D _C [A B]; split.
- now apply sigma_image.
- eapply sigma_equiv; [apply image_complement; eauto using sigma_saturated|].
  now apply sigma_image.
Qed.
Lemma open_pull {W} (a : Obs W) U :
  RelOpen full (Realizes a) U -> OpenQ a (fun w => U (a w)).
Proof.
  intros H w _ U_w.
  assert (R : forall v, Realizes a (a v)) by (intro v; exists v; intro i; reflexivity).
  destruct (H (a w) (R w) U_w) as [n N]. exists n; intros v _ B.
  apply N; auto.
Qed.
Lemma sigma_pull {W} (a : Obs W) V :
  RSigma full (Realizes a) V -> RSigma a whole (fun w => V (a w)).
Proof.
  intros [H [C E]]. exists (fun j w => H j (a w)). split.
  - intro j; apply (open_pull a (negP (H j))), C.
  - intros w _. apply E. exists w; intro i; reflexivity.
Qed.

(* VII-E01-07 *)
Lemma delta_image_pull {W} (a : Obs W) V :
  RDelta full (Realizes a) V -> RDelta a whole (fun w => V (a w)).
Proof.
intros [A B]; split; [exact (sigma_pull a V A)|exact (sigma_pull a (negP V) B)].
Qed.
Lemma atom_local {W} (a : Obs W) k : LocalQ a (atomP a k).
Proof. intro w; exists (S k); intros v E; unfold atomP; now rewrite E by lia. Qed.
Lemma tagged_atom {W} (a q : Obs W) k w :
  atomP q k w <-> atomP (tagged a q) (newidx k) w.
Proof. unfold atomP; now rewrite read_new. Qed.
Lemma local_equiv {W} (a : Obs W) P Q : sameP P Q -> LocalQ a P -> LocalQ a Q.
Proof.
  intros E H w. destruct (H w) as [n N]. exists n.
  intros v B; rewrite <- (E w), <- (E v); apply N, B.
Qed.
Lemma stable_equiv {W} (a : Obs W) P Q : sameP P Q -> StableQ a P -> StableQ a Q.
Proof.
  intros E [h H]; exists h; intro w. destruct (H w) as [n N]. exists n; intros m M; rewrite <- (E w); apply N, M.
Qed.
Lemma open_atom_tagged {W} (a q : Obs W) k : OpenQ (tagged a q) (atomP q k).
Proof.
  intros w _ E. exists (S (newidx k)); intros v _ B.
  apply (proj2 (tagged_atom a q k v)). unfold atomP. rewrite <- (B (newidx k)) by lia.
  now apply tagged_atom.
Qed.
Lemma relative_open_ext K O :
  RelOpen full K O -> forall x y, K x -> K y -> eqs x y -> (O x <-> O y).
Proof.
  intros H x y X Y E; split; intro J.
  - destruct (H x X J) as [n N]; apply (N y Y); intros i _; apply E.
  - destruct (H y Y J) as [n N]; apply (N x X); intros i _; symmetry; apply E.
Qed.

(* VII-E01-08 *)
Lemma pull_profile_equiv {W} (a q : Obs W) : DecProp -> CountChoice ->
  (PullOpen a (tagged a q) <-> GraphCriterion a q).
(* Transport relative opens and closed covers along the onto map W -> image.
   Use images of saturated sets; pullback of an arbitrary relative open is
   open. Each q_k is a tagged cylinder; (old,new) is encoded by slot. *)
Proof.
intros D C; split.
- intro H. assert (B : bitcols DetQ a q).
  { intro k. apply stable_det, H, open_atom_tagged. }
  split; [exact B|]. destruct (realized_lift a q D B) as [g [G L]].
  exists g; split; [exact G|]. split; [exact L|].
  intros O R.
  pose (P := fun w => O (tagged a q w)).
  assert (A : RDelta a whole P) by (apply stable_delta; [exact D|apply H, open_pull, R]).
  eapply delta_equiv; [|exact (delta_image_descent a P D C A)].
  intros x [w E]. assert (J : eqs (g x) (tagged a q w)).
  { eapply eqs_trans; [apply (G x (a w) E)|apply L]. }
  rewrite (image_ext a P x (a w) E), (image_at a P (sigma_saturated a P D (proj1 A))).
  unfold P. apply (relative_open_ext _ _ R); auto using eqs_sym.
  + exists w; intro i; reflexivity.
  + exists w; exact J.
- intros [_ [g [_ [L H]]]] U O.
  pose (B := tagged a q).
  assert (A : RDelta full (Realizes a) (fun x => on_image B U (g x))).
  { apply H, open_image_descent, O. }
  apply (delta_stable a U D). eapply delta_equiv; [|exact (delta_image_pull a _ A)].
  intros w _. rewrite (image_ext B U (g (a w)) (B w) (L w)).
  apply image_at, open_saturated, O.
Qed.
(* VII-E01-09 *)
Theorem t05_open {W} (a q : Obs W) : DecProp -> CountChoice ->
  (agrees_level StableQ a (tagged a q) <-> PullOpen a (tagged a q)).
Proof.
intros D C; split.
- intros H U O; apply (H U), open_is_stable; auto.
- intros H P; split; [apply embed_stable|].
  intro S'. apply (delta_stable a P D), (pull_delta_delta a (tagged a q) D C H).
  apply stable_delta; auto.
Qed.
(* VII-E01-10 *)
Theorem t05_graph {W} (a q : Obs W) : DecProp -> CountChoice ->
  (agrees_level StableQ a (tagged a q) <-> GraphCriterion a q).
Proof.
intros D C; rewrite (t05_open a q D C); apply (pull_profile_equiv a q D C).
Qed.
Lemma finite_selection {T : Type} (default : T) (R : nat -> T -> Prop) d :
  (forall k, k < d -> exists p, R k p) ->
  exists f : nat -> T, forall k, k < d -> R k (f k).
Proof.
  induction d as [|d IH]; intro H.
  - exists (fun _ => default); lia.
  - destruct (IH ltac:(intros; apply H; lia)) as [f F].
    destruct (H d ltac:(lia)) as [p P].
    exists (fun i => if Nat.eq_dec i d then p else f i).
    intros k K; destruct (Nat.eq_dec k d) as [->|N]; [exact P|apply F; lia].
Qed.
Lemma embed_finite {W} (a q : Obs W) P : FiniteQ a P -> FiniteQ (tagged a q) P.
Proof.
  intros [p P']; exists (subst (fun i => Var (oldidx i)) p); intro w.
  unfold true_on; rewrite eval_old; apply P'.
Qed.
Lemma finite_exact {W} (a q : Obs W) k :
  FiniteQ a (atomP q k) -> exists p, forall w, ev p (a w) = q w k.
Proof.
  intros [p H]; exists p; intro w. apply eq_true_iff_eq, H.
Qed.

(* VII-E01-11 *)
Theorem t04_finite {W} (a q : Obs W) :
  (agrees_level FiniteQ a (tagged a q) <-> bitcols FiniteQ a q).
Proof.
split.
- intros H k; apply H. exists (Var (newidx k)); intro w. unfold true_on, atomP; simpl; now rewrite read_new.
- intros H P; split; [apply embed_finite|]. intros [p P'].
  pose (d := S (fold_right Nat.max 0 (newvars p))).
  destruct (finite_selection (Lit false) (fun k b => forall w, ev b (a w) = q w k) d)
    as [f F].
  { intros k _; apply finite_exact, H. }
  exists (replace_new f p); intro w. unfold true_on; rewrite (replace_correct a q w f p).
  + apply P'.
  + intros k K; apply F. pose proof (proj2 (max_list_bound (newvars p) 0) k K).
    unfold d; lia.
Qed.
Lemma oldidx_bound k : k <= oldidx k.
Proof. unfold oldidx; lia. Qed.
Lemma slot_bound i : match slot i with inl k | inr k => k <= i end.
Proof. induction i; [simpl; lia|]. simpl; destruct (slot i); lia. Qed.

(* VII-E01-12 *)
Theorem t04_local {W} (a q : Obs W) :
  (agrees_level LocalQ a (tagged a q) <-> bitcols LocalQ a q).
Proof.
split.
- intros H k. apply (H (atomP q k)), (local_equiv _ (atomP (tagged a q) (newidx k))).
  + intro w; symmetry; apply tagged_atom.
  + apply atom_local.
- intros H P; split; intros L w; destruct (L w) as [n N].
  + exists (S (oldidx n)). intros v E; apply N. intros i J.
    rewrite <- (read_old a q w i), <- (read_old a q v i).
    apply E; unfold oldidx in *; lia.
  + assert (B : forall k, k < n -> exists m, forall t, m <= t ->
      forall v, pref t (a w) (a v) -> q w k = q v k).
    { intros k _. destruct (H k w) as [m M]. exists m.
      intros t T v E; apply eq_true_iff_eq, M; eapply pref_weaken; eauto. }
    destruct (finite_bound _ n B) as [m M]. exists (Nat.max m n).
    intros v E; apply N. intros i I'.
    pose proof (slot_bound i) as B'. unfold tagged. destruct (slot i) as [k|k].
    * apply E; lia.
    * apply (M (Nat.max m n) k); auto; lia.
Qed.
(* VII-E01-13 *)
Theorem t04_det {W} (a q : Obs W) :
  agrees_level DetQ a (tagged a q) <-> bitcols DetQ a q.
Proof.
split.
- intros H k. apply H. intros w v E; unfold atomP.
  rewrite <- (read_new a q w k), <- (read_new a q v k), E; tauto.
- intros H P; split; intros A w v E; apply A.
  + intro k; rewrite <- (read_old a q w k), <- (read_old a q v k); apply E.
  + intro i; unfold tagged; destruct (slot i); [apply E|apply eq_true_iff_eq; apply H, E].
Qed.
(* VII-E01-14 *)
Theorem t04_target {W} (a q : Obs W) P : DecProp -> (DetQ (tagged a q) P <->
  forall w v, badpair a P w v -> exists k, q w k <> q v k).
Proof.
intro D; split.
- intros H w v [E [A B]].
  apply (not_all_dec D (fun k => q w k = q v k)).
  intro G; apply B. apply (H w v).
  + intro i; unfold tagged; destruct (slot i); auto.
  + exact A.
- intros H w v E. assert (O : eqs (a w) (a v)).
  { intro i; rewrite <- (read_old a q w i), <- (read_old a q v i); apply E. }
  assert (F : forall k, q w k = q v k).
  { intro i; rewrite <- (read_new a q w i), <- (read_new a q v i); apply E. }
  destruct (D (P w)) as [A|A], (D (P v)) as [B|B]; try tauto; exfalso.
  + destruct (H w v (conj O (conj A B))) as [k K]; auto.
  + destruct (H v w (conj (eqs_sym _ _ O) (conj B A))) as [k K]; now apply K.
Qed.
(* VII-E01-15 *)
Theorem t04_old_truth {W} (a q : Obs W) p w :
  ev (subst (fun i => Var (oldidx i)) p) (tagged a q w) = ev p (a w).
Proof.
apply eval_old.
Qed.
Definition entails {W} (a : Obs W) (G : list form) (p : form) :=
  forall w, (forall t, In t G -> ev t (a w) = true) -> ev p (a w) = true.
Definition rename_old p := subst (fun i => Var (oldidx i)) p.
(* VII-E01-16 *)
Lemma old_consequence {W} (a q : Obs W) G p :
  entails a G p <-> entails (tagged a q) (map rename_old G) (rename_old p).
Proof.
unfold entails, rename_old; split; intros E w H.
- rewrite eval_old. apply E. intros t T. rewrite <- (eval_old a q w t).
  apply H, in_map, T.
- rewrite <- (eval_old a q w p). apply E. intros t T.
  apply in_map_iff in T as [s [<- I']]. rewrite eval_old; auto.
Qed.
Definition update {W} (U : Pred W) (q : W -> bool) b : Pred W :=
  fun w => U w /\ q w = b.
(* VII-E01-17 *)
Lemma actual_read {W} (U : Pred W) q b w :
  U w -> q w = b -> update U q b w /\ inclP (update U q b) U.
Proof.
unfold update, inclP; tauto.
Qed.
Definition padded {W} (q : Obs W) d : Obs W :=
  fun w k => if Nat.ltb k d then q w k else false.
(* VII-E01-18 *)
Theorem t06_finite_extension {W} (a q : Obs W) d :
  (agrees_level StableQ a (tagged a (padded q d)) <->
   forall k, k < d -> StableQ a (atomP q k)).
(* Pick d witnessing sequences, use the maximum of d local thresholds; d=0
   uses only old atoms and constants. Can also invoke T07 after integration. *)
Proof.
split.
- intros H k K. apply (H (atomP q k)).
  exists (fun _ => Var (newidx k)); intro w; exists 0; intros n _.
  simpl. rewrite read_new. unfold padded, atomP.
  rewrite (proj2 (Nat.ltb_lt k d) K); tauto.
- intro S'. apply t07_joint_preserves.
  assert (E : forall k, k < d -> exists h, forall w, exists N, forall n, N <= n ->
      ev (h n) (a w) = q w k).
  { intros k K; destruct (S' k K) as [h H]; exists h. intro w.
    destruct (H w) as [N B]; exists N; intros n L; apply eq_true_iff_eq, B, L. }
  destruct (finite_selection (fun _ => Lit false) _ d E) as [h H].
  exists (fun n k => if Nat.ltb k d then h k n else Lit false).
  intro w. destruct (finite_bound _ d (fun k K => H k K w)) as [n N].
  exists n. intros m k M _. unfold padded. destruct (Nat.ltb k d) eqn:K; [|reflexivity].
  apply (N m k M), Nat.ltb_lt, K.
Qed.

(* VII-E01-19 *)
Theorem all_four {W} (a q : Obs W) : CountChoice ->
  ((agrees_level FiniteQ a (tagged a q) /\ agrees_level LocalQ a (tagged a q) /\
    agrees_level StableQ a (tagged a q) /\ agrees_level DetQ a (tagged a q)) <->
   bitcols FiniteQ a q).
(* One countable choice of exact formulas rewrites every stage at once.
   Necessity already follows from the finite component. *)
Proof.
intro C; split.
- intros [H _]; now apply t04_finite.
- intro H. split; [apply t04_finite; exact H|]. split.
  + apply t04_local. intro k; apply finite_local, H.
  + split.
    * apply t07_joint_preserves.
      destruct (C form (fun k p => forall w, ev p (a w) = q w k)) as [f F].
      { intro k; apply finite_exact, H. }
      exists (fun _ => f). intro w; exists 0; intros; apply F.
    * apply t04_det. intros k w v E. destruct (finite_exact a q k (H k)) as [p B].
      unfold atomP; rewrite <- (B w), <- (B v), (ev_local p (a w) (a v)); [tauto|intros; apply E].
Qed.
