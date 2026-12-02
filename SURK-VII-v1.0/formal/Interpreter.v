(* One bounded interpreter for variable fuel, index,
   input and a computable numerical oracle callback. *)
From SURKVII Require Export Arithmetic Machine.
From Stdlib Require Import Lia.
Set Universe Polymorphism.

Lemma r_iter {X} o (G:env X) n a (h:nat->nat) :
  R o G n -> R o G a -> (forall Y (K:env Y) f, R o K f -> R o K (fun y=>h (f y))) ->
  R o G (fun x=>Nat.iter (n x) h (a x)).
Proof.
  intros N A H; pose (step:=fun v (_:nat) (_:X)=>h v).
  eapply r_ext; [apply (r_fold o G n a step N A); apply H; exact (r_var o (loop_env G) 0)|].
  intro x; cbv beta; induction (n x) as [|k IH]; [reflexivity|]. cbn [foldn]; rewrite IH; reflexivity.
Qed.
Definition fetch tab j := leftn (Nat.iter j rightn tab).
Lemma r_fetch {X} o (G:env X) t j : R o G t -> R o G j -> R o G (fun x=>fetch (t x) (j x)).
Proof. intros T J; unfold fetch; apply r_left,r_iter; auto using r_right. Qed.
Fixpoint table (n:nat) (f:nat->nat) := match n with
  0=>0 | S k=>pack (f k) (table k f) end.
Lemma fetch_head a t : fetch (pack a t) 0=a.
Proof. apply left_pack. Qed.
Lemma fetch_tail a t j : fetch (pack a t) (S j)=fetch t j.
Proof. unfold fetch; rewrite Nat.iter_succ_r,right_pack; auto. Qed.
Lemma fetch_table n f j : j<n -> fetch (table n f) (n-S j)=f j.
Proof.
  induction n as [|k IH]; intro L; [lia|]. cbn [table].
  destruct (Nat.eq_dec k j) as [->|D].
  - rewrite Nat.sub_diag; apply fetch_head.
  - replace (S k-S j) with (S (k-S j)) by lia. rewrite fetch_tail; apply IH; lia.
Qed.
Lemma in_loop {X} o (G:env X) (f:nat*X->nat) : R o (one_env G) f ->
  R o (loop_env G) (fun v=>f (fst (snd v),snd (snd v))).
Proof. apply (r_adapt o _ _ f _ S); intros [|j] y; reflexivity. Qed.
Lemma with_arg {X} o (G:env X) (f:nat*X->nat) a :
  R o (one_env G) f -> R o G a -> R o G (fun x=>f (a x,x)).
Proof.
  intros H A d loc L. destruct (A d loc L) as [ca T].
  destruct (H (S d) _ (bind_bound d loc L)) as [c C].
  exists (Cat ca (Cat c (take_value d (S d)))); intros x r E.
  destruct (T x r E) as [u [U [I F]]].
  destruct (C (a x,x) u ltac:(intros [|j]; [exact I|cbn [bind_addr one_env snd]; now rewrite F,E by auto])) as [s [V [J K]]].
  destruct (take_ok o s d (S d) ltac:(lia)) as [l [W [B M]]].
  exists l; split; [eauto using xcat|]. split; [congruence|]. intros j J'; now rewrite M,K,F by lia.
Qed.
Lemma r_table {X} o (G:env X) n (f:nat*X->nat) :
  R o G n -> R o (one_env G) f -> R o G (fun x=>table (n x) (fun i=>f(i,x))).
Proof.
  intros N F; pose (step:=fun a i (x:X)=>pack (f (i,x)) a).
  eapply r_ext; [apply (r_fold o G n (fun _=>0) step N (r_const _ _ _)); apply r_pack;
    [now apply in_loop|exact (r_var o (loop_env G) 0)]|].
  intro x; cbv beta; unfold step; induction (n x); cbn [foldn table]; congruence.
Qed.

Definition prog_tail p := rightn (Nat.pred p).
Definition prog_head p := leftn (Nat.pred p).
Lemma fetch_instruction p pc : instruction p pc=prog_head (Nat.iter pc prog_tail p).
Proof.
  revert p; induction pc; intros [|p]; try reflexivity.
  - rewrite Nat.iter_succ_r, <- IHpc; change (0=instruction 0 pc); destruct pc; reflexivity.
  - rewrite Nat.iter_succ_r, <- IHpc; cbn [instruction]; unfold prog_tail,rightn; cbn [Nat.pred]; now destruct (unpack p).
