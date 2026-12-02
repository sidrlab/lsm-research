From SURKVII Require Export MachineTrace.
From Stdlib Require Import Lia.
Import ListNotations.
Set Universe Polymorphism.

Definition dec_jump i j := 2 + 4 * pack i j.

Lemma divmod_instruction tag arg : tag < 4 ->
  (tag + 4 * arg) / 4 = arg /\ (tag + 4 * arg) mod 4 = tag.
Proof.
  intro H. rewrite (Nat.mul_comm 4 arg), Nat.div_add, Nat.mod_add by lia.
  rewrite Nat.div_small, Nat.mod_small by lia; lia.
Qed.

Lemma advance_dec_jump o e pc r i j : instruction e pc = dec_jump i j ->
  advance o e (pc,r) =
  match r i with
  | 0 => Some (j,r)
  | S k => Some (S pc,write_reg r i k)
  end.
Proof.
  intro E; unfold advance; rewrite E; unfold dec_jump.
  destruct (divmod_instruction 2 (pack i j) ltac:(lia)) as [Q R].
  now rewrite Q, R, pair_codec.
Qed.

Lemma unpack_pack n : let '(i,j) := unpack n in pack i j = n.
Proof.
  rewrite unpack_cantor. destruct (Cantor.of_nat n) as [x y] eqn:E; simpl.
  rewrite pack_cantor, <- E, Cantor.cancel_to_of; reflexivity.
Qed.

Lemma unpack_bound n i j : unpack n = (i,j) -> i <= n /\ j <= n.
Proof.
  intro E; pose proof (unpack_pack n) as P; rewrite E in P.
  rewrite <- P; split; [apply pack_left|apply pack_right].
Qed.

Lemma instruction_bound e i : instruction e i <= e.
Proof.
  revert e; induction i as [|i IH]; intros [|e]; try reflexivity.
  - simpl. destruct (unpack e) as [a r] eqn:E.
    pose proof (unpack_bound _ _ _ E); lia.
  - simpl. destruct (unpack e) as [a r] eqn:E.
    pose proof (unpack_bound _ _ _ E); specialize (IH r); lia.
Qed.

Lemma instruction_past_end e i : e <= i -> instruction e i = 0.
Proof.
  revert e; induction i as [|i IH]; intros [|e] L; try reflexivity; try lia.
  simpl. destruct (unpack e) as [a r] eqn:E. apply IH.
  pose proof (unpack_bound _ _ _ E); lia.
Qed.

Definition wrapped_pc e pc := 2 * Nat.min pc e.
Definition zero_test e := dec_jump 0 (2*e+2).

Definition wrapped_op e pc :=
  let op := instruction e pc in
  match op mod 4 with
  | 0 => zero_test e
  | 2 => let '(i,j) := unpack (op/4) in dec_jump i (wrapped_pc e j)
  | _ => op
  end.
Definition wrapper_ops e :=
  flat_map (fun pc => [wrapped_op e pc;
    dec_jump (S e) (if Nat.eqb (instruction e pc mod 4) 0
                    then S (2*pc) else 2*(S pc))]) (seq 0 (S e)).
Definition wrapper e := encode_program (wrapper_ops e).

Lemma nth_double {T : Type} (left right : nat -> T) d start len n :
  n < len ->
  nth (2*n) (flat_map (fun i => [left i; right i]) (seq start len)) d = left (start+n) /\
  nth (2*n+1) (flat_map (fun i => [left i; right i]) (seq start len)) d = right (start+n).
Proof.
  revert start len; induction n as [|n IH]; intros start [|len] H; try lia.
  - simpl; now rewrite Nat.add_0_r.
  - replace (2*S n) with (S (S (2*n))) by lia.
    replace (2*S n+1) with (S (S (2*n+1))) by lia.
    change (nth (2*n) (flat_map (fun i => [left i; right i]) (seq (S start) len)) d = left (start+S n) /\
      nth (2*n+1) (flat_map (fun i => [left i; right i]) (seq (S start) len)) d = right (start+S n)).
    replace (start+S n) with (S start+n) by lia. apply IH; lia.
Qed.
Lemma wrapper_at e pc : pc <= e ->
  instruction (wrapper e) (2*pc) = wrapped_op e pc /\
  instruction (wrapper e) (S (2*pc)) =
    dec_jump (S e) (if Nat.eqb (instruction e pc mod 4) 0
                    then S (2*pc) else 2*(S pc)).
Proof.
  intro H. unfold wrapper. rewrite !instruction_code.
  replace (S (2*pc)) with (2*pc+1) by lia. unfold wrapper_ops.
  replace (2*pc+1) with (S (2*pc)) at 2 by lia.
  exact (nth_double (wrapped_op e) (fun i => dec_jump (S e)
    (if Nat.eqb (instruction e i mod 4) 0 then S (2*i) else 2*(S i)))
    0 0 (S e) pc ltac:(lia)).
Qed.

