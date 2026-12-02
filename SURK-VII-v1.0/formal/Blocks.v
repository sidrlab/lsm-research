(* Relocatable blocks on MachineModel.advance. *)
From SURKVII Require Export Jump.
From Stdlib Require Import Lia.
Import ListNotations.
Set Universe Polymorphism.

Definition block := list (nat -> nat).
Fixpoint assemble pc (c : block) : list nat :=
  match c with [] => [] | op::s => op pc :: assemble (S pc) s end.
Fixpoint placed e pc (c : block) : Prop :=
  match c with [] => True | op::s => instruction e pc = op pc /\ placed e (S pc) s end.
Lemma placed_cat e pc a b : placed e pc (a++b) <->
  placed e pc a /\ placed e (pc+length a) b.
Proof.
  revert pc; induction a as [|h a IH]; intro pc; simpl.
  - rewrite Nat.add_0_r; tauto.
  - rewrite IH. replace (pc+S (length a)) with (S pc+length a) by lia. tauto.
Qed.
Lemma assemble_placed c pc ops : (forall j, nth (pc+j) ops 0 = nth j (assemble pc c) 0
   \/ length c <= j) -> placed (encode_program ops) pc c.
Proof.
  revert pc; induction c as [|h c IH]; intros pc H; simpl; auto. split.
  - rewrite instruction_code. specialize (H 0); rewrite Nat.add_0_r in H; simpl in H; intuition lia.
  - apply IH; intro j; specialize (H (S j)). replace (pc+S j) with (S pc+j) in H by lia.
    simpl in H; intuition lia.
Qed.
Lemma program_placed c : placed (encode_program (assemble 0 c)) 0 c.
Proof. apply assemble_placed; auto. Qed.

Inductive steps o e : nat -> (nat*regfile) -> (nat*regfile) -> Prop :=
| steps0 s : steps o e 0 s s
| stepsS k s u v : advance o e s = Some u -> steps o e k u v -> steps o e (S k) s v.
Definition reach o e s v := exists k, steps o e k s v.
Lemma reach_refl o e s : reach o e s s.
Proof. exists 0; constructor. Qed.
Lemma reach_one o e s v : advance o e s = Some v -> reach o e s v.
Proof. intro H; exists 1; econstructor; [exact H|constructor]. Qed.
Lemma reach_trans o e s u v : reach o e s u -> reach o e u v -> reach o e s v.
Proof.
  intros [k H] V; induction H; auto. destruct (IHsteps V) as [n N]. exists (S n); econstructor; eauto.
Qed.
Lemma steps_fuel o e k s u (H : steps o e k s u) :
  forall n y, run_from n o e s = Some y -> k < n /\ run_from (n-k) o e u = Some y.
Proof.
  induction H; intros [|n] y E; try discriminate.
  - rewrite Nat.sub_0_r; split; auto; lia.
  - cbn [run_from] in E; rewrite H in E. destruct (IHsteps _ _ E); simpl; auto with arith.
Qed.
Lemma reach_return o e s u y : reach o e s u -> (exists n, run_from n o e u = Some y) ->
  exists n, run_from n o e s = Some y.
Proof.
  intros [k H] V; induction H; auto. destruct (IHsteps V) as [n E]; exists (S n); simpl; now rewrite H.
Qed.

(* Physical 1 stays zero. Logical register 0 remains the machine input/output. *)
Definition phys i := match i with 0 => 0 | S j => S (S j) end.
Lemma phys_inj i j : phys i = phys j -> i = j.
Proof. destruct i,j; simpl; congruence. Qed.
Lemma phys_spare i : phys i <> 1.
Proof. destruct i; discriminate. Qed.
Definition represents (v r : regfile) := r 1 = 0 /\ forall i, r (phys i) = v i.
Lemma write_same r i n : write_reg r i n i = n.
Proof. unfold write_reg; now rewrite Nat.eqb_refl. Qed.
Lemma represents_write v r i n : represents v r ->
  represents (write_reg v i n) (write_reg r (phys i) n).
Proof.
  intros [Z E]; split; [now rewrite write_reg_other by apply phys_spare|].
  intro j; destruct (Nat.eq_dec i j) as [->|N]; [now rewrite !write_same|].
  rewrite !write_reg_other; auto; now contradict N; apply phys_inj.