Qed.
Lemma r_instr {X} o (G:env X) e pc : R o G e -> R o G pc -> R o G (fun x=>instruction (e x) (pc x)).
Proof.
  intros E P; eapply r_ext; [apply (r_left o G (fun x=>Nat.pred (Nat.iter (pc x) prog_tail (e x))));
    apply r_pred,r_iter; auto; intros; unfold prog_tail; basic_num|].
  intro x; symmetry; apply fetch_instruction.
Qed.

Definition reg_at e v i := fetch v (e-i).
Definition make_regs e (f:nat->nat) := table (S e) f.
Lemma reg_at_make e f i : i<=e -> reg_at e (make_regs e f) i=f i.
Proof.
  intro L; unfold reg_at,make_regs; replace (e-i) with (S e-S i) by lia.
  apply fetch_table; lia.
Qed.
Definition set_at e v i z := make_regs e (fun j=>if Nat.eqb i j then z else reg_at e v j).
Definition busy pc v := pack 0 (pack pc v).
Definition done y := pack (S y) 0.
Definition start_state e x := busy 0 (make_regs e (fun i=>if Nat.eqb i 0 then x else 0)).
Definition transition (q:nat->nat) e st :=
  let pc:=leftn (rightn st) in let v:=rightn (rightn st) in
  let op:=instruction e pc in let tag:=op mod 4 in let arg:=op/4 in
  let i:=leftn arg in let j:=rightn arg in
  if Nat.eqb (leftn st) 0 then
    if Nat.eqb tag 0 then done (reg_at e v 0)
    else if Nat.eqb tag 1 then busy (S pc) (set_at e v arg (S (reg_at e v arg)))
    else if Nat.eqb tag 2 then
      if Nat.eqb (reg_at e v i) 0 then busy j v else busy (S pc) (set_at e v i (Nat.pred (reg_at e v i)))
    else busy (S pc) (set_at e v j (q (reg_at e v i)))
  else st.
Definition bounded q t e x := leftn (Nat.iter t (transition q e) (start_state e x)).
Definition outcome (v:option nat) := match v with None=>0 | Some y=>S y end.
Definition memory_matches e v (r:regfile) := forall i, i<=e -> reg_at e v i=r i.
Lemma set_matches e v r i z : memory_matches e v r ->
  memory_matches e (set_at e v i z) (write_reg r i z).
Proof.
  intros M j J; unfold set_at,write_reg; rewrite reg_at_make by auto.
  destruct (Nat.eqb i j); auto.
Qed.
Lemma tick_busy o e pc v r : memory_matches e v r ->
  match advance o e (pc,r) with
  | None => transition (fun i=>bitnum (o i)) e (busy pc v)=done (r 0)
  | Some (pc',r') => exists v', transition (fun i=>bitnum (o i)) e (busy pc v)=busy pc' v' /\ memory_matches e v' r'
  end.
Proof.
  intro M; unfold advance,transition,busy; repeat rewrite ?left_pack,?right_pack.
  set (op:=instruction e pc); set (a:=op/4).
  assert (Aa:a<=e) by (unfold a; pose proof (instruction_bound e pc); fold op in H; pose proof (Nat.div_mod op 4 ltac:(lia)); lia).
  destruct (unpack a) as [i j] eqn:U. pose proof (unpack_bound _ _ _ U) as [I J].
  unfold leftn,rightn; rewrite U; cbn [fst snd].
  rewrite (M 0 ltac:(lia)),(M a Aa),(M i ltac:(lia)).
  destruct (op mod 4) as [|[|[|k]]]; try reflexivity.
  - eexists; split; [reflexivity|now apply set_matches].
  - destruct (r i); eexists; split; try reflexivity; auto using set_matches.
  - eexists; split; [reflexivity|now apply set_matches].
Qed.
Lemma done_fixed q e y : transition q e (done y)=done y.
Proof. unfold transition,done; rewrite left_pack; reflexivity. Qed.
Lemma done_iter q e t y : Nat.iter t (transition q e) (done y)=done y.
Proof. induction t; auto; change (transition q e (Nat.iter t (transition q e) (done y))=done y); now rewrite IHt,done_fixed. Qed.
Lemma bounded_correct o t e x : bounded (fun i=>bitnum (o i)) t e x=outcome (run t o e x).
Proof.
  assert (F:forall pc v r, memory_matches e v r ->
    leftn (Nat.iter t (transition (fun i=>bitnum (o i)) e) (busy pc v))=outcome (run_from t o e (pc,r))).
  { induction t as [|t IH]; intros pc v r M.
    - unfold busy; apply left_pack.
    - rewrite Nat.iter_succ_r. cbn [run_from]. pose proof (tick_busy o e pc v r M) as T.
      destruct (advance o e (pc,r)) as [[p s]|].
      + destruct T as [w [-> W]]; now apply IH.
      + rewrite T,done_iter; unfold done; apply left_pack. }
  apply F. intros i I; rewrite reg_at_make by auto; reflexivity.
