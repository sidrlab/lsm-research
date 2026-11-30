(* Four original XSH targets on the supplied machine. *)
From SURKVII Require Export Specialize.
From Stdlib Require Import Lia.
Set Universe Polymorphism.

Definition diff_test z (p:nat*nat) :=
  let k:=fst p in let s:=leftn (snd p) in let x:=rightn (snd p) in
  if Nat.eqb (bitnum (z (s+k) x)) (bitnum (z s x)) then 1 else 0.
Lemma diff_zero z k s x : diff_test z (k,pack s x)=0 <-> z (s+k) x<>z s x.
Proof. unfold diff_test; cbn [fst snd]; rewrite left_pack,right_pack; destruct (z (s+k) x),(z s x); simpl; intuition discriminate. Qed.

(* VII-XSH-05 *)
Lemma parameterized_change_search (z : nat -> nat -> bool) :
  computes empty_oracle (fun i => let '(s,x) := unpack i in bitnum (z s x)) ->
  exists idx : nat -> nat -> nat,
    computes empty_oracle (fun i => let '(s,x) := unpack i in idx s x) /\
    forall s x, haltset (idx s x) <-> exists t, s <= t /\ z t x <> z s x.
Proof.
  intro Z; assert (T:R empty_oracle (one_env unary_env) (diff_test z)).
  { unfold diff_test; apply r_eqcase; try apply r_const; apply r_z; try exact Z;
      repeat first [apply r_left|apply r_right|apply r_add]; first [basic_num|exact (r_var _ _ 1)]. }
  destruct (T 2 _ (bind_bound 1 unary_layout ltac:(intro; unfold unary_layout; lia))) as [test Test].
  set (c:=seek_cmd 1 test). exists (fun s x=>spec_index c (pack s x)); split.
  - apply packed_output,r_spec; basic_num.
  - intros s x; unfold haltset,jump; rewrite special_run_iff; split.
    + intros [u U]. pose proof (search_sound empty_oracle unary_env (diff_test z) 1 unary_layout
        ltac:(unfold unary_layout; lia) test Test (pack s x) (input_regs (pack s x)) u ltac:(intro; reflexivity) U) as H.
      apply diff_zero in H; exists (s+u 1); split; auto; lia.
    + intros [t [St D]].
      destruct (search_forward empty_oracle unary_env (diff_test z) 1 unary_layout ltac:(unfold unary_layout; lia)
        test Test (pack s x) (input_regs (pack s x)) ltac:(intro; reflexivity)
        ltac:(exists (t-s); apply diff_zero; now replace (s+(t-s)) with t by lia)) as [u [U _]]; now exists u.
Qed.

Lemma r_kstage {X} o (G:env X) n e : R o G n -> R o G e ->
  R o G (fun x=>bitnum (Kstage (n x) (e x))).
Proof.
  intros N E; eapply r_ext; [apply (r_eqcase o G (fun x=>bounded (fun _=>0) (n x) (e x) (e x))
    (fun _=>0) (fun _=>0) (fun _=>1)); try apply r_const; apply (r_bounded o G (fun _=>0)); basic_num|].
  intro x; cbv beta; change (fun _:nat=>0) with (fun j=>bitnum (empty_oracle j)).
  rewrite bounded_correct; unfold Kstage; destruct (run _ _ _ _); reflexivity.
Qed.
Lemma r_stage {X} o (G:env X) e n u : R o G e -> R o G n -> R o G u ->
  R o G (fun x=>bitnum (stage_decision (e x) (n x) (u x))).
Proof.
  intros E N U; eapply r_ext; [apply (r_eqcase o G
    (fun x=>bounded (fun j=>bitnum (Kstage (n x) j)) (n x) (e x) (u x))
    (fun _=>2) (fun _=>1) (fun _=>0)); try apply r_const;
    apply (r_bounded o G (fun p=>bitnum (Kstage (n (snd p)) (fst p)))); try assumption;
    apply r_kstage; basic_num|].
  intro x; cbv beta; rewrite bounded_correct; unfold stage_decision.
  destruct (run _ _ _ _) as [[|[|v]]|]; reflexivity.
Qed.
Lemma uniform_bounded_stage : computes empty_oracle
  (fun i=>bitnum (stage_decision (leftn i) (leftn (rightn i)) (rightn (rightn i)))).
Proof. apply r_computes,r_stage; basic_num. Qed.

(* VII-XSH-07 *)
Lemma halting_oracle_to_limit : DecProp -> forall P : Pred nat,
  reduces P haltset -> limit_num P.
Proof.
  intros _ P [o [O [b [B [e E]]]]]; exists (stage_decision e); split.
  - apply (packed_output _ (fun n x=>bitnum (stage_decision e n x))),r_stage; basic_num.
  - exact (bounded_oracle_converges P o b e O B E).
Qed.

(* VII-XSH-06 *)
Lemma limit_to_halting_oracle : DecProp -> forall P : Pred nat,
  limit_num P -> reduces P haltset.
Proof.
  intros D P [z [Z Stable]]; destruct (parameterized_change_search z Z) as [idx [I Ch]].
  destruct (named_haltset D) as [o O]. set (b:=fun x=>if D (P x) then true else false).
  assert (B:names P b) by (intro x; unfold b; destruct (D (P x)); intuition discriminate).
  exists o; split; [exact O|]; exists b; split; [exact B|].
  assert (Index:R o (one_env unary_env) (fun p=>idx (fst p) (snd p))).
  { eapply r_ext; [apply (r_call_empty o _ _ (fun p:nat*nat=> pack (fst p) (snd p)) I);
      apply r_pack; [basic_num|exact (r_var _ _ 1)]|].
    intro p; cbv beta; now rewrite pair_codec. }
  apply r_computes,(r_until o unary_env (fun p=>bitnum (o (idx (fst p) (snd p))))
      (fun p=>bitnum (z (fst p) (snd p)))).
  - now apply r_ask.
  - apply r_z; [exact Z|basic_num|exact (r_var _ _ 1)].
  - intro x; destruct (Stable x) as [n H]; exists n; cbn [fst snd].
    destruct (o (idx n x)) eqn:Bit; [|reflexivity].
    apply O,Ch in Bit as [t [L Different]]. exfalso; apply Different,eq_true_iff_eq.
    now rewrite (H t L), (H n (Nat.le_refl _)).
  - intros x k No; cbn [fst snd] in *. f_equal; apply eq_true_iff_eq.
    destruct (Stable x) as [n H]. pose (t:=Nat.max n k).
    assert (Same: z t x=z k x).
    { destruct (bool_dec (z t x) (z k x)) as [Y|N]; auto.
      assert (J:haltset (idx k x)) by (apply Ch; exists t; split; [unfold t; lia|auto]).
      apply O in J; rewrite J in No; discriminate. }
    rewrite <- Same,(H t ltac:(unfold t; lia)); symmetry; apply B.
Qed.
(* VII-XSH-08 *)
Theorem shoenfield_independent : DecProp -> ShoenfieldLimit.
Proof. intros D P; split; [apply (limit_to_halting_oracle D)|apply (halting_oracle_to_limit D)]. Qed.
