From SURKVII Require Import DescriptiveSpec Extension.
From Stdlib Require Import Lia Arith.Cantor.
Import ListNotations.
Set Universe Polymorphism.

Definition outside (A : list (list bool)) : Pred stream :=
  fun x => forall u, In u A -> ~ cylinder u x.
Definition disjoint_word u A := forall y, cylinder u y -> outside A y.
Definition union_words A := fold_right Nat.max 0 (map (@length bool) A).

Lemma outside_cons u A x :
  outside (u::A) x <-> outside A x /\ ~ cylinder u x.
Proof. unfold outside; simpl; firstorder congruence. Qed.
Lemma outside_cut A y n : outside A y ->
  disjoint_word (prefix_word (Nat.max n (union_words A)) y) A.
Proof.
  intros E z C u U J. apply (E u U).
  apply cylinder_prefix in C; rewrite prefix_length in C.
  eapply cylinder_transfer; [exact J|]. apply (pref_weaken (length u) (Nat.max n (union_words A))).
  - unfold union_words. pose proof (proj2 (max_list_bound _ 0) (length u)
      (in_map (@length bool) _ _ U)); lia.
  - apply prefix_eq, C.
Qed.
Lemma outside_open A : OpenQ full (outside A).
Proof.
  intros x _ X; exists (Nat.max 0 (union_words A)).
  intros y _ E. apply (outside_cut A x 0 X), cylinder_transfer with (x:=x);
    auto using cylinder_word; now rewrite prefix_length.
Qed.
Lemma cylinder_open u : OpenQ full (cylinder u).
Proof. intros x _ C; exists (length u); intros y _ E; eapply cylinder_transfer; eauto. Qed.
Lemma cylinder_closed u : ClosedQ full (cylinder u).
Proof. intros x _ C; exists (length u); intros y _ E Y; apply C; eapply cylinder_transfer; eauto using pref_sym. Qed.
Lemma closed_and K L : ClosedQ full K -> ClosedQ full L -> DecProp ->
  ClosedQ full (fun x => K x /\ L x).
Proof.
  intros C E D x _ X. destruct (D (K x)) as [A|A].
  - destruct (E x I ltac:(unfold negP in *; tauto)) as [n N].
    exists n; intros y _ Y [_ B]; exact (N y I Y B).
  - destruct (C x I A) as [n N]. exists n; intros y _ Y [B _]; exact (N y I Y B).
Qed.
Lemma closed_extensional K : DecProp -> ClosedQ full K -> extset K.
Proof. apply closed_saturated. Qed.

Section Reduction.
Context (D : DecProp) (C : CountChoice) (K : Pred stream) (g : stream -> stream).
Hypothesis closed_K : ClosedQ full K.
Hypothesis sigma_open : forall U, OpenQ full U -> RSigma full K (fun x => U (g x)).

Definition small (X : Pred stream) :=
  exists H : nat -> Pred stream,
    (forall j, inclP (H j) K /\ RClosed full K (H j) /\
      extset (H j) /\ cont_on (H j) g) /\
    forall x, X x -> exists j, H j x.

Lemma small_mono X Y : inclP X Y -> small Y -> small X.
Proof. intros E [H [A B]]; exists H; split; auto. Qed.
Lemma small_empty : small (fun _ => False).
Proof.
  exists (fun _ _ => False). split.
  - intro j; split; [firstorder|]. split.
    + intros x _ _; exists 0; firstorder.
    + split; [firstorder|intros x []].
  - firstorder.
Qed.
Lemma small_countable (X : nat -> Pred stream) :
  (forall j, small (X j)) -> small (fun x => exists j, X j x).
