(* Non-degeneracy of Z1: premises are satisfiable, the definition accepts and
   rejects the intended devices, the first mount is reachable, a wrong mount
   is possible. None of the theorems of Z1.v is used here. *)
From Stdlib Require Import Lists.List Bool.Bool Arith.PeanoNat.
From SURKVIII Require Import Z1.
Import ListNotations.

(* ==== The definition on small devices. Inputs x = (x0, x1), code b. ==== *)
Definition X2 := (bool * bool)%type.
Definition blind (_ : X2) := tt.
Definition wire2 (b : bool) (x : X2) := if b then snd x else fst x.
Ltac bools := repeat match goal with
  | x : X2 |- _ => destruct x | x : (_ * _)%type |- _ => destruct x
  | b : bool |- _ => destruct b end.
Ltac accept x y x' y' := split;
  [intros []; [exists x, y | exists x', y']; (split; [reflexivity|discriminate])
  |intros [] [] H; try reflexivity; exfalso].
Ltac contra H x y := destruct (H x y) as [H1 H2];
  first [destruct (H1 ltac:(split; [reflexivity|discriminate])) as [_ N]; now apply N
        |destruct (H2 ltac:(split; [reflexivity|discriminate])) as [_ N]; now apply N].
(* growth and place do not depend on b: rejected *)
Ltac reject := intros [_ H]; specialize (H true false); discriminate H;
  intros x y; unfold place, blind, with_switch, switched; bools; cbn;
  split; intros [E N]; try discriminate E; (split; [reflexivity|]);
  first [discriminate | exfalso; now apply N].

Example wire_accepted : through_growth blind wire2 (fun b : bool => b).
Proof. accept (false,false) (false,true) (false,false) (true,false).
 - contra H (false,false) (false,true). - contra H (false,false) (false,true). Qed.
(* C28 port, polarity, fixed place *)
Example c28_port_rejected : ~ through_growth blind (fun (b : bool) (x : X2) => (fst x, b)) (fun b : bool => b).
Proof. reject. Qed.
Example polarity_rejected : ~ through_growth blind (fun (b : bool) (x : X2) => xorb (fst x) b) (fun b : bool => b).
Proof. reject. Qed.
Example fixed_place_rejected : ~ through_growth blind (fun (_ : bool) (x : X2) => fst x) (fun b : bool => b).
Proof. reject. Qed.
(* the kernel of the device depends on b, the place of growth does not *)
Example kernel_alone_rejected : ~ through_growth (fun x : X2 => snd x) (fun (b : bool) x => xorb (fst x) (b && snd x)) (fun b : bool => b).
Proof. reject. Qed.
(* growth for one value of b only *)
Example one_sided_growth_rejected : ~ through_growth blind (fun (b : bool) (x : X2) => b && fst x) (fun b : bool => b).
Proof. intros [G _]. destruct (G false) as [x [y [_ N]]]. now apply N. Qed.
(* the same port: rejected when the switch is seen, accepted when it is hidden *)
Example visible_switch_rejected : ~ through_growth (with_switch (fun _ : bool => tt))
  (fun b : bool => switched (fun x => x) b) (fun b : bool => b).
Proof. reject. Qed.
Example hidden_switch_accepted : through_growth (fun _ : bool * bool => tt)
  (fun b : bool => switched (fun x => x) b) (fun b : bool => b).
Proof. accept (false,false) (false,true) (false,false) (false,true).
 - contra H (true,false) (false,false). - contra H (true,false) (false,false). Qed.

(* Z1_unknown: its right side holds for the open port and fails for the wire *)
Example unknown_input_open_port : forall (b b' : bool) (x x' : X2), (fst x, b) = (fst x', b') -> b = b'.
Proof. congruence. Qed.
Example unknown_input_wire_fails : ~ forall (b b' : bool) (x x' : X2), wire2 b x = wire2 b' x' -> b = b'.
Proof. intro H. discriminate (H true false (false,false) (false,false) eq_refl). Qed.

