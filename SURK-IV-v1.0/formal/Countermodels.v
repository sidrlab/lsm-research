From Stdlib Require Import Arith.PeanoNat Lia.
From SURKIV Require Import Invariant Factor Families Limits.

Inductive Three := a | b | c.
Definition last (x : Three) := match x with c => true | _ => false end.
Definition first (x : Three) := match x with a => true | _ => false end.
Definition outer (x : Three) := match x with b => false | _ => true end.
Definition row (x _ : Three) := outer x = true.
Definition global := join_rel (kernel last) (kernel first).
Definition before := join_rel (cap (kernel last) (twin row))
                              (cap (kernel first) (twin row)).

Lemma c01_global x y : global x y.
Proof.
  assert (bridge : forall t, global t b).
  { intros [| |]; apply ce; [left | left | right]; reflexivity. }
  eapply ct; [apply bridge | apply cs, bridge].
Qed.

Lemma c01_twin x y : twin row x y <-> outer x = outer y.
Proof.
  split.
  - intro H. destruct (H a) as [outgoing _]. destruct x,y; simpl in *;
      unfold row in *; simpl in *; intuition discriminate.
  - intros E z. unfold row. rewrite E. tauto.
Qed.

Lemma c01_before_diagonal x y : before x y -> x = y.
Proof.
  revert x y. apply cl_least.
  - split; [auto | split; congruence].
  - intros x y [[E H]|[E H]]; apply c01_twin in H;
      destruct x,y; unfold kernel in E; simpl in *; congruence.
Qed.

Theorem c01_strict_repair :
  cap global (twin row) a c /\ ~ before a c.
Proof.
  split.
  - split; [apply c01_global | apply c01_twin; reflexivity].
  - intro H. discriminate (c01_before_diagonal _ _ H).
Qed.

Definition inside := fun x => x <> b.
Definition local_edge (x y : {t | inside t}) :=
  cup (kernel last) (kernel first) (proj1_sig x) (proj1_sig y).
Definition local_a : {t | inside t}.
Proof. exists a; discriminate. Defined.
Definition local_c : {t | inside t}.
Proof. exists c; discriminate. Defined.

Theorem c01_strict_context : global a c /\ ~ cl local_edge local_a local_c.
Proof.
  split; [apply c01_global |].
  assert (restrict : sub (cl local_edge) (kernel (@proj1_sig Three inside))).
  { apply cl_least; [apply kernel_eqv |].
    intros [x hx] [y hy] [E|E]; destruct x,y;
      unfold inside, kernel in *; simpl in *; congruence. }
  intro path. discriminate (restrict _ _ path).
Qed.

Inductive Point := left_end | right_end | middle (k : nat).
Definition tail_member (endpoint : Point) n (x : Point) :=
  match x with middle k => n <= k | _ => x = endpoint end.
Definition block (endpoint : Point) n : rel :=
  fun x y => x = y \/ (tail_member endpoint n x /\ tail_member endpoint n y).

Lemma block_equivalence e n : eqv (block e n).
Proof.
  unfold eqv, block. split; [auto |]. split.
  - intros x y [->|H]; tauto.
  - intros x y z [->|H] [<-|K]; tauto.
Qed.

Lemma block_descends e : descending (block e).
Proof.
  intros n x y [->|[H K]]; [left; reflexivity | right].
  split; [destruct x | destruct y]; simpl in *; auto with arith.
Qed.

Lemma block_limit_diagonal e x y : intersection (block e) x y -> x = y.
Proof.
  intro H.
  pose (cutoff := fun t => match t with middle k => S k | _ => 0 end).
  destruct (H (Nat.max (cutoff x) (cutoff y))) as [E|[A B]]; [exact E |].
  destruct x,y; simpl in *; subst; try reflexivity; try congruence; lia.
Qed.

Theorem c02_strict_limit :
  intersection (fun n => join_rel (block left_end n) (block right_end n)) left_end right_end /\
  ~ join_rel (intersection (block left_end)) (intersection (block right_end)) left_end right_end.
Proof.
  split.
  - intro n. apply ct with (y := middle n); apply ce.
    + left. right. split; simpl; auto.
    + right. right. split; simpl; auto.
  - assert (diagonal : sub (join_rel (intersection (block left_end))
                   (intersection (block right_end))) (@eq Point)).
    { apply cl_least; [split; [auto | split; congruence] |].
      intros x y [H|H]; eapply block_limit_diagonal; exact H. }
    intro path. discriminate (diagonal _ _ path).
Qed.

Definition one_way (x y : bool) := x = false /\ y = true.
Definition constant (_ : bool) := tt.

Theorem c03_invariant_loses_equality :
  sub (cl one_way) (kernel constant) /\
  ~ exists S, exact_binary constant (@eq bool) S.
Proof.
  split; [intros x y _; reflexivity |].
  intros [S H]. pose proof (proj1 (H false false) eq_refl) as loop.
  discriminate (proj2 (H false true) loop).
Qed.

Definition jump (x : Three) := match x with a => a | _ => c end.

Theorem c04_static_not_dynamic :
  eqv (kernel last) /\ kernel last a b /\ ~ kernel last (jump a) (jump b) /\
  ~ exists f : bool -> bool, forall x, last (jump x) = f (last x).
Proof.
  split; [apply kernel_eqv |]. split; [reflexivity |]. split; [discriminate |].
  intros [f H]. pose proof (H a) as A. pose proof (H b) as B. simpl in *. congruence.
Qed.
