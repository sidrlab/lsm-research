(* Non-degeneracy of C28: the first mount is reachable, premises are
   satisfiable, a wrong assembly is possible and breaks the contract. *)
From Stdlib Require Import Lists.List Bool.Bool Arith.PeanoNat.
From SURKVII Require Import Semantics.
From SURKVIII Require Import C28.
Import ListNotations.

Fixpoint words n := match n with 0=>[[]] | S k => map (cons false) (words k) ++ map (cons true) (words k) end.
Definition nodes3 : list Node := [[];[false];[true];[false;false];[false;true];[true;false];[true;true]].
Definition node_eqb (a b:Node) := if list_eq_dec bool_dec a b then true else false.
Definition theta_of (w:list bool) : Theta := fun v =>
  match find (fun e => node_eqb (fst e) v) (combine nodes3 w) with Some e => snd e | None => false end.
Fixpoint play n on V theta (P:Policy) fuel t : option History :=
  match P t with None => Some t | Some a => match fuel with 0 => None | S m =>
   match step n on V theta t a with None => None | Some u => play n on V theta P m u end end end.
Definition ok n on V k theta := match play n on V theta (builder k) (2*k) [] with
  | Some t => (length (heads t) =? k) && (length (log t) =? k) &&
     forallb (fun h => Bool.eqb (snd h) (theta (fst h))) (heads t)
  | None => false end.
(* all 128 wirings, depths and horizons up to 3 *)
Definition all_ok n on V k := forallb (fun w => ok n on V k (theta_of w)) (words 7).
Example reference_policy_all_wirings : map (fun nk => all_ok (fst nk) live (checker live) (snd nk)) [(1,1);(2,1);(2,2);(3,1);(3,2);(3,3)] = repeat true 6.
Proof. vm_compute. reflexivity. Qed.
Example too_deep_horizon_fails : all_ok 1 live (checker live) 2 = false. Proof. vm_compute. reflexivity. Qed.
Example one_mount_after_cut : all_ok 2 cut_first (checker cut_first) 1 = true. Proof. vm_compute. reflexivity. Qed.
Example two_mounts_after_cut_fail : all_ok 2 cut_first (checker cut_first) 2 = false. Proof. vm_compute. reflexivity. Qed.
Example two_mounts_without_gate_fail : all_ok 2 cut_first no_gate 2 = false. Proof. vm_compute. reflexivity. Qed.
(* the first mount: refused before reading, accepted after *)
Example unread_mount_refused : forall theta p, step 1 live (checker live) theta [] (Mount p) = None.
Proof. reflexivity. Qed.
Example first_mount_guaranteed : guaranteed 1 live (checker live) 1 (builder 1).
Proof.
intro theta. exists [Answer Root (theta []); Built ([],theta [])].
split; [|split; [reflexivity|split; [reflexivity|]]].
- eapply reach_next with (t:=[Answer Root (theta [])]) (a:=Mount (theta [])).
  + eapply reach_next with (t:=[]) (a:=Read Root); [apply reach_start|reflexivity|].
    cbn. reflexivity.
  + reflexivity.
  + cbn. destruct (theta []); reflexivity.
- constructor; [|constructor]. intro x. unfold out; cbn. now rewrite Bool.eqb_reflx.
Qed.
(* before reading nothing is known, after reading exactly one code is *)
Example nothing_known_before_reading : ~ exists p, known 1 live [] p.
Proof. intros [p K]. specialize (K (fun _ => negb p)). cbn in K.
 assert (negb p = p) by (apply K; intros c b []). destruct p; discriminate. Qed.
Example answer_gives_one_code : forall b, known 1 live [Answer Root b] b.
Proof. intros b theta H. cbn. rewrite <- (H Root b (or_introl eq_refl)). reflexivity. Qed.
(* a wrong socket is possible without a gate and breaks the contract *)
Example wrong_socket_breaks_contract : exists t, step 1 live no_gate (fun _ => true) [] (Mount false) = Some t /\ ~ Forall (correct (fun _ => true)) (heads t).
Proof. eexists; split; [reflexivity|]. intro F. inversion F as [|h l C _]; subst.
 specialize (C (fun _ => true)). discriminate C. Qed.
