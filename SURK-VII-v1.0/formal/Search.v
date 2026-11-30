(* Unbounded search and a parameter loader. *)
From SURKVII Require Export Numeric.
From Stdlib Require Import Lia.
Import ListNotations.
Set Universe Polymorphism.

Definition one_env {X} (G:env X) : env (nat*X) :=
  fun j p=> match j with 0=>fst p | S k=>G k (snd p) end.
Lemma lift_one {X} o (G:env X) f : R o G f -> R o (one_env G) (fun p=>f (snd p)).
Proof. apply (r_adapt o G _ f _ S); reflexivity. Qed.
Definition bind_addr d (a:nat->nat) j := match j with 0=>d | S k=>a k end.
Lemma bind_bound d a : (forall j, a j<d) -> forall j, bind_addr d a j<S d.
Proof. intros L [|j]; unfold bind_addr; auto with arith. Qed.
Definition seek_cmd d test := Cat (clear d) (Cat test (Loop (S d) (Cat (Inc d) test))).

Section Search.
  Context {X:Type} (o:stream) (G:env X) (p:nat*X->nat) (d:nat) (a:nat->nat)
    (L:forall j,a j<d) (test:cmd).
  Hypothesis T : forall x r, (forall j, r (bind_addr d a j)=one_env G j x) ->
    exists s, exec o test r s /\ s (S d)=p x /\ frame (S d) r s.
  Let ctx x (r:regfile) := forall j,r (a j)=G j x.
  Lemma trial x k r : ctx x r -> r d=k ->
    exists s, exec o test r s /\ s (S d)=p (k,x) /\ frame (S d) r s.
  Proof. intros C K; apply T; intros [|j]; [exact K|apply C]. Qed.
  Lemma search_forward x r : ctx x r -> (exists k,p (k,x)=0) ->
    exists s, exec o (seek_cmd d test) r s /\ p (s d,x)=0 /\ frame d r s.
  Proof.
    intros C [w W]. destruct (clear_ok o r d) as [u [U [D F]]].
    assert (CU:ctx x u) by (intro j; rewrite F,C by (specialize (L j); lia); auto).
    destruct (trial x 0 u CU D) as [v [V [P FV]]].
    assert (Iter: forall h k q, h+k=w -> ctx x q -> q d=k -> q (S d)=p(k,x) ->
      exists s, exec o (Loop (S d) (Cat (Inc d) test)) q s /\ p(s d,x)=0 /\ frame d q s).
    { induction h as [|h IH]; intros k q E Q K B.
      - simpl in E; subst k; exists q; rewrite K; split; [now apply xdone; rewrite B|]; split; auto; now intros j J.
      - destruct (p (k,x)) as [|b] eqn:A.
        + exists q; rewrite K; split; [now apply xdone|]; split; auto; now intros j J.
        + set (l:=write_reg q (S d) b).
          set (m:=write_reg l d (S (l d))).
          assert (Md:m d=S k) by (unfold m,l; now rewrite write_same,write_reg_other,K by lia).
          assert (Fm:frame d q m) by (intros j J; unfold m,l; now rewrite !write_reg_other by lia).
          destruct (trial x (S k) m ltac:(intro j; now rewrite Fm,Q by auto) Md) as [s [S' [Y FS]]].
          destruct (IH (S k) s ltac:(lia) ltac:(intro j; rewrite FS,Fm,Q by (pose proof (L j); lia); auto)
              ltac:(now rewrite FS,Md by lia) Y) as [t [T' [Z FT]]].
          exists t; split; [eapply xagain; [exact B|eapply xcat; [constructor|exact S']|exact T']|].
          split; auto; intros j J; now rewrite FT,FS,Fm by lia. }
    destruct (Iter w 0 v ltac:(lia) ltac:(intro j; rewrite FV,CU by (pose proof (L j); lia); auto)
      ltac:(now rewrite FV,D by lia) P) as [s [S' [Y FS]]].
    exists s; split; [unfold seek_cmd; eauto using xcat|]; split; auto.
    intros j J; now rewrite FS,FV,F by lia.
  Qed.
  Lemma search_sound x r s : ctx x r -> exec o (seek_cmd d test) r s -> p(s d,x)=0.
  Proof.
    intro C; intros H; inversion H as [| | |? ? ? u ? U B| | | |]; subst.
    inversion B as [| | |? ? ? v ? V LoopRun| | | |]; subst.
    destruct (clear_ok o r d) as [u' [U' [D F]]].
    assert (u=u') by (eapply exec_unique; eauto); subst u'.
    assert (CU:ctx x u) by (intro j; rewrite F,C by (specialize (L j); lia); auto).
    destruct (trial x 0 u CU D) as [v' [V' [P FV]]].
    assert (v=v') by (eapply exec_unique; eauto); subst v'.
    assert (Start:ctx x v /\ v (S d)=p(v d,x)).
    { split; [intro j; rewrite FV,CU by (pose proof (L j); lia); auto|now rewrite (FV d ltac:(lia)),D]. }
    clear H B U V U' V' r C D F CU P FV u.
    remember (Loop (S d) (Cat (Inc d) test)) as c eqn:Eq.
    revert Eq Start; induction LoopRun; intros Eq [Q Y]; inversion Eq; subst; try congruence.
    inversion LoopRun1 as [| | |? ? ? mid ? Up Next| | | |]; subst.
    inversion Up; subst.
    set (m:=write_reg (write_reg r (S d) n) d (S (write_reg r (S d) n d))) in *.
    assert (F:frame d r m) by (intros j J; unfold m; now rewrite !write_reg_other by lia).
    destruct (trial x (m d) m ltac:(intro j; now rewrite F,Q by auto) eq_refl)
      as [u' [U' [B FB]]]. assert (u=u') by (eapply exec_unique; eauto); subst u'.
    apply IHLoopRun2; auto. split; [intro j; rewrite FB,F,Q by (pose proof (L j); lia); auto|now rewrite (FB d ltac:(lia))].
  Qed.
End Search.

Lemma r_until {X} o (G:env X) (p val:nat*X->nat) (f:X->nat) :
  R o (one_env G) p -> R o (one_env G) val ->
  (forall x, exists k,p(k,x)=0) -> (forall x k,p(k,x)=0 -> val(k,x)=f x) ->
  R o G f.
Proof.
  intros P V Exists Gives d a L. destruct (P (S d) _ (bind_bound d a L)) as [test T].
  destruct (V (S d) _ (bind_bound d a L)) as [value B].
  exists (Cat (seek_cmd d test) (Cat value (take_value d (S d)))); intros x r C.
  destruct (search_forward o G p d a L test T x r C (Exists x)) as [s [S' [Z F]]].
  destruct (B (s d,x) s ltac:(intros [|j]; [reflexivity|cbn [bind_addr one_env snd]; now rewrite F,C by auto]))
     as [u [U [Y FU]]].
  destruct (take_ok o u d (S d) ltac:(lia)) as [v [V' [J FV]]].
  exists v; split; [eauto using xcat|]. split; [now rewrite J,Y,(Gives _ _ Z)|].
  intros j H; now rewrite FV,FU,F by lia.
Qed.
