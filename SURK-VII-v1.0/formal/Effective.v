(* The seven original A02 types on the concrete machine. *)
From SURKVII Require Export FormulaFold.
From Stdlib Require Import Lia.
Import ListNotations.
Set Universe Polymorphism.

Definition old_atom (_ i:nat) := fcode (Var (oldidx i)).
(* VII-A02-02 *)
Lemma old_syntax_compiler h : seqcomputable h ->
  seqcomputable (fun n => subst (fun i => Var (oldidx i)) (h n)).
Proof.
  intro H; apply r_computes; eapply r_ext; [apply (r_fold_code _ unary_env (fun m=>syntax (old_atom m))
    (fun _=>0) (fun n=>fcode (h n)))|].
  - apply syntax_rules; unfold op2,old_atom,oldidx; cbn [fcode]; intros; basic_num.
  - basic_num.
  - apply (r_call_empty _ _ _ (fun n=>n) H); basic_num.
  - intro n; cbv beta; rewrite fold_code_valid; apply syntax_valid; reflexivity.
Qed.
Definition guarded (f:matrix) r k := if Nat.leb k r then f r k else Lit false.
Definition replacement (f:matrix) r i := match slot i with
  inl j=>Var j | inr k=>guarded f r k end.
Lemma guarded_rule {X} o (G:env X) f r k : effective_matrix f -> R o G r -> R o G k ->
  R o G (fun w=>fcode (guarded f (r w) (k w))).
Proof.
  intros F R' K; eapply r_ext; [apply (r_call_empty o G _ (fun w=>pack (r w) (k w)) F); basic_num|].
  intro w; cbv beta; rewrite pair_codec; unfold guarded; now destruct (Nat.leb _ _).
Qed.
Lemma replace_rules o f : effective_matrix f ->
  alg_rules o (fun r=>syntax (fun i=>fcode (replacement f r i))).
Proof.
  intro F; apply syntax_rules; unfold op2; intros X G r i R' I.
  eapply r_ext; [apply (r_eqcase o G (fun w=>i w mod 2) (fun _=>0)
    (fun w=>2+5*(i w/2)) (fun w=>fcode (guarded f (r w) (i w/2)))); try basic_num;
    apply guarded_rule; try exact F; basic_num|].
  intro w; cbv beta; unfold replacement; rewrite slot_mod; now destruct (Nat.eqb _ 0).
Qed.
Lemma subst_agrees s t p : (forall i, In i (vars p) -> s i=t i) -> subst s p=subst t p.
Proof.
  induction p; cbn [subst vars]; intro H; try reflexivity.
  - apply H; simpl; auto.
  - f_equal; auto.
  - f_equal; [apply IHp1|apply IHp2]; intros; apply H; auto using in_or_app.
  - f_equal; [apply IHp1|apply IHp2]; intros; apply H; auto using in_or_app.
Qed.
Lemma guard_on_formula f m p : subst (replacement f (schedule m p)) p=replace_new (f (schedule m p)) p.
Proof.
  unfold replace_new; apply subst_agrees; intros i I; unfold replacement; destruct (slot i) as [j|k] eqn:E; auto.
  unfold guarded; rewrite (proj2 (Nat.leb_le _ _)); auto. apply (proj2 (schedule_bounds m p)).
  unfold newvars; apply in_flat_map; exists i; rewrite E; simpl; auto.
Qed.

(* VII-A02-01 *)
Lemma simulation_compiler f h : effective_matrix f -> seqcomputable h -> seqcomputable (simulate f h).
Proof.
  intros F H. set (o:=empty_oracle).
  assert (Z:R o unary_env (fun n=>fcode (h n))) by (apply (r_call_empty o _ _ (fun n=>n) H); basic_num).
  assert (Row:R o unary_env (fun n=>schedule n (h n))).
  { eapply r_ext; [apply (r_fold_code o unary_env width (fun n=>n) (fun n=>fcode (h n)));
      [apply width_rules|basic_num|exact Z]|]. intro n; cbv beta; now rewrite fold_code_valid,width_valid. }
  apply r_computes; eapply r_ext; [apply (r_fold_code o unary_env
    (fun r=>syntax (fun i=>fcode (replacement f r i))) (fun n=>schedule n (h n)) (fun n=>fcode (h n)));
    [now apply replace_rules|exact Row|exact Z]|].
  intro n; cbv beta; rewrite fold_code_valid,(syntax_valid _ _ _ (fun i=>eq_refl)),guard_on_formula; reflexivity.
Qed.
(* VII-A02-03 *)
Theorem t10_effective {W} (a q : Obs W) f :
  good a q f -> effective_matrix f -> agrees_level effectiveS a (tagged a q).
Proof.
  intros G F P; split; intros [h [H E]].
  - exists (fun n=>subst (fun i=>Var (oldidx i)) (h n)); split; [now apply old_syntax_compiler|].
    intro w; destruct (E w) as [N T]; exists N; intros n L; rewrite eval_old; auto.
  - exists (simulate f h); split; [now apply simulation_compiler|].
    intro w; destruct (E w) as [N T]; destruct (t07_stage a q f h G w) as [M B].
    exists (Nat.max N M); intros n L; rewrite B by lia; apply T; lia.
Qed.

Definition on_singleton w := Alg 0 1 (fun i=>if Nat.eqb w i then 1 else 0)
  (fun a=>if Nat.eqb a 0 then 1 else 0) (fun a b=>if Nat.eqb a 0 then 0 else b)
  (fun a b=>if Nat.eqb a 0 then b else 1).
