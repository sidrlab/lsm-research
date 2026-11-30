From SURKVII Require Export Semantics.
From Stdlib Require Import Arith.Cantor.
Import ListNotations.
From Stdlib Require Import Lia.
Set Universe Polymorphism.
Fixpoint tri (n : nat) : nat := match n with 0 => 0 | S k => S k + tri k end.
Definition pack i j := tri (i+j)+i.
Fixpoint unpack (n : nat) : nat * nat := match n with
  0 => (0,0) | S k => let '(i,j) := unpack k in
    match j with 0 => (0,S i) | S y => (S i,y) end end.
Lemma unpack_cantor n : unpack n = (snd (Cantor.of_nat n), fst (Cantor.of_nat n)).
Proof.
  induction n; [reflexivity|].
  change (match unpack n with (i,j) => match j with 0 => (0,S i) | S y => (S i,y) end end
    = (snd (Cantor.of_nat (S n)), fst (Cantor.of_nat (S n)))).
  rewrite IHn. cbn [Cantor.of_nat nat_rec].
  fold (Cantor.of_nat n). destruct (Cantor.of_nat n) as [[|x] y]; reflexivity.
Qed.
Lemma pack_cantor i j : pack i j = Cantor.to_nat (j,i).
Proof.
  assert (E : forall n, tri n = nat_rec _ 0 (fun i m => S i + m) n).
  { induction n; [reflexivity|]; simpl; now rewrite IHn. }
  unfold pack, Cantor.to_nat. rewrite E; lia.
Qed.
Lemma pack_left i j : i <= pack i j.
Proof. unfold pack; lia. Qed.
Lemma pack_right i j : j <= pack i j.
Proof.
  assert (H : forall n, n <= tri n) by (induction n; cbn; lia).
  specialize (H (i+j)); unfold pack; lia.
Qed.

(* VII-A01-01 *)
Lemma pair_codec i j : unpack (pack i j) = (i,j).
Proof.
now rewrite unpack_cantor, pack_cantor, Cantor.cancel_of_to.
Qed.
Fixpoint fcode (p : form) : nat := match p with
  | Lit false => 0 | Lit true => 1 | Var i => 2+5*i
  | Neg h => 3+5*fcode h | Con h j => 4+5*pack (fcode h) (fcode j)
  | Dis h j => 5+5*pack (fcode h) (fcode j) end.
Fixpoint decode_fuel fuel z : option form :=
  match fuel with 0 => None | S n =>
    match z with 0 => Some (Lit false) | 1 => Some (Lit true) | _ =>
      match z mod 5 with
      | 2 => Some (Var (z / 5)) | 3 => option_map Neg (decode_fuel n (z / 5))
      | 4 | 0 =>
        let t := if Nat.eqb (z mod 5) 0 then (z-5)/5 else z/5 in
        let '(i,j) := unpack t in
        match decode_fuel n i, decode_fuel n j with
        | Some p, Some q => Some (if Nat.eqb (z mod 5) 0 then Dis p q else Con p q)
        | _,_ => None end
      | _ => None end end end.
Definition decode z := decode_fuel (S z) z.
Lemma code_divmod r n : r < 5 -> (r+5*n) / 5 = n /\ (r+5*n) mod 5 = r.
Proof.
  intro L; rewrite (Nat.mul_comm 5 n), Nat.div_add, Nat.mod_add by lia.
  rewrite Nat.div_small, Nat.mod_small by lia; lia.
Qed.
Lemma decode_with_fuel p fuel : fcode p < fuel -> decode_fuel fuel (fcode p) = Some p.
Proof.
  revert fuel; induction p; intros [|fuel] F; [lia| |lia| |lia| |lia| |lia|].
  - destruct b; reflexivity.
  - assert (B : 1 < 2+5*i) by lia.
    pose proof (code_divmod 2 i ltac:(lia)) as [Q M].
    change (decode_fuel (S fuel) (2+5*i) = Some (Var i)).
    destruct (2+5*i) as [|[|z]]; [lia|lia|]. cbn [decode_fuel]. now rewrite M, Q.
  - assert (B : 1 < 3+5*fcode p) by lia.
    pose proof (code_divmod 3 (fcode p) ltac:(lia)) as [Q M].
    assert (E : fcode p < fuel) by (simpl in F; lia).
    change (decode_fuel (S fuel) (3+5*fcode p) = Some (Neg p)).
    destruct (3+5*fcode p) as [|[|z]]; [lia|lia|]. cbn [decode_fuel].
    now rewrite M, Q, IHp.
  - pose (k := pack (fcode p1) (fcode p2)).
    assert (B : 1 < 4+5*k) by lia.
    pose proof (code_divmod 4 k ltac:(lia)) as [Q M].
    assert (R : fcode p1 <= k /\ fcode p2 <= k) by (split; [apply pack_left|apply pack_right]).
    change (4+5*k < S fuel) in F.
    assert (E1 : fcode p1 < fuel) by lia. assert (E2 : fcode p2 < fuel) by lia.
    change (decode_fuel (S fuel) (4+5*k) = Some (Con p1 p2)).
    destruct (4+5*k) as [|[|z]]; [lia|lia|]. cbn [decode_fuel].
    rewrite M. cbn [Nat.eqb]. rewrite Q. unfold k; now rewrite pair_codec, IHp1, IHp2.
  - pose (k := pack (fcode p1) (fcode p2)).
    assert (B : 1 < 5+5*k) by lia.
    assert (T : (5+5*k-5)/5 = k) by (replace (5+5*k-5) with (5*k) by lia; rewrite Nat.mul_comm, Nat.div_mul; lia).
    assert (M : (5+5*k) mod 5 = 0) by (rewrite (Nat.mul_comm 5 k), Nat.mod_add, Nat.mod_same; lia).
    assert (R : fcode p1 <= k /\ fcode p2 <= k) by (split; [apply pack_left|apply pack_right]).
    change (5+5*k < S fuel) in F.
    assert (E1 : fcode p1 < fuel) by lia. assert (E2 : fcode p2 < fuel) by lia.
    change (decode_fuel (S fuel) (5+5*k) = Some (Dis p1 p2)).
    destruct (5+5*k) as [|[|z]]; [lia|lia|]. cbn [decode_fuel].
    rewrite M. cbn [Nat.eqb]. rewrite T. unfold k; now rewrite pair_codec, IHp1, IHp2.