Proof.
  intro E. destruct (C (nat -> Pred stream) _ E) as [H J].
  exists (fun n => match Cantor.of_nat n with (i,j) => H i j end). split.
  - intro n; destruct (Cantor.of_nat n) as [i j]; exact (proj1 (J i) j).
  - intros x [i I']. destruct (proj2 (J i) x I') as [j J'].
    exists (Cantor.to_nat (i,j)); now rewrite Cantor.cancel_of_to.
Qed.
Lemma small_merge X Y Z : inclP Z (fun x => X x \/ Y x) -> small X -> small Y -> small Z.
Proof.
  intros I' A B. apply (small_mono Z (fun x => exists j, (if Nat.eqb j 0 then X else Y) x)).
  - intros x X'; apply I' in X' as [X'|X']; [exists 0|exists 1]; assumption.
  - apply small_countable; intro j; destruct j; assumption.
Qed.
Lemma closed_cont_small X : inclP X K -> ClosedQ full X -> cont_on X g -> small X.
Proof.
  intros E X' G. exists (fun _ => X). split.
  - intro j; split; [exact E|]. split.
    + intros x Xk No. destruct (X' x I No) as [n N]; exists n; intros y _; apply N, I.
    + split; auto using closed_extensional.
  - intros x H; now exists 0.
Qed.
Lemma no_pieces_small : small K -> Pieces K g.
Proof. exact (fun H => H). Qed.

Definition irred X x A :=
  forall n, ~ small (fun y => X y /\ outside A (g y) /\ pref n x y).
Lemma irred_mono X Y x A : inclP X Y -> irred X x A -> irred Y x A.
Proof. intros E H n N; apply (H n); eapply small_mono; [|exact N]; firstorder. Qed.
Lemma irred_remove_target X x u A :
  irred X x (u::A) -> irred (fun y => X y /\ outside (u::A) (g y)) x A.
Proof.
  intros H n E; apply (H n); eapply small_mono; [|exact E].
  intros y [A' [B C']]; repeat split; auto; apply outside_cons in B; tauto.
Qed.
Lemma irred_narrow X x A m :
  irred X x A -> irred (fun y => X y /\ pref m x y) x A.
Proof.
  intros H n E; apply (H (Nat.max m n)); eapply small_mono; [|exact E].
  intros y [Y [B P]]. split.
  - split; [exact Y|exact (pref_weaken m _ _ _ (Nat.le_max_l _ _) P)].
  - split; [exact B|exact (pref_weaken n _ _ _ (Nat.le_max_r _ _) P)].
Qed.
Lemma irred_conflict X x A u v :
  irred X x A -> disjoint_word u [v] -> ~ irred X x (u::A) -> irred X x (v::A).
Proof.
  intros I' Dis Bad n B.
  destruct (not_all_dec D _ Bad) as [m M].
  destruct (D (small (fun y => X y /\ outside (u::A) (g y) /\ pref m x y))) as [S'|S'];
    [|contradiction].
  apply (I' (Nat.max m n)).
  eapply small_merge; [|exact S'|exact B].
  intros y [Y [E P]]. destruct (D (cylinder u (g y))) as [U|U].
  - right. split; [exact Y|]. split.
    + apply outside_cons; split; auto. apply (Dis _ U v); simpl; auto.
    + eapply pref_weaken; [|exact P]; lia.
  - left. split; [exact Y|]. split.
    + now apply outside_cons.
    + eapply pref_weaken; [|exact P]; lia.
Qed.

Lemma small_regions X :
  small (fun x => X x /\ exists u, cylinder u x /\ small (fun y => X y /\ cylinder u y)).
Proof.
  eapply small_mono.
  2: { apply (small_countable (fun j x => (X x /\ cylinder (word_decode j) x) /\
         small (fun y => X y /\ cylinder (word_decode j) y))).
       intro j. destruct (D (small (fun y => X y /\ cylinder (word_decode j) y))) as [A|A].
       - eapply small_mono; [|exact A]; firstorder.
       - eapply small_mono; [|exact small_empty]; firstorder. }
  intros x [X' [u [U E]]]. exists (word_code u). now rewrite word_codec.
Qed.

Lemma fresh_word X A :
  inclP X K -> ClosedQ full X -> (forall x, X x -> outside A (g x)) -> ~ small X ->
  exists x u, X x /\ cylinder u (g x) /\ disjoint_word u A /\ irred X x [u].
Proof.
  intros X_K CX Outside Big.
  destruct (D (exists x u, X x /\ cylinder u (g x) /\ disjoint_word u A /\ irred X x [u]))
    as [E|No]; auto; exfalso.
  pose (Q := fun x => exists u, cylinder u x /\ small (fun y => X y /\ cylinder u y)).
  pose (Y := fun x => X x /\ ~ Q x).
  assert (CY : ClosedQ full Y).
  { apply closed_and; auto. intros x _ N. destruct (D (Q x)) as [[u [U E]]|E]; [|contradiction].
    exists (length u). intros y _ F No'. apply No'. exists u; split; auto.
    eapply cylinder_transfer; eauto. }
  assert (Sub : inclP Y K) by (intros x [H _]; now apply X_K).
  assert (Local : forall x u, X x -> cylinder u (g x) -> disjoint_word u A ->
    exists n, small (fun y => X y /\ ~ cylinder u (g y) /\ pref n x y)).
  { intros x u X' U E.
    assert (N : ~ irred X x [u]) by (intro F; apply No; exists x,u; auto).
    destruct (not_all_dec D _ N) as [n P]. exists n.
    assert (S' : small (fun y => X y /\ outside [u] (g y) /\ pref n x y)).
    { destruct (D (small (fun y => X y /\ outside [u] (g y) /\ pref n x y))); tauto. }
    eapply small_mono; [|exact S']. intros y [B [F G]]; split; auto.
    split; auto. intros v [<-|[]]; exact F. }
  assert (Cont : cont_on Y g).
  { intros x [X' XQ] k.
    pose (u := prefix_word (Nat.max (S k) (union_words A)) (g x)).
    assert (U : cylinder u (g x)) by apply cylinder_word.
    destruct (Local x u X' U (outside_cut A (g x) (S k) (Outside x X'))) as [n N].
    exists n. intros y [Y' YQ] P.
    destruct (D (cylinder u (g y))) as [H|H].
    - apply cylinder_prefix in H; unfold u in H; rewrite prefix_length in H.
      apply (proj1 (prefix_eq _ _ _) (eq_sym H)); lia.
    - exfalso; apply YQ.
      pose (v := prefix_word (Nat.max n (union_words (u::A))) (g y)).
      assert (Dis : disjoint_word v (u::A)).
      { apply outside_cut. apply outside_cons; split; auto. }
      assert (DisA : disjoint_word v A) by (intros z Z; exact (proj1 (proj1 (outside_cons _ _ _) (Dis z Z)))).
      destruct (Local y v Y' (cylinder_word _ _) DisA) as [m M].
      exists (prefix_word (Nat.max n m) y); split; [apply cylinder_word|].
      eapply small_merge; [|exact N|exact M].
      intros z [Z Cyl]. apply cylinder_prefix in Cyl; rewrite prefix_length in Cyl.
      apply prefix_eq in Cyl; apply pref_sym in Cyl.
      assert (F : pref n x z).
      { eapply pref_trans; [exact P|]. eapply pref_weaken; [|exact Cyl]; lia. }
      assert (G : pref m y z) by (eapply pref_weaken; [|exact Cyl]; lia).
      destruct (D (cylinder u (g z))) as [B|B].
      + right; split; auto. split; auto. intro V; apply (Dis _ V u); simpl; auto.
      + left; tauto. }
  apply Big. eapply small_merge; [|exact (small_regions X)|exact (closed_cont_small Y Sub CY Cont)].
  intros x X'. destruct (D (Q x)); [left|right]; split; assumption.
Qed.

Lemma outside_closed_part X A : inclP X K -> ClosedQ full X ->
  ~ small (fun x => X x /\ outside A (g x)) ->
  exists Y, inclP Y X /\ ClosedQ full Y /\ (forall x, Y x -> outside A (g x)) /\ ~ small Y.
Proof.
  intros XK CX B.
  destruct (sigma_open _ (outside_open A)) as [H [CL Exhaust]].
  pose (Y := fun j x => X x /\ H j x).
  assert (J : exists j, ~ small (Y j)).
  { destruct (D (exists j, ~ small (Y j))) as [E|E]; auto.
    exfalso; apply B. eapply small_mono.
    2: { apply (small_countable Y); intro j. destruct (D (small (Y j))); auto.
         exfalso; apply E; now exists j. }
    intros x [X' A']; apply (Exhaust x (XK x X')) in A' as [j V]; exists j; split; assumption. }
  destruct J as [j J]. exists (Y j). split; [intros x [X' _]; exact X'|].
  split; [|split; auto].
  - intros x _ E. destruct (D (X x)) as [X'|X'].
    + assert (N : ~ H j x) by (unfold Y, negP in E; tauto).
      destruct (CL j x (XK x X') N) as [n P].
      exists n. intros y _ F [Y' G]; exact (P y (XK y Y') F G).
    + destruct (CX x I X') as [n P]. exists n; intros y _ F [Y' _]; exact (P y I F Y').
  - intros x [X' H']; apply (Exhaust x (XK x X')); now exists j.
Qed.

Lemma irred_targets_mono X x A B :
  incl B A -> irred X x A -> irred X x B.
Proof.
  intros E H n N; apply (H n); eapply small_mono; [|exact N].
  intros y [Y [J P]]; repeat split; auto. intros u U; apply J, E, U.
Qed.

Lemma protect_list X A (ps : list (Pred stream * stream)) :
  inclP X K -> ClosedQ full X -> (forall x, X x -> outside A (g x)) -> ~ small X ->
  (forall Q p, In (Q,p) ps -> irred Q p A) ->
  exists x u, X x /\ cylinder u (g x) /\ disjoint_word u A /\ irred X x [u] /\
    (forall Q p, In (Q,p) ps -> irred Q p (u::A)).
Proof.
  revert X A. induction ps as [|[Q p] ps IH]; intros X A XK CX Outside Big All.
  - destruct (fresh_word X A XK CX Outside Big) as [y [u [Y [U [E R]]]]].
    exists y,u. repeat split; auto; intros ? ? [].
  - assert (Rest : forall B q, In (B,q) ps -> irred B q A) by (intros; apply All; simpl; auto).
    destruct (IH X A XK CX Outside Big Rest) as [y [u [Y [U [E [R Keep]]]]]].
    destruct (D (irred Q p (u::A))) as [H|H].
    + exists y,u. repeat split; auto. intros S' q [J|J]; [inversion J; subst; exact H|auto].
    + assert (N : ~ small (fun x => X x /\ outside (u::A) (g x))).
      { intro V. apply (R 0). eapply small_mono; [|exact V].
        intros z [Z [B _]]. split; auto. apply outside_cons; split; auto.
        apply (B u); simpl; auto. }
      destruct (outside_closed_part X (u::A) XK CX N) as [Z [Sub [CZ [Zout Zbig]]]].
      destruct (IH Z (u::A) ltac:(intros x X'; now apply XK, Sub) CZ Zout Zbig Keep)
        as [z [v [V [V' [Vdis [VR Tail]]]]]].
      assert (Vu : disjoint_word u [v]).
      { intros s U' b [<-|[]] B. apply (Vdis s B u); simpl; auto. }
      exists z,v. split; [apply Sub, V|]. split; [exact V'|].
      split.
      * intros q Yv b B; apply (Vdis q Yv b); simpl; auto.
      * split; [eapply irred_mono; eauto|].
        intros S' q [J|J].
        -- injection J as <- <-. apply (irred_conflict _ _ _ u v); auto.
           apply All; simpl; auto.
        -- eapply irred_targets_mono; [|apply Tail, J].
           intros b [<-|B]; simpl; auto.

Qed.
End Reduction.