Lemma eval_rules o : alg_rules o on_singleton.
Proof. constructor; unfold op1,op2,op3; cbn [on_singleton az au av an ac ad]; intros; basic_num. Qed.
Lemma on_singleton_correct w p : interpret (on_singleton w) p=bitnum (ev p (singletonObs w)).
Proof.
  induction p; cbn [interpret on_singleton az au av an ac ad ev]; rewrite ?IHp,?IHp1,?IHp2.
  - now destruct b.
  - reflexivity.
  - now destruct (ev p (singletonObs w)).
  - now destruct (ev p1 (singletonObs w)).
  - now destruct (ev p1 (singletonObs w)).
Qed.
Definition add_literal (z:nat->nat->bool) n i acc := 5+5*pack (if z n i then 2+5*i else 0) acc.
Definition singleton_code z n := foldn (fun acc k (_:unit)=>add_literal z n (n-k) acc) tt 0 (S n).
Lemma singleton_code_exact z n : singleton_code z n=fcode (singleton_formula z n).
Proof.
  assert (A:forall k,k<=S n ->
    foldn (fun acc i (_:unit)=>add_literal z n (n-i) acc) tt 0 k =
    fcode (fold_right (fun i p=>Dis (if z n i then Var i else Lit false) p) (Lit false) (seq (S n-k) k))).
  { induction k; intro L; [reflexivity|]. cbn [foldn seq fold_right]; rewrite IHk by lia.
    unfold add_literal; replace (S n-S k) with (n-k) by lia.
    replace (S (n-k)) with (S n-k) by lia. cbn [fcode]; now destruct (z n (n-k)). }
  specialize (A (S n) (Nat.le_refl _)); now rewrite Nat.sub_diag in A.
Qed.
Lemma singleton_generator z : computes empty_oracle (zcode z) -> seqcomputable (singleton_formula z).
Proof.
  intro Z; apply r_computes. pose (step:=fun acc k n=>add_literal z n (n-k) acc).
  eapply r_ext; [apply (r_fold empty_oracle unary_env (fun n=>S n) (fun _=>0) step); [basic_num|basic_num|]|].
  - unfold step,add_literal; apply r_add; [basic_num|apply r_mul; [basic_num|apply r_pack; [|basic_num]]].
    eapply r_ext; [apply (r_eqcase _ _ (fun v:nat*(nat*nat)=>bitnum (z (snd (snd v)) (snd (snd v)-fst (snd v))))
      (fun _=>0) (fun _=>0) (fun v=>2+5*(snd (snd v)-fst (snd v)))); try basic_num;
      apply r_z; [exact Z|basic_num|basic_num]|].
    intro v; cbv beta; now destruct (z _ _).
  - intro n; transitivity (singleton_code z n); [|apply singleton_code_exact].
    unfold singleton_code; cbv beta; generalize (S n) as k; intro k; induction k; [reflexivity|].
    cbn [foldn]; rewrite IHk; reflexivity.
Qed.

(* VII-A02-04 *)
Theorem t11_singletons P : LocalQ singletonObs P /\ (effectiveS singletonObs P <-> limit_num P).
Proof.
  split; [apply singleton_local|]; split.
  - intros [h [H E]]; exists (fun n x=>ev (h n) (singletonObs x)); split; [|exact E].
    apply (packed_output _ (fun n x=>bitnum (ev (h n) (singletonObs x)))).
    eapply r_ext; [apply (r_fold_code _ unary_env on_singleton rightn (fun i=>fcode (h (leftn i))));
      [apply eval_rules|basic_num|apply (r_call_empty _ _ _ leftn H); basic_num]|].
    intro i; cbv beta; now rewrite fold_code_valid,on_singleton_correct.
  - intros [z [Z H]]; exists (singleton_formula z); split; [now apply singleton_generator|now apply singleton_limits].
Qed.
(* VII-A02-05 *)
Theorem c10_conditional : DecProp -> ShoenfieldLimit -> JumpSeparation ->
  (effectiveS singletonObs haltset /\ ~ relative_decides empty_oracle haltset) /\
  (LocalQ singletonObs jump2 /\ ~ effectiveS singletonObs jump2).
Proof.
  intros D S' J; split; split.
  - apply (proj2 (proj2 (t11_singletons haltset))), (proj2 (S' haltset)), (haltset_reduces_self D).
  - now apply haltset_not_decidable.
  - apply singleton_local.
  - intro H; apply (jump2_not_reduces J), (proj1 (S' jump2)), (proj1 (proj2 (t11_singletons jump2))), H.
Qed.
(* VII-A02-06 *)
Theorem t11_shoenfield_conditional P : ShoenfieldLimit -> (effectiveS singletonObs P <-> reduces P haltset).
Proof. intro S'; rewrite (proj2 (t11_singletons P)); apply S'. Qed.
(* VII-A02-07 *)
Theorem c10_no_computable_modulus : JumpSeparation ->
  forall (z : nat -> nat -> bool) (m : nat -> nat),
  computes empty_oracle (fun i => let '(n,e) := unpack i in bitnum (z n e)) ->
  computes empty_oracle m ->
  ~ (forall e n, m e <= n -> (z n e = true <-> haltset e)).
Proof.
  intros J z m Z M H; apply (haltset_not_decidable J); exists (fun e=>z (m e) e); split.
  - intro e; apply H; lia.
  - apply r_computes,r_z; [exact Z|apply (r_call_empty _ _ _ (fun e=>e) M); basic_num|basic_num].
Qed.