Qed.

(* VII-A01-02 *)
Lemma code_roundtrip p : decode (fcode p) = Some p.
Proof.
unfold decode; apply decode_with_fuel; lia.
Qed.
(* Program codes are lists: 0 = end, S(pack instruction tail) = cons.
   The implicit terminal instruction is halt, at any out-of-range pc. *)
Fixpoint instruction (program pc : nat) {struct pc} : nat :=
  match program with 0 => 0 | S t => let '(op,tail) := unpack t in
    match pc with 0 => op | S j => instruction tail j end end.
Fixpoint encode_program (ops : list nat) : nat :=
  match ops with [] => 0 | op :: rest => S (pack op (encode_program rest)) end.
(* VII-A01-03 *)
Lemma instruction_code ops pc : instruction (encode_program ops) pc = nth pc ops 0.
(* Induct on pc and ops; out-of-range instructions halt. *)
Proof.
revert ops; induction pc as [|pc IH]; intros [|op ops]; try reflexivity.
- cbn [encode_program instruction]; now rewrite pair_codec.
- cbn [encode_program instruction]; now rewrite pair_codec, IH.
Qed.
Definition regfile := nat -> nat.
Definition write_reg (r : regfile) i v : regfile :=
  fun j => if Nat.eqb i j then v else r j.
Definition initial (input : nat) : nat * regfile :=
  (0,fun j => if Nat.eqb j 0 then input else 0).
Definition advance (o : stream) program (s : nat * regfile) : option (nat * regfile) :=
  let '(pc,r) := s in let op := instruction program pc in
  let a := op/4 in let '(i,j) := unpack a in
  match op mod 4 with
  | 0 => None
  | 1 => Some (S pc, write_reg r a (S (r a)))
  | 2 => match r i with 0 => Some (j,r) | S k => Some (S pc, write_reg r i k) end
  | _ => Some (S pc, write_reg r j (if o (r i) then 1 else 0))
  end.
Fixpoint run_from (fuel : nat) (o : stream) program (s : nat * regfile) : option nat :=
  match fuel with 0 => None | S t =>
    match advance o program s with None => Some (snd s 0)
    | Some s' => run_from t o program s' end end.
Definition run t o e x := run_from t o e (initial x).
Definition empty_oracle : stream := fun _ => false.
Definition computes (o : stream) (g : nat -> nat) :=
  exists e, forall x, exists t, run t o e x = Some (g x).
Definition bitnum (b : bool) := if b then 1 else 0.
Definition names (P : Pred nat) (o : stream) := forall i, o i = true <-> P i.
Definition relative_decides (o : stream) (P : Pred nat) :=
  exists b : stream, names P b /\ computes o (fun i => bitnum (b i)).
Definition reduces (P K : Pred nat) :=
  exists o : stream, names K o /\ relative_decides o P.
Definition jump (o : stream) : Pred nat := fun e => exists t v, run t o e e = Some v.
Definition haltset := jump empty_oracle.
Definition jump2 (e : nat) := exists o, names haltset o /\ jump o e.
Definition seqcomputable (h : nat -> form) := computes empty_oracle (fun n => fcode (h n)).
Definition effectiveS {W} (a : Obs W) (P : Pred W) :=
  exists h, seqcomputable h /\ settles a P h.
Definition effective_matrix (f : matrix) :=
  computes empty_oracle (fun i => let '(n,k) := unpack i in
    if Nat.leb k n then fcode (f n k) else 0).
Definition limit_num (P : Pred nat) := exists z : nat -> nat -> bool,
  computes empty_oracle (fun i => let '(n,e) := unpack i in bitnum (z n e)) /\
  forall e, exists N, forall n, N <= n -> (z n e = true <-> P e).
Definition singletonObs : Obs nat := fun e j => Nat.eqb e j.
Definition ShoenfieldLimit := forall P : Pred nat, limit_num P <-> reduces P haltset.
Definition JumpSeparation := forall o : stream, ~ relative_decides o (jump o).