Qed.

Inductive cmd :=
| Skip | Inc (i:nat) | Ask (i j:nat) | Cat (a b:cmd)
| Case (i:nat) (zero positive:cmd) | Loop (i:nat) (body:cmd).
(* Case and Loop decrement their tested register on a positive branch. *)
Inductive exec (o:stream) : cmd -> regfile -> regfile -> Prop :=
| xskip r : exec o Skip r r
| xinc r i : exec o (Inc i) r (write_reg r i (S (r i)))
| xask r i j : exec o (Ask i j) r (write_reg r j (bitnum (o (r i))))
| xcat a b r u v : exec o a r u -> exec o b u v -> exec o (Cat a b) r v
| xzero i a b r u : r i = 0 -> exec o a r u -> exec o (Case i a b) r u
| xpos i a b r n u : r i = S n -> exec o b (write_reg r i n) u -> exec o (Case i a b) r u
| xdone i b r : r i = 0 -> exec o (Loop i b) r r
| xagain i b r n u v : r i = S n -> exec o b (write_reg r i n) u ->
    exec o (Loop i b) u v -> exec o (Loop i b) r v.

Definition jump_to (target:nat->nat) : nat->nat := fun pc => dec_jump 1 (target pc).
Fixpoint lower (c:cmd) : block :=
  match c with
  | Skip => []
  | Inc i => [fun _ => 1+4*phys i]
  | Ask i j => [fun _ => 3+4*pack (phys i) (phys j)]
  | Cat a b => lower a ++ lower b
  | Case i a b => let ca := lower a in let cb := lower b in
      (fun pc => dec_jump (phys i) (pc+2+length cb)) ::
      (cb ++ (jump_to (fun pc => pc+1+length ca)) :: ca)
  | Loop i b => let cb := lower b in
      (fun pc => dec_jump (phys i) (pc+2+length cb)) ::
      (cb ++ [jump_to (fun pc => pc-(1+length cb))])
  end.
Lemma inc_step o e pc r i : instruction e pc = 1+4*i ->
  advance o e (pc,r) = Some (S pc,write_reg r i (S (r i))).
Proof.
  intro H; unfold advance; rewrite H.
  destruct (divmod_instruction 1 i ltac:(lia)) as [Q M]; rewrite Q,M. now destruct (unpack i).
Qed.
Lemma ask_step o e pc r i j : instruction e pc = 3+4*pack i j ->
  advance o e (pc,r) = Some (S pc,write_reg r j (bitnum (o (r i)))).
Proof.
  intro H; unfold advance; rewrite H.
  destruct (divmod_instruction 3 (pack i j) ltac:(lia)) as [Q M]; now rewrite Q,M,pair_codec.
Qed.
Lemma goto_step o e pc r t : instruction e pc = dec_jump 1 t -> r 1 = 0 ->
  advance o e (pc,r) = Some (t,r).
Proof. intros H Z; now rewrite (advance_dec_jump _ _ _ _ _ _ H), Z. Qed.

Theorem lower_correct o c v w (H : exec o c v w) :
  forall e pc r, placed e pc (lower c) -> represents v r ->
  exists r', reach o e (pc,r) (pc+length (lower c),r') /\ represents w r'.
