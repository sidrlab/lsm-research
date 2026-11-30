(* Certificates compile to Blocks.cmd and preserve the caller's frame. *)
From SURKVII Require Export Blocks.
From Stdlib Require Import Lia.
Set Universe Polymorphism.

Definition frame (d:nat) (r s:regfile) := forall j, j<d -> s j=r j.
Definition clear i := Loop i Skip.
Lemma clear_ok o r i : exists s, exec o (clear i) r s /\ s i=0 /\
  forall j, i<>j -> s j=r j.
Proof.
  remember (r i) as n eqn:E. revert r E; induction n; intros r E.
  - exists r; repeat split; auto. apply xdone; auto.
  - destruct (IHn (write_reg r i n) (eq_sym (write_same _ _ _))) as [s [C [V F]]].
    exists s; split; [eapply xagain; [symmetry; exact E|constructor|exact C]|].
    split; auto. intros j N; rewrite F,write_reg_other by auto; auto.
Qed.
Definition move i j := Loop i (Inc j).
Lemma move_ok o r i j : i<>j -> exists s, exec o (move i j) r s /\
  s i=0 /\ s j=r j+r i /\ forall k, i<>k -> j<>k -> s k=r k.
Proof.
  intro D; remember (r i) as n eqn:E; revert r E; induction n; intros r E.
  - exists r; split; [apply xdone; auto|]; intuition lia.
  - set (u := write_reg r i n).
    set (v := write_reg u j (S (u j))).
    assert (I : v i=n) by (unfold v,u; rewrite write_reg_other,write_same by congruence; auto).
    destruct (IHn v (eq_sym I)) as [s [C [A [B F]]]].
    exists s; split.
    + eapply xagain; [exact (eq_sym E)|constructor|exact C].
    + split; auto; split.
      * rewrite B; unfold v,u; rewrite write_same,write_reg_other by congruence; lia.
      * intros k U V; rewrite F by auto; unfold v,u; now rewrite !write_reg_other by auto.
Qed.

(* Copy a live register using one fresh auxiliary and restore the source. *)
Definition duplicate i j k := Cat (clear j) (Cat (clear k)
  (Cat (Loop i (Cat (Inc j) (Inc k))) (move k i))).
Lemma scatter_ok o r i j k : i<>j -> i<>k -> j<>k ->
  exists s, exec o (Loop i (Cat (Inc j) (Inc k))) r s /\
    s i=0 /\ s j=r j+r i /\ s k=r k+r i /\
    forall h, i<>h -> j<>h -> k<>h -> s h=r h.
Proof.
  intros IJ IK JK; remember (r i) as n eqn:E; revert r E; induction n; intros r E.
  - exists r; split; [apply xdone; auto|]; intuition lia.
  - set (u := write_reg r i n). set (v := write_reg u j (S (u j))).
    set (w := write_reg v k (S (v k))).
    assert (I : w i=n) by (unfold w,v,u; rewrite !write_reg_other,write_same by congruence; auto).
    destruct (IHn w (eq_sym I)) as [s [C [A [B [K F]]]]].
    exists s; split.
    + eapply xagain; [exact (eq_sym E)|eapply xcat; constructor|exact C].
    + split; auto; split; [rewrite B|split; [rewrite K|]].
      * unfold w,v,u; rewrite write_reg_other,write_same,write_reg_other by congruence; lia.
      * unfold w,v,u; rewrite write_same,!write_reg_other by congruence; lia.
      * intros h ? ? ?; rewrite F by auto; unfold w,v,u; now rewrite !write_reg_other by auto.
Qed.
Lemma duplicate_ok o r i j k : i<>j -> i<>k -> j<>k ->
  exists s, exec o (duplicate i j k) r s /\ s j=r i /\
    forall h, j<>h -> k<>h -> s h=r h.
Proof.
  intros IJ IK JK.
  destruct (clear_ok o r j) as [u [U [J FU]]].
  destruct (clear_ok o u k) as [v [V [K FV]]].
  destruct (scatter_ok o v i j k IJ IK JK) as [w [W [I [WJ [WK FW]]]]].
  destruct (move_ok o w k i ltac:(congruence)) as [s [S' [_ [SI FS]]]].
  exists s; split; [unfold duplicate; eauto using xcat|]. split.
  - rewrite FS,WJ,FV,J,FV,FU by congruence; lia.
  - intros h JH KH; destruct (Nat.eq_dec i h) as [<-|IH].
    + rewrite SI,I,WK,K,FV,FU by congruence; lia.
    + rewrite FS,FW,FV,FU by auto; auto.
Qed.

Definition repeat_cmd n c := Nat.iter n (Cat c) Skip.
Lemma literal_ok o r i n : exists s, exec o (Cat (clear i) (repeat_cmd n (Inc i))) r s /\
  s i=n /\ forall j, i<>j -> s j=r j.
Proof.
  assert (A : forall m u, exists s, exec o (repeat_cmd m (Inc i)) u s /\ s i=u i+m /\
      forall j, i<>j -> s j=u j).
  { induction m; intro u.
    - exists u; split; [constructor|]; intuition lia.
    - destruct (IHm (write_reg u i (S (u i)))) as [s [H [I F]]].
      exists s; split; [eapply xcat; [constructor|exact H]|].
      rewrite write_same in I; split; [lia|]. intros j N; now rewrite F,write_reg_other by auto. }
  destruct (clear_ok o r i) as [u [U [I F]]]; destruct (A n u) as [s [S' [N G]]].
  exists s; split; [eauto using xcat|]; split; [lia|]; intros j D; now rewrite G,F by auto.
Qed.

(* G j is the value of free variable j on mathematical input x. The
   layout chooses a physical-independent logical register for that variable. *)
Definition env (X:Type) := nat -> X -> nat.
Definition R {X} (o:stream) (G:env X) (f:X->nat) :=
  forall d (a:nat->nat), (forall j, a j<d) -> exists c,
    forall x r, (forall j, r (a j)=G j x) ->
    exists s, exec o c r s /\ s d=f x /\ frame d r s.
Lemma r_var {X} o (G:env X) j : R o G (G j).
Proof.
  intros d a L; exists (duplicate (a j) d (S d)); intros x r E.
  destruct (duplicate_ok o r (a j) d (S d) ltac:(pose proof (L j); lia)
    ltac:(pose proof (L j); lia) ltac:(lia)) as [s [H [V F]]].
  exists s; split; auto; split; [now rewrite V,E|intros k K; apply F; lia].
Qed.
Lemma r_const {X} o (G:env X) n : R o G (fun _ => n).
Proof.
  intros d a L; exists (Cat (clear d) (repeat_cmd n (Inc d))); intros x r _.
  destruct (literal_ok o r d n) as [s [H [V F]]]; exists s; split; auto; split; auto.
  intros k K; apply F; lia.
Qed.
Lemma r_succ {X} o (G:env X) f : R o G f -> R o G (fun x=>S (f x)).
Proof.
  intros H d a L; destruct (H d a L) as [c C]; exists (Cat c (Inc d)); intros x r E.
  destruct (C x r E) as [s [V [D F]]]; eexists; split; [eapply xcat; [exact V|constructor]|].
  rewrite write_same,D; split; auto. intros k K; rewrite write_reg_other by lia; auto.
Qed.
Lemma r_ask {X} o (G:env X) f : R o G f -> R o G (fun x=>bitnum (o (f x))).
Proof.
  intros H d a L; destruct (H d a L) as [c C]; exists (Cat c (Ask d d)); intros x r E.
  destruct (C x r E) as [s [V [D F]]]; eexists; split; [eapply xcat; [exact V|constructor]|].
  rewrite write_same,D; split; auto. intros k K; rewrite write_reg_other by lia; auto.
Qed.
Lemma r_if {X} o (G:env X) t f g : R o G t -> R o G f -> R o G g ->
  R o G (fun x=> if Nat.eqb (t x) 0 then f x else g x).
Proof.
  intros H A B d a L; destruct (H d a L) as [c C]; destruct (A d a L) as [b Z];
    destruct (B d a L) as [h P]; exists (Cat c (Case d b h)); intros x r E.
  destruct (C x r E) as [s [V [D F]]]; destruct (t x) as [|n] eqn:N.
  - destruct (Z x s ltac:(intro j; now rewrite F,E by auto)) as [s' [W [Y F']]].
    exists s'; split; [eapply xcat; [exact V|eapply xzero; eauto]|].
    split; auto. intros j J; now rewrite F',F by auto.
  - destruct (P x (write_reg s d n) ltac:(intro j; rewrite write_reg_other,F,E by (auto; pose proof (L j); lia); auto))
       as [s' [W [Y F']]]. exists s'; split; [eapply xcat; [exact V|eapply xpos; eauto]|].
    split; auto. intros j J; now rewrite F',write_reg_other,F by (auto; lia).
Qed.
Lemma r_ext {X} o (G:env X) f g : R o G f -> (forall x, f x=g x) -> R o G g.
Proof.
  intros H E d a L; destruct (H d a L) as [c C]; exists c; intros x r A; rewrite <- E; auto.
Qed.
Lemma r_adapt {X Y} o (G:env X) (K:env Y) f (p:Y->X) (ix:nat->nat) :
  (forall j y, K (ix j) y=G j (p y)) -> R o G f -> R o K (fun y=>f (p y)).
Proof.
  intros E H d a L; destruct (H d (fun j=>a (ix j)) (fun j=> L (ix j))) as [c C]; exists c.
  intros y r A; apply C. intro j; now rewrite A,E.
Qed.

Definition loop_env {X} (G:env X) : env (nat*(nat*X)) :=
  fun j v => match j with 0=>fst v | 1=>fst (snd v) | S (S k)=> G k (snd (snd v)) end.
Fixpoint foldn {X} (f:nat->nat->X->nat) (x:X) (a n:nat) :=
  match n with 0=>a | S k=>f (foldn f x a k) k x end.
Lemma lift_loop {X} o (G:env X) f : R o G f ->
  R o (loop_env G) (fun v=> f (snd (snd v))).
Proof. apply (r_adapt o G _ f _ (fun j=>S (S j))); reflexivity. Qed.

Definition take_value dst src := Cat (clear dst) (move src dst).
Lemma take_ok o r dst src : dst<>src ->
  exists s, exec o (take_value dst src) r s /\ s dst=r src /\
     forall j, dst<>j -> src<>j -> s j=r j.
Proof.
  intro D; destruct (clear_ok o r dst) as [u [A [B C]]].
  destruct (move_ok o u src dst ltac:(congruence)) as [s [T [_ [N F]]]].
  exists s; split; [eauto using xcat|]. rewrite B,C in N by auto; split; auto.
  intros j K J; now rewrite F,C by auto.
Qed.

Lemma r_fold {X} o (G:env X) n init f :
  R o G n -> R o G init ->
  R o (loop_env G) (fun v=> f (fst v) (fst (snd v)) (snd (snd v))) ->
  R o G (fun x=>foldn f x (init x) (n x)).
Proof.
  intros N I B d a L.
  set (acc:=S d). set (ix:=S acc). set (tmp:=S ix).
  set (b:=fun j=> match j with 0=>acc | 1=>ix | S (S k)=>a k end).
  destruct (N d a L) as [cn Hn].
  destruct (I acc a ltac:(intro j; specialize (L j); unfold acc; lia)) as [ci Hi].
  assert (LB: forall j, b j<tmp).
  { intros [|[|j]]; unfold b,tmp,ix,acc; simpl; try lia; specialize (L j); lia. }
  destruct (B tmp b LB) as [cb Hb].
  set (body:= Cat cb (Cat (take_value acc tmp) (Inc ix))).
  exists (Cat cn (Cat ci (Cat (clear ix) (Cat (Loop d body) (take_value d acc))))).
  intros x r E. destruct (Hn x r E) as [u [U [UN UF]]].
  destruct (Hi x u ltac:(intro j; now rewrite UF,E by auto)) as [v [V [VI VF]]].
  destruct (clear_ok o v ix) as [w [W [WI WF]]].
  assert (D: d<acc /\ acc<ix /\ ix<tmp) by (unfold tmp,ix,acc; lia).
  assert (Iter: forall rem k q, rem+k=n x -> q d=rem -> q ix=k ->
      q acc=foldn f x (init x) k -> (forall j, q (a j)=G j x) ->
      exists s, exec o (Loop d body) q s /\ s acc=foldn f x (init x) (n x) /\ frame d q s).
  { induction rem as [|rem IH]; intros k q Num Qd Qi Qa QG.
    - exists q; split; [now apply xdone|]. simpl in Num; subst k; auto; split; auto; now intros j J.
    - set (p:=write_reg q d rem).
      assert (GE: forall j, p (b j) = loop_env G j (foldn f x (init x) k,(k,x))).
      { intros [|[|j]]; unfold b,p; cbn [loop_env fst snd];
          rewrite write_reg_other by (try specialize (L j); lia); auto. }
      destruct (Hb _ p GE) as [h [H [HV HF]]].
      destruct (take_ok o h acc tmp ltac:(lia)) as [l [T [TV TF]]].
      set (m:=write_reg l ix (S (l ix))).
      assert (Md: m d=rem) by (unfold m; rewrite write_reg_other,TF,HF by lia; apply write_same).
      assert (Mi: m ix=S k) by (unfold m; rewrite write_same,TF,HF by lia; unfold p; rewrite write_reg_other,Qi by lia; auto).
      assert (Ma: m acc=foldn f x (init x) (S k)).
      { unfold m; rewrite write_reg_other,TV,HV by lia; reflexivity. }
      assert (MF: frame d q m).
      { intros j J; unfold m; rewrite write_reg_other,TF,HF by lia; unfold p; now rewrite write_reg_other by lia. }
      destruct (IH (S k) m ltac:(lia) Md Mi Ma ltac:(intro j; now rewrite MF,QG by auto))
        as [s [S' [A F]]]. exists s; split.
      + eapply xagain; [exact Qd|unfold body; eapply xcat; [exact H|eapply xcat; [exact T|constructor]]|exact S'].
      + split; auto. intros j J; now rewrite F,MF by auto. }
  assert (Fw: frame d r w).
  { intros j J; rewrite WF,VF,UF by lia; auto. }
  destruct (Iter (n x) 0 w ltac:(lia) ltac:(now rewrite WF,VF,UN by lia) WI
     ltac:(now rewrite WF,VI by lia) ltac:(intro j; now rewrite Fw,E by auto))
     as [s [S' [V' F]]].
  destruct (take_ok o s d acc ltac:(lia)) as [l [T [A F']]].
  exists l; split; [eauto 8 using xcat|]. split; [congruence|].
  intros j J; now rewrite F',F,Fw by lia.
Qed.

Definition unary_env : env nat := fun _ x=>x.
Definition unary_layout (_:nat) := 0.
Definition input_regs (x:nat) := snd (initial x).
Lemma initial_rep x : represents (input_regs x) (input_regs x).
Proof. split; [reflexivity|intros [|i]; reflexivity]. Qed.
Definition standalone c := encode_program (assemble 0 (lower c)).
Lemma assemble_length pc c : length (assemble pc c)=length c.
Proof. revert pc; induction c; intro pc; simpl; auto. Qed.
Lemma end_halts c : instruction (standalone c) (length (lower c))=0.
Proof. unfold standalone; rewrite instruction_code; apply nth_overflow; rewrite assemble_length; lia. Qed.
Lemma r_computes o f : R o unary_env f -> computes o f.
Proof.
  intro H; destruct (H 1 unary_layout ltac:(unfold unary_layout; lia)) as [c C].
  set (all:=Cat c (take_value 0 1)); exists (standalone all); intro x.
  destruct (C x (input_regs x) ltac:(intro j; reflexivity)) as [s [A [V F]]].
  destruct (take_ok o s 0 1 ltac:(lia)) as [u [B [U _]]].
  destruct (lower_correct o all _ _ (xcat _ _ _ _ _ _ A B)
    _ _ _ (program_placed (lower all)) (initial_rep x)) as [r [P [_ E]]].
  unfold run; eapply reach_return; [exact P|exists 1]; cbn [run_from].
  unfold advance. change (0+length (lower all)) with (length (lower all)).
  rewrite end_halts. cbn; change (Some (r (phys 0))=Some (f x)). now rewrite E,U,V.
Qed.