Qed.

Lemma r_reg {X} o (G:env X) e v i : R o G e -> R o G v -> R o G i ->
 R o G (fun x=>reg_at (e x) (v x) (i x)).
Proof. intros; unfold reg_at; apply r_fetch; [assumption|basic_num]. Qed.
Lemma r_set {X} o (G:env X) e v i z : R o G e -> R o G v -> R o G i -> R o G z ->
 R o G (fun x=>set_at (e x) (v x) (i x) (z x)).
Proof.
  intros E V I Z; unfold set_at,make_regs.
  apply (r_table o G _ (fun p=> if Nat.eqb (i (snd p)) (fst p) then z (snd p)
      else reg_at (e (snd p)) (v (snd p)) (fst p))).
  - basic_num.
  - apply r_eqcase; [basic_num|basic_num|basic_num|apply r_reg; basic_num].
Qed.
Lemma r_start {X} o (G:env X) e u : R o G e -> R o G u -> R o G (fun x=>start_state (e x) (u x)).
Proof.
  intros E U; unfold start_state,busy,make_regs; apply r_pack; [basic_num|apply r_pack; [basic_num|]].
  apply (r_table o G _ (fun p=>if Nat.eqb (fst p) 0 then u (snd p) else 0)); basic_num.
Qed.
Lemma r_busy {X} o (G:env X) p v : R o G p -> R o G v -> R o G (fun x=>busy (p x) (v x)).
Proof. intros; unfold busy; basic_num. Qed.
Lemma r_done {X} o (G:env X) z : R o G z -> R o G (fun x=>done (z x)).
Proof. intros; unfold done; basic_num. Qed.
Lemma r_transition {X} o (G:env X) (q:nat*X->nat) e st :
  R o (one_env G) q -> R o G e -> R o G st ->
  R o G (fun x=>transition (fun j=>q(j,x)) (e x) (st x)).
Proof.
  intros Q E T; unfold transition.
  set (pc:=fun x=>leftn (rightn (st x))).
  set (v:=fun x=>rightn (rightn (st x))).
  set (op:=fun x=>instruction (e x) (pc x)).
  set (tag:=fun x=>op x mod 4); set (arg:=fun x=>op x/4).
  assert (P:R o G pc) by (unfold pc; basic_num).
  assert (V:R o G v) by (unfold v; basic_num).
  assert (O:R o G op) by (unfold op; now apply r_instr).
  assert (A:R o G arg) by (unfold arg; basic_num).
  assert (B:R o G tag) by (unfold tag; basic_num).
  apply r_eqcase; [basic_num|basic_num| |basic_num].
  apply r_eqcase; [basic_num|basic_num|apply r_done,r_reg; basic_num|].
  apply r_eqcase; [basic_num|basic_num| |].
  - apply r_busy; [basic_num|apply r_set; [basic_num|basic_num|basic_num|apply r_succ,r_reg; basic_num]].
  - apply r_eqcase; [basic_num|basic_num| |].
    + apply r_eqcase; [apply r_reg; basic_num|basic_num|apply r_busy; basic_num|].
      apply r_busy; [basic_num|apply r_set; [basic_num|basic_num|basic_num|apply r_pred,r_reg; basic_num]].
    + apply r_busy; [basic_num|apply r_set; [basic_num|basic_num|basic_num|]].
      apply with_arg; [exact Q|apply r_reg; basic_num].
Qed.
Lemma lift_callback {X} o (G:env X) (q:nat*X->nat) : R o (one_env G) q ->
  R o (one_env (loop_env G)) (fun p=>q(fst p,snd (snd (snd p)))).
Proof.
  apply (r_adapt o _ _ q _ (fun j=>match j with 0=>0 | S k=>S (S (S k)) end)).
  intros [|j] y; reflexivity.