Lemma wrapper_halt e : instruction (wrapper e) (2*e+2) = 0.
Proof.
  unfold wrapper; rewrite instruction_code. apply nth_overflow. unfold wrapper_ops.
  assert (L : forall len start, length (flat_map (fun pc =>
    [wrapped_op e pc; dec_jump (S e)
      (if Nat.eqb (instruction e pc mod 4) 0 then S (2*pc) else 2*(S pc))])
      (seq start len)) = 2*len).
  { induction len; [reflexivity|intros; simpl; rewrite IHlen; lia]. }
  rewrite L; lia.
Qed.

Definition wrap_state e (s : nat * regfile) : nat * regfile :=
  (wrapped_pc e (fst s), snd s).

Lemma write_reg_other r i v j : i <> j -> write_reg r i v j = r j.
Proof. intro H; unfold write_reg; now rewrite (proj2 (Nat.eqb_neq _ _) H). Qed.

Lemma wrap_preserves_step o e pc r s :
  r (S e) = 0 -> advance o e (pc,r) = Some s ->
  snd s (S e) = 0 /\
  (advance o (wrapper e) (wrap_state e (pc,r)) = Some (wrap_state e s) \/
  exists t, advance o (wrapper e) (wrap_state e (pc,r)) = Some t /\
       advance o (wrapper e) t = Some (wrap_state e s)).