Proof.
  induction H; intros e pc s P R.
  - exists s; rewrite Nat.add_0_r; auto using reach_refl.
  - destruct P as [P _]. exists (write_reg s (phys i) (S (r i))); split.
    + apply reach_one; replace (pc+length (lower (Inc i))) with (S pc) by reflexivity || (simpl; lia).
      rewrite <- (proj2 R i); now apply inc_step.
    + now apply represents_write.
  - destruct P as [P _]. exists (write_reg s (phys j) (bitnum (o (r i)))); split.
    + apply reach_one; replace (pc+length (lower (Ask i j))) with (S pc) by (simpl; lia).
      rewrite <- (proj2 R i); now apply ask_step.
    + now apply represents_write.
  - apply placed_cat in P as [A B]. destruct (IHexec1 _ _ _ A R) as [s1 [F R1]].
    destruct (IHexec2 _ _ _ B R1) as [s2 [G R2]].
    exists s2; split; auto. cbn [lower]; rewrite length_app, Nat.add_assoc; eapply reach_trans; eauto.
  - destruct P as [P T]; apply placed_cat in T as [_ [_ A]].
    destruct (IHexec _ _ _ A R) as [s1 [F R1]]; exists s1; split; auto.
    eapply reach_trans; [apply reach_one; rewrite (advance_dec_jump _ _ _ _ _ _ P), (proj2 R i), H; reflexivity|].
    cbn [lower length]; rewrite length_app; cbn [length].
    replace (pc+2+length (lower b)) with (S (S pc+length (lower b))) by lia.
    replace (pc+S (length (lower b)+S (length (lower a)))) with
      (S (S pc+length (lower b))+length (lower a)) by lia. exact F.
  - destruct P as [P T]; apply placed_cat in T as [B [J _]].
    destruct (IHexec e (S pc) (write_reg s (phys i) n) B (represents_write _ _ _ _ R))
      as [s1 [F R1]]. exists s1; split; auto.
    eapply reach_trans; [apply reach_one; rewrite (advance_dec_jump _ _ _ _ _ _ P), (proj2 R i), H; reflexivity|].
    eapply reach_trans; [exact F|]. apply reach_one.
    cbn [lower length]; rewrite length_app; cbn [length].
    unfold jump_to in J. rewrite (goto_step _ _ _ _ _ J (proj1 R1)); f_equal; f_equal; lia.
  - destruct P as [P _]; exists s; split; auto. apply reach_one.
    rewrite (advance_dec_jump _ _ _ _ _ _ P), (proj2 R i), H.
    cbn [lower length]; rewrite length_app; cbn [length]; f_equal; f_equal; lia.
  - pose proof P as All. destruct P as [P T]; apply placed_cat in T as [B [J _]].
    destruct (IHexec1 e (S pc) (write_reg s (phys i) n) B (represents_write _ _ _ _ R))
      as [s1 [F R1]].
    destruct (IHexec2 e pc s1 All R1) as [s2 [G R2]]. exists s2; split; auto.
    eapply reach_trans; [apply reach_one; rewrite (advance_dec_jump _ _ _ _ _ _ P), (proj2 R i), H; reflexivity|].
    eapply reach_trans; [exact F|]. eapply reach_trans; [apply reach_one|exact G].
    unfold jump_to in J. rewrite (goto_step _ _ _ _ _ J (proj1 R1)); f_equal; f_equal; lia.
Qed.

(* Every successful physical run passes the block exit. The remaining fuel
   can stay equal only for zero-length execution (e.g. Skip). *)
Definition reflecting o c n := forall m, m<=n -> forall e pc v r y,
  placed e pc (lower c) -> represents v r -> run_from m o e (pc,r)=Some y ->
  exists u s t, exec o c v u /\ represents u s /\ t<=m /\
    run_from t o e (pc+length (lower c),s)=Some y.
Lemma after_one o e s u m y : advance o e s=Some u ->
  run_from m o e s=Some y -> exists t, m=S t /\ run_from t o e u=Some y.