(* Z1_criterion: two readings find the wire under every cipher *)
Definition two : Strategy X2 (unit * bool) bool := fun t => match t with
  | [] => Ask (false,false) | [_] => Ask (true,false)
  | (_, (_, y)) :: (_, (_, y')) :: _ => Say (Bool.eqb y y') end.
Example two_readings_find_the_wire : forall b k, cipher k -> finds two (fun _ => reading blind k (wire2 b)) b.
Proof. intros b k K. exists 2. cbn. f_equal. destruct b; cbn.
 - apply Bool.eqb_reflx.
 - apply Bool.eqb_false_iff. intro E. discriminate (K _ _ _ E). Qed.

(* ==== The chain. All worlds that matter for three mounts. ==== *)
Fixpoint words n := match n with 0 => [[]] | S k =>
  map (cons false) (words k) ++ map (cons true) (words k) end.
Definition inner : list Node := [[];[false];[true]].
(* 3 bits of wiring, 6 of unknown input, 3 of ciphers: 4096 worlds. Direct
   matching instead of a table: the kernel checker evaluates every case. *)
Definition at_ends (b0 b1 b00 b01 b10 b11 : bool) (v : Node) : bool :=
  match v with
  | [false] => b0 | [true] => b1 | [false; false] => b00 | [false; true] => b01
  | [true; false] => b10 | [true; true] => b11 | _ => false
  end.
Definition world_of (w : list bool) : World :=
  match w with
  | [r; r0; r1; b0; b1; b00; b01; b10; b11; k; k1; k0] =>
    {| wires := fun v => match v with [] => r | [false] => r0 | [true] => r1 | _ => false end;
       base := at_ends b0 b1 b00 b01 b10 b11;
       key := fun v old y => xorb y (match v, old with
         | [], _ => k | _, true :: _ => k1 | _, _ => k0 end) |}
  | _ => {| wires := fun _ => false; base := fun _ => false; key := fun _ _ y => y |}
  end.
Lemma xorb_inj c y y' : xorb y c = xorb y' c -> y = y'.
Proof. destruct c, y, y'; cbn; congruence. Qed.
Example worlds_are_allowed : forall w, allowed (weakest (fun _ => true)) (world_of w).
Proof.
  intros w v o y y'. unfold world_of.
  repeat (destruct w as [|? w]; [exact (fun E => E)|]).
  destruct w; [exact (xorb_inj _ y y')|exact (fun E => E)]. Qed.

(* The reference policy is prober from Z1.v: read, change one input, read, mount. *)
Fixpoint play R w (P : Policy) fuel t : option History := match P t with
  | None => Some t
  | Some a => match fuel with 0 => None | S m =>
      match step R w t a with None => None | Some u => play R w P m u end end end.
Definition ok R n P w := match play R w P (3 * n) [] with
  | Some t => (length (sites t) =? n) && (probes t =? 2 * (n - 1)) &&
      forallb (fun v => if node_dec v (path (wires w) (length v)) then true else false) (sites t)
  | None => false end.
(* stops at the first failure *)
Fixpoint every {T} (q : T -> bool) (l : list T) : bool :=
  match l with [] => true | a :: r => if q a then every q r else false end.
Definition worlds := Eval vm_compute in words 12.
Definition everywhere R n P := every (fun w => ok R n P (world_of w)) worlds.
Definition all := fun _ : Node => true.
Example reference_policy_all_worlds : map (fun n => everywhere (weakest all) n (prober all n)) [0;1;2;3] = [true;true;true;true].
Proof. vm_compute. reflexivity. Qed.
(* all 64 sets of controlled inputs: the policy works exactly on covers *)
Definition ctl_of (w : list bool) : Node -> bool :=
  match w with
  | [b0; b1; b00; b01; b10; b11] => at_ends b0 b1 b00 b01 b10 b11
  | _ => fun _ => false
  end.
Definition coversb c n := forallb (fun v => negb (length v + 2 <=? n) ||
  c (v ++ [false]) || c (v ++ [true])) inner.
Example covers_counts : map (fun n => length (filter (fun c => coversb (ctl_of c) n) (words 6))) [1;2;3] = [64;48;27].
Proof. vm_compute. reflexivity. Qed.
Definition exactly_covers c := every (fun n => Bool.eqb
  (everywhere (weakest (ctl_of c)) n (prober (ctl_of c) n)) (coversb (ctl_of c) n)) [1;2;3].
(* independent halves, compiled in parallel by par *)
Example policy_works_exactly_on_covers : every exactly_covers (map (cons false) (words 5)) = true /\
     every exactly_covers (map (cons true) (words 5)) = true.
Proof. split. par: vm_compute; reflexivity. Qed.
(* the same policy fails under each intervention, one mount still works *)
Definition rules L c := {| law := L; ctl := c; exact := false; masked := true |}.
Example interventions_break_the_policy : map (fun R => (everywhere R 1 (prober (ctl R) 1), everywhere R 2 (prober (ctl R) 2)))
  [rules nothing all; rules fixed all; rules wire (fun _ => false)] = repeat (true, false) 3.
Proof. vm_compute. reflexivity. Qed.

(* the first mount is reachable and needs no knowledge *)
Example first_mount_guaranteed : forall c, guaranteed (weakest c) 1 (prober c 1).
Proof. intros c w _. exists [Built []]. split; [|split; [reflexivity|split; [reflexivity|]]].
 - eapply reach_next with (t := []); [apply reach_start|reflexivity|reflexivity].
 - constructor; [reflexivity|constructor]. Qed.
(* a wrong mount is possible, is not reported and gives a dead head *)
Definition w0 : World := world_of (repeat false 12).
Example wrong_mount_possible_and_dead : step (weakest all) w0 [Built []] (Mount [true]) = Some [Built []; Built [true]] /\
  ~ right (wires w0) [true] /\ forall x, out wire (wires w0) [true] x = false.
Proof. split; [reflexivity|split; [discriminate|reflexivity]]. Qed.
(* sites cannot be skipped or mounted twice *)
Example sites_open_in_order : map (open [Built []]) [[]; [false]; [true]; [false;false]] = [false; true; true; false].
Proof. reflexivity. Qed.
(* the code is unknown before the probe and known after it *)
Example nothing_known_before_probe : ~ exists p, known (weakest all) [Built []] p.
Proof. intros [p K].
 assert (A : forall b, b = p).
 { intro b. apply (K {| wires := fun _ => b; base := fun _ => false; key := fun _ _ y => y |}).
   - intros v o y y' E; exact E.
   - intros t1 s ys t2 E. destruct t1 as [|a [|]]; discriminate E. }
 specialize (A (negb p)). destruct p; discriminate. Qed.
Definition flip0 : Eval := fun v => if node_dec v [false] then true else false.
Example two_readings_give_the_code : known (weakest all)
  [Built []; Shown (fun _ => false) [false]; Shown flip0 [true]] false.
Proof. intros w _ F.
 pose proof (F [Built []] _ _ _ eq_refl) as F1.
 pose proof (F [Built []; Shown (fun _ => false) [false]] _ _ _ eq_refl) as F2.
 cbn in *. destruct (wires w []); [|reflexivity]. unfold wire, input in *; cbn in *.
 congruence. Qed.
(* covers can hold and can fail *)
Example covers_can_hold_and_fail : covers all 5 /\ covers (fun _ => false) 1 /\ ~ covers (fun _ => false) 2.
Proof. split; [intros v _; now left|split].
 - intros v H. exfalso. rewrite Nat.add_comm in H. apply le_S_n in H. inversion H.
 - intro H. destruct (H []) as [E|E]; [apply le_n|discriminate E|discriminate E]. Qed.