Qed.
Lemma r_bounded {X} o (G:env X) (q:nat*X->nat) t e u :
  R o (one_env G) q -> R o G t -> R o G e -> R o G u ->
  R o G (fun x=>bounded (fun j=>q(j,x)) (t x) (e x) (u x)).
Proof.
  intros Q T E U; unfold bounded; apply r_left.
  pose (step:=fun v (_:nat) (x:X)=>transition (fun j=>q(j,x)) (e x) v).
  eapply r_ext; [apply (r_fold o G t (fun x=>start_state (e x) (u x)) step T (r_start _ _ _ _ E U))|].
  - unfold step; apply (r_transition o _ (fun p=>q(fst p,snd (snd (snd p))))); [now apply lift_callback|basic_num|basic_num].
  - intro x; cbv beta; induction (t x) as [|n IH]; [reflexivity|]. cbn [foldn]; rewrite IH; reflexivity.
Qed.

(* A semantic index becomes a callable function even inside another oracle
   environment: explicitly simulate the callee with its specified oracle. *)
Lemma r_call_virtual {X} o (G:env X) (v:stream) g a :
  R o (one_env (one_env G)) (fun p=>bitnum (v (fst p))) ->
  computes v g -> R o G a -> R o G (fun x=>g(a x)).
Proof.
  intros Q [e E] A.
  pose (b:=fun p:nat*X=>bounded (fun j=>bitnum (v j)) (fst p) e (a (snd p))).
  assert (B:R o (one_env G) b).
  { unfold b; apply (r_bounded o _ (fun p=>bitnum (v (fst p)))); first [exact Q|basic_num]. }
  apply (r_until o G (fun p=>if Nat.eqb (b p) 0 then 1 else 0) (fun p=>Nat.pred (b p))).
  - basic_num.
  - basic_num.
  - intro x; destruct (E (a x)) as [k H]; exists k; unfold b.
    cbn [fst snd]; now rewrite bounded_correct,H.
  - intros x k H; unfold b in *; cbn [fst snd] in *.
    rewrite bounded_correct in *; destruct (run k v e (a x)) as [y|] eqn:Y; [|discriminate].
    destruct (E (a x)) as [s F].
    pose proof (fuel_monotone k (Nat.max k s) _ _ _ _ ltac:(lia) Y).
    pose proof (fuel_monotone s (Nat.max k s) _ _ _ _ ltac:(lia) F). cbn; congruence.
Qed.
Lemma r_call_empty {X} o (G:env X) g a :
  computes empty_oracle g -> R o G a -> R o G (fun x=>g(a x)).
Proof. apply (r_call_virtual o G empty_oracle); exact (r_const o (one_env (one_env G)) 0). Qed.
Lemma r_call_same {X} o (G:env X) g a :
  computes o g -> R o G a -> R o G (fun x=>g(a x)).
Proof. apply (r_call_virtual o G o); apply r_ask; basic_num. Qed.
Theorem computes_compose o f g :
  computes o f -> computes o g -> computes o (fun x=>g(f x)).
Proof.
  intros F H; apply r_computes,r_call_same; [exact H|].
  apply (r_call_same o unary_env f (fun x=>x) F); basic_num.
Qed.
Theorem ordinary_bounded_index : computes empty_oracle (fun p=>
  outcome (run (leftn p) empty_oracle (leftn (rightn p)) (rightn (rightn p)))).
Proof.
  apply r_computes; eapply r_ext.
  - apply (r_bounded empty_oracle unary_env (fun _=>0) leftn (fun p=>leftn (rightn p))
       (fun p=>rightn (rightn p))); basic_num.
  - intro p; exact (bounded_correct empty_oracle _ _ _).
Qed.

Definition zcode (z:nat->nat->bool) i := let '(s,x):=unpack i in bitnum (z s x).
Lemma r_z {X} o (G:env X) z s x : computes empty_oracle (zcode z) ->
  R o G s -> R o G x -> R o G (fun v=>bitnum (z (s v) (x v))).
Proof.
  intros Z S' X'; eapply r_ext; [apply (r_call_empty o G (zcode z) (fun v=>pack (s v) (x v)) Z); basic_num|].
  intro v; unfold zcode; now rewrite pair_codec.
Qed.
Lemma packed_output o (f:nat->nat->nat) : R o unary_env (fun i=>f (leftn i) (rightn i)) ->
  computes o (fun i=>let '(n,x):=unpack i in f n x).
Proof.
  intro H; apply r_computes; eapply r_ext; [exact H|]. intro i; unfold leftn,rightn; now destruct (unpack i).
Qed.