Proof. destruct m; [discriminate 2|]; intros A E; exists m; simpl in E; now rewrite A in E. Qed.
Theorem lower_reflect o n : forall c, reflecting o c n.
Proof.
  induction n as [|n IH].
  - intros c [|m] L e pc v r y P R H; [discriminate|lia].
  - induction c as [|i|i j|a A b B|i a A b B|i b B];
      intros m L e pc v r y P R H.
    + exists v,r,m; rewrite Nat.add_0_r; repeat split; auto using xskip; apply R.
    + destruct P as [P _]. destruct (after_one _ _ _ _ _ _ (inc_step o _ _ r _ P) H) as [t [-> E]].
      rewrite (proj2 R i) in E. exists (write_reg v i (S (v i))),(write_reg r (phys i) (S (v i))),t; split; [constructor|].
      split; [now apply represents_write|]. split; [lia|]. replace (pc+length (lower (Inc i))) with (S pc) by (simpl; lia); exact E.
    + destruct P as [P _]. destruct (after_one _ _ _ _ _ _ (ask_step o _ _ r _ _ P) H) as [t [-> E]].
      rewrite (proj2 R i) in E. exists (write_reg v j (bitnum (o (v i)))),(write_reg r (phys j) (bitnum (o (v i)))),t; split; [constructor|].
      split; [now apply represents_write|]. split; [lia|]. replace (pc+length (lower (Ask i j))) with (S pc) by (simpl; lia); exact E.
    + apply placed_cat in P as [Pa Pb]. destruct (A m L _ _ _ _ _ Pa R H) as [u [s [k [U [S' [K E]]]]]].
      destruct (B k ltac:(lia) _ _ _ _ _ Pb S' E) as [w [v' [l [W [V [J F]]]]]].
      exists w,v',l; split; [eauto using xcat|]. cbn [lower]; rewrite length_app,Nat.add_assoc; intuition lia.
    + destruct P as [P T]; apply placed_cat in T as [Pb [J Pa]].
      pose proof (advance_dec_jump o e pc r _ _ P) as F; rewrite (proj2 R i) in F.
      destruct (v i) as [|k] eqn:Vi.
      * destruct (after_one _ _ _ _ _ _ F H) as [t [-> E]].
        replace (pc+2+length (lower b)) with (S (S pc+length (lower b))) in E by lia.
        destruct (A t ltac:(lia) _ _ _ _ _ Pa R E) as [w [s [l [W [V [K Y]]]]]].
        exists w,s,l; split; [eauto using xzero|]. split; auto; split; [lia|].
        cbn [lower length]; rewrite length_app; cbn [length].
        replace (pc+S (length (lower b)+S (length (lower a)))) with (S (S pc+length (lower b))+length (lower a)) by lia; exact Y.
      * destruct (after_one _ _ _ _ _ _ F H) as [t [-> E]].
        destruct (B t ltac:(lia) _ _ _ _ _ Pb (represents_write _ _ _ _ R) E) as [w [s [l [W [V [K Y]]]]]].
        unfold jump_to in J. destruct (after_one _ _ _ _ _ _ (goto_step o _ _ _ _ J (proj1 V)) Y) as [t' [-> Y']].
        exists w,s,t'; split; [eauto using xpos|]. split; auto; split; [lia|].
        cbn [lower length]; rewrite length_app; cbn [length].
        replace (pc+S (length (lower b)+S (length (lower a)))) with
          (S pc+length (lower b)+1+length (lower a)) by lia; exact Y'.
    + pose proof P as All; destruct P as [P T]; apply placed_cat in T as [Pb [J _]].
      pose proof (advance_dec_jump o e pc r _ _ P) as F; rewrite (proj2 R i) in F.
      destruct (v i) as [|k] eqn:Vi.
      * destruct (after_one _ _ _ _ _ _ F H) as [t [-> E]].
        exists v,r,t; split; [now constructor|]. split; auto; split; [lia|].
        cbn [lower length]; rewrite length_app; cbn [length].
        replace (pc+S (length (lower b)+1)) with (pc+2+length (lower b)) by lia; exact E.
      * destruct (after_one _ _ _ _ _ _ F H) as [t [-> E]].
        destruct (B t ltac:(lia) _ _ _ _ _ Pb (represents_write _ _ _ _ R) E) as [w [s [l [W [V [K Y]]]]]].
        unfold jump_to in J. destruct (after_one _ _ _ _ _ _ (goto_step o _ _ _ _ J (proj1 V)) Y) as [t' [-> Y']].
        replace (S pc+length (lower b)-(1+length (lower b))) with pc in Y' by lia.
        destruct (IH (Loop i b) t' ltac:(lia) _ _ _ _ _ All V Y') as [w' [s' [u [W' [V' [K' Y'']]]]]].
        exists w',s',u; split; [eauto using xagain|]. intuition lia.
Qed.

Lemma exec_unique o c r s (H:exec o c r s) : forall u, exec o c r u -> s=u.
Proof.
  induction H; intros z J; inversion J; subst; try congruence; eauto.
  all: repeat match goal with
    | A: ?r ?i=S ?k, B: ?r ?i=S ?l |- _ => assert (k=l) by congruence; clear B; subst l
    | IH: forall u, exec _ ?c ?r u -> ?s=u, T: exec _ ?c ?r ?t |- _ =>
       let E:=fresh in pose proof (IH _ T) as E; clear IH; subst
    end; eauto.
Qed.
