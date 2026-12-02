(* An effective s-m-n instance with an ignored input. *)
From SURKVII Require Export Interpreter.
From Stdlib Require Import Lia.
Import ListNotations.
Set Universe Polymorphism.

Definition load0 k := Cat (clear 0) (repeat_cmd k (Inc 0)).
Definition loader_pc c := 2+length (lower c).
Definition back := dec_jump 1 1.
Definition fixed_block c k : block :=
  (fun _=>dec_jump 1 (loader_pc c)) :: (lower c ++
    (fun _=>0) :: (lower (load0 k) ++ [fun _=>back])).
Definition spec_index c k := encode_program (assemble 0 (fixed_block c k)).
Lemma spec_sites c k :
  let e:=spec_index c k in
  instruction e 0=dec_jump 1 (loader_pc c) /\ placed e 1 (lower c) /\
  instruction e (1+length (lower c))=0 /\ placed e (loader_pc c) (lower (load0 k)) /\
  instruction e (loader_pc c+length (lower (load0 k)))=back.
Proof.
  pose proof (program_placed (fixed_block c k)) as [J P]. apply placed_cat in P as [C [H T]].
  apply placed_cat in T as [A [B _]]. exact (conj J (conj C (conj H (conj A B)))).
Qed.
Lemma spec_entry o c k x : exists r, reach o (spec_index c k) (initial x) (1,r) /\ represents (input_regs k) r.
Proof.
  destruct (spec_sites c k) as [J [C [H [P B]]]].
  destruct (literal_ok o (input_regs x) 0 k) as [u [U [V F]]].
  destruct (lower_correct o (load0 k) _ _ U _ _ _ P (initial_rep x)) as [s [S' [Z E]]].
  exists s; split.
  - eapply reach_trans; [apply reach_one; apply (goto_step o _ _ _ _ J); reflexivity|].
    eapply reach_trans; [exact S'|apply reach_one; exact (goto_step o _ _ _ _ B Z)].
  - split; auto; intros [|j]; rewrite E; [exact V|rewrite F by discriminate; reflexivity].
Qed.
Theorem special_run_iff o c k x :
  (exists t y, run t o (spec_index c k) x=Some y) <->
  exists s, exec o c (input_regs k) s.
Proof.
  destruct (spec_sites c k) as [_ [P [H _]]]; destruct (spec_entry o c k x) as [r [A R']].
  split.
  - intros [t [y Y]]. destruct A as [n A].
    destruct (steps_fuel _ _ _ _ _ A _ _ Y) as [_ E].
    destruct (lower_reflect o (t-n) c _ (Nat.le_refl _) _ _ _ _ _ P R' E) as [u [s [l [U _]]]]; now exists u.
  - intros [u U]. destruct (lower_correct o c _ _ U _ _ _ P R') as [s [S' _]].
    destruct (reach_return o _ _ _ (s 0) (reach_trans _ _ _ _ _ A S')
      ltac:(exists 1; cbn [run_from]; unfold advance; rewrite H; reflexivity)) as [t Y].
    now exists t,(s 0).
Qed.

Lemma assemble_cat pc a b :
  assemble pc (a++b)=assemble pc a++assemble (pc+length a) b.
Proof. revert pc; induction a as [|h a IHa]; intro pc; simpl; [now rewrite Nat.add_0_r|].
  rewrite IHa; replace (pc+S (length a)) with (S pc+length a) by lia; reflexivity. Qed.
Lemma literal_ops n pc : assemble pc (lower (repeat_cmd n (Inc 0)))=repeat 1 n.
Proof. revert pc; induction n; intro pc; simpl; auto. f_equal; apply IHn. Qed.
Definition fixed_prefix c := dec_jump 1 (loader_pc c) :: assemble 1 (lower c) ++
  0 :: assemble (loader_pc c) (lower (clear 0)).
Lemma spec_ops c k : assemble 0 (fixed_block c k)=fixed_prefix c++(repeat 1 k++[back]).
Proof.
  unfold fixed_block,fixed_prefix; cbn [assemble]; rewrite assemble_cat; cbn [assemble];
  rewrite assemble_cat; unfold load0; change (lower (Cat (clear 0) (repeat_cmd k (Inc 0)))) with (lower (clear 0) ++ lower (repeat_cmd k (Inc 0))); rewrite assemble_cat,literal_ops.
  cbn [assemble app]; repeat rewrite <- app_assoc; reflexivity.
Qed.
Fixpoint prepend_ops (ops:list nat) tail :=
  match ops with []=>tail | h::t=>S (pack h (prepend_ops t tail)) end.
Lemma encode_append ops t : encode_program (ops++t)=prepend_ops ops (encode_program t).
Proof. induction ops; simpl; congruence. Qed.
Lemma encode_repeat n op tail : encode_program (repeat op n++tail)=
  Nat.iter n (fun b=>S (pack op b)) (encode_program tail).
Proof. induction n; [reflexivity|]; cbn [repeat app encode_program]; now rewrite IHn. Qed.
Lemma r_prepend {X} o (G:env X) ops f : R o G f -> R o G (fun x=>prepend_ops ops (f x)).
Proof. intro A; induction ops; cbn [prepend_ops]; basic_num. Qed.
Lemma r_spec {X} o (G:env X) c f : R o G f -> R o G (fun x=>spec_index c (f x)).
Proof.
  intro F; eapply r_ext; [apply (r_prepend o G (fixed_prefix c) (fun x=>
    Nat.iter (f x) (fun b=>S (pack 1 b)) (encode_program [back]))); apply r_iter; try basic_num; intros; basic_num|].
  intro x; unfold spec_index; rewrite spec_ops,encode_append,encode_repeat; reflexivity.
Qed.
