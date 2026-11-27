From Coq Require Import Lists.List Bool.Bool.
From SURK Require Import Reconstruction Behavior.
Import ListNotations.
Definition hidden_machine : Moore bool unit unit :=
 {| out := fun _ => tt; delta := fun b _ => negb b |}.
Theorem hidden_all_words : equiv hidden_machine false true.
Proof. intros w; reflexivity. Qed.
Theorem hidden_distinct : false <> true.
Proof. discriminate. Qed.
Definition visible_machine : Moore bool unit bool :=
 {| out := fun b => b; delta := fun b _ => negb b |}.
Theorem visible_reconstruct : forall x y, equiv visible_machine x y -> x = y.
Proof. intros x y H. exact (H []). Qed.
(* Equal instantaneous output, different output after one input. *)
Inductive Three : Type := a0 | a1 | a2.
Definition delayed_machine : Moore Three unit bool :=
 {| out := fun x => match x with a2 => true | _ => false end;
    delta := fun x _ => match x with a0 => a0 | a1 => a2 | a2 => a2 end |}.
Theorem delayed_same_now : depth delayed_machine 0 a0 a1.
Proof. reflexivity. Qed.
Theorem delayed_different_later : ~ equiv delayed_machine a0 a1.
Proof. intros H. specialize (H [tt]). discriminate H. Qed.