Proof.
  intros Z E.
  assert (L : pc < e).
  { destruct (Nat.lt_ge_cases pc e); auto.
    unfold advance in E. rewrite instruction_past_end in E by lia; discriminate. }
  set (op := instruction e pc) in *.
  pose proof (instruction_bound e pc) as Op.
  change (op <= e) in Op.
  set (arg := op/4). destruct (unpack arg) as [i j] eqn:B.
  pose proof (unpack_bound _ _ _ B) as [I J].
  assert (Arg : arg <= e) by (unfold arg; pose proof (Nat.div_le_upper_bound op 4 e); lia).
  assert (P : wrapped_pc e pc = 2*pc) by (unfold wrapped_pc; rewrite Nat.min_l; lia).
  assert (N : wrapped_pc e (S pc) = 2*(S pc)) by (unfold wrapped_pc; rewrite Nat.min_l; lia).
  destruct (wrapper_at e pc ltac:(lia)) as [Even Odd].
  assert (Skip : forall r', r' (S e) = 0 -> op mod 4 <> 0 ->
    advance o (wrapper e) (S (2*pc),r') = Some (2*(S pc),r')).
  { intros r' Z' M. fold op in Odd. rewrite (proj2 (Nat.eqb_neq _ _) M) in Odd.
    rewrite (advance_dec_jump _ _ _ _ _ _ Odd), Z'; reflexivity. }
  unfold wrapped_op in Even; fold op in Even.
  unfold advance at 1 in E; fold op arg in E; rewrite B in E.
  destruct (op mod 4) as [|[|[|tag]]] eqn:M.
  - discriminate.
  - injection E as <-. assert (F : write_reg r arg (S (r arg)) (S e) = 0).
    { rewrite write_reg_other; [exact Z|lia]. }
    split; [exact F|right]. exists (S (2*pc),write_reg r arg (S (r arg))).
    split.
    + unfold wrap_state; cbn [fst snd].
      rewrite P. unfold advance. rewrite Even, M. fold arg; now rewrite B.
    + unfold wrap_state; cbn [fst snd].
      rewrite N. apply Skip; [exact F|congruence].
  - fold arg in Even. rewrite B in Even.
    destruct (r i) as [|x] eqn:R.
    + injection E as <-. split; [exact Z|left]. unfold wrap_state; cbn [fst snd]. rewrite P.
      now rewrite (advance_dec_jump _ _ _ _ _ _ Even), R.
    + injection E as <-. assert (F : write_reg r i x (S e) = 0).
      { rewrite write_reg_other; [exact Z|lia]. }
      split; [exact F|right]. exists (S (2*pc),write_reg r i x); split.
      * unfold wrap_state; cbn [fst snd]. rewrite P. now rewrite (advance_dec_jump _ _ _ _ _ _ Even), R.
      * unfold wrap_state; cbn [fst snd].
        rewrite N. apply Skip; [exact F|congruence].
  - injection E as <-. assert (F : write_reg r j (if o (r i) then 1 else 0) (S e) = 0).
    { rewrite write_reg_other; [exact Z|lia]. }
    split; [exact F|right]. exists (S (2*pc),write_reg r j (if o (r i) then 1 else 0)).
    split.
    + unfold wrap_state; cbn [fst snd].
      rewrite P. unfold advance. rewrite Even, M. fold arg; now rewrite B.
    + unfold wrap_state; cbn [fst snd].
      rewrite N. apply Skip; [exact F|congruence].
Qed.

Lemma wrap_halt_rule o e pc r : r (S e) = 0 -> advance o e (pc,r) = None ->
  ((exists t v, run_from t o (wrapper e) (wrap_state e (pc,r)) = Some v) <-> r 0 = 0).
Proof.
  intros Z E. set (p := Nat.min pc e).
  assert (I : instruction e p = instruction e pc).
  { unfold p. destruct (Nat.le_gt_cases pc e).
    - now rewrite Nat.min_l.
    - rewrite Nat.min_r by lia. rewrite !instruction_past_end by lia; reflexivity. }
  assert (M : instruction e pc mod 4 = 0).
  { unfold advance in E. destruct (unpack (instruction e pc / 4)).
    destruct (instruction e pc mod 4) as [|[|[|tag]]]; try reflexivity; try discriminate.
    destruct (r n); discriminate. }
  destruct (wrapper_at e p ltac:(unfold p; lia)) as [Even Odd].
  unfold wrapped_op, zero_test in Even; rewrite I, M in Even, Odd; simpl Nat.eqb in Odd.
  change ((exists t v, run_from t o (wrapper e) (2*p,r) = Some v) <-> r 0 = 0).
  destruct (r 0) as [|k] eqn:R.
  - split; auto. intros _. exists 2, 0. cbn [run_from].
    rewrite (advance_dec_jump _ _ _ _ _ _ Even), R. unfold advance.
    rewrite wrapper_halt. simpl; exact (f_equal (@Some nat) R).
  - assert (Loop : advance o (wrapper e) (S (2*p),write_reg r 0 k) =
        Some (S (2*p),write_reg r 0 k)).
    { rewrite (advance_dec_jump _ _ _ _ _ _ Odd), write_reg_other by lia. now rewrite Z. }
    assert (Never : forall t, run_from t o (wrapper e) (S (2*p),write_reg r 0 k) = None).
    { induction t; [reflexivity|]. cbn [run_from]; now rewrite Loop. }
    split; [intros [[|t] [v H]]|discriminate]; [discriminate|].
    cbn [run_from] in H. rewrite (advance_dec_jump _ _ _ _ _ _ Even), R, Never in H; discriminate.
Qed.

Lemma wrap_runs_forward o e t s : snd s (S e) = 0 ->
  run_from t o e s = Some 0 ->
  exists n v, run_from n o (wrapper e) (wrap_state e s) = Some v.
Proof.
  revert s; induction t as [|t IH]; intros [pc r] Z H; [discriminate|].
  cbn [run_from] in H; destruct (advance o e (pc,r)) as [s|] eqn:E.
  - destruct (wrap_preserves_step o e pc r s Z E) as [Z' [A|[u [A B]]]];
      destruct (IH s Z' H) as [n [v V]].
    + exists (S n),v; cbn [run_from]; now rewrite A.
    + exists (S (S n)),v; cbn [run_from]; now rewrite A, B.
  - apply (wrap_halt_rule o e pc r Z E). now injection H.
Qed.

Lemma wrap_runs_backward o e t s v : snd s (S e) = 0 ->
  run_from t o (wrapper e) (wrap_state e s) = Some v ->
  exists n, run_from n o e s = Some 0.
Proof.
  revert s v; induction t as [t IH] using (well_founded_induction Nat.lt_wf_0).
  intros [pc r] v Z H. destruct (advance o e (pc,r)) as [s|] eqn:E.
  - destruct (wrap_preserves_step o e pc r s Z E) as [Z' [A|[u [A B]]]].
    + destruct t as [|t]; [discriminate|]. cbn [run_from] in H; rewrite A in H.
      destruct (IH t ltac:(lia) s v Z' H) as [n N].
      exists (S n); cbn [run_from]; now rewrite E.
    + destruct t as [|[|t]]; try discriminate.
      * cbn [run_from] in H. rewrite A in H; discriminate.
      * cbn [run_from] in H; rewrite A, B in H.
        destruct (IH t ltac:(lia) s v Z' H) as [n N].
        exists (S n); cbn [run_from]; now rewrite E.
  - assert (R : r 0 = 0) by (apply (wrap_halt_rule o e pc r Z E); now exists t,v).
    exists 1; cbn [run_from]; rewrite E; cbn [snd]; now rewrite R.
Qed.

(* VII-XSH-09 *)
Lemma diagonal_wrapper : forall e, exists d, forall o x,
  (exists t, run t o e x = Some 0) <-> (exists t v, run t o d x = Some v).
Proof.
  intro e; exists (wrapper e); intros o x.
  assert (Z : snd (initial x) (S e) = 0) by reflexivity.
  assert (E : wrap_state e (initial x) = initial x) by reflexivity.
  unfold run; split.
  - intros [t T]. rewrite <- E. exact (wrap_runs_forward o e t (initial x) Z T).
  - intros [t [v V]]. apply (wrap_runs_backward o e t (initial x) v Z). now rewrite E.
Qed.

(* VII-XSH-10 *)
Theorem jump_strict_independent : JumpSeparation.
Proof.
  intros o [b [B [e E]]]. destruct (diagonal_wrapper e) as [d D].
  destruct (E d) as [t T]. specialize (D o d).
  destruct (b d) eqn:Bit; simpl in T.
  - apply B in Bit. apply D in Bit as [s S'].
    pose proof (fuel_monotone t (Nat.max t s) o e d 1 ltac:(lia) T) as R.
    pose proof (fuel_monotone s (Nat.max t s) o e d 0 ltac:(lia) S') as R'.
    congruence.
  - assert (H : jump o d) by (apply D; now exists t).
    apply B in H; congruence.
Qed.
