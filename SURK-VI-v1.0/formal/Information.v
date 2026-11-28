From Stdlib Require Import Bool Arith.PeanoNat ZArith QArith.
From SURKVI Require Import Examples.

Local Open Scope Q_scope.
Definition fair_world := (bool * bool)%type.

Definition fair_mean (f : fair_world -> Q) : Q :=
  (f (false,false) + f (false,true) + f (true,false) + f (true,true)) / 4.

Definition probability (event : fair_world -> bool) : Q :=
  fair_mean (fun w => if event w then 1 else 0).

Definition equality_decision (A : Type) := forall x y : A, {x = y} + {x <> y}.

Definition pair_decision {A B} (ea : equality_decision A) (eb : equality_decision B) :
  equality_decision (A * B).
Proof. unfold equality_decision. decide equality. Defined.

Definition same_value {A} (ea : equality_decision A) (x y : A) :=
  if ea x y then true else false.

Definition event_mass {A} (ea : equality_decision A) (f : fair_world -> A) (x : A) :=
  probability (fun w => same_value ea (f w) x).

Definition observe_pair {A B} (f : fair_world -> A) (g : fair_world -> B) :=
  fun w => (f w, g w).

Definition observe_world (w : fair_world) := w.
Definition observe_xor (w : fair_world) := xor_value false true (fst w) (snd w).
Definition observe_sum (w : fair_world) : nat :=
  bit_sum 0%nat 1%nat Nat.add (fst w) (snd w).

Theorem c06_fair_independent_bits a s :
  event_mass (pair_decision bool_dec bool_dec) observe_world (a,s) == 1#4 /\
  event_mass bool_dec fst a == 1#2 /\ event_mass bool_dec snd s == 1#2 /\
  event_mass (pair_decision bool_dec bool_dec) observe_world (a,s) ==
    event_mass bool_dec fst a * event_mass bool_dec snd s.
Proof. destruct a, s; repeat split; reflexivity. Qed.

Theorem c06_positive_probability_law :
  probability (fun _ => true) == 1 /\
  forall w, 0 < event_mass (pair_decision bool_dec bool_dec) observe_world w.
Proof. split; [reflexivity | intros [[|] [|]]; reflexivity]. Qed.

Theorem c06_target_marginals :
  (forall b, event_mass bool_dec observe_xor b == 1#2) /\
  event_mass Nat.eq_dec observe_sum 0%nat == 1#4 /\
  event_mass Nat.eq_dec observe_sum 1%nat == 1#2 /\
  event_mass Nat.eq_dec observe_sum 2%nat == 1#4.
Proof. split; [intros [|]; reflexivity | repeat split; reflexivity]. Qed.

(* Among the nonempty events on four equiprobable atoms, masses 1, 1/2,
   and 1/4 are inverse powers of two. The fourth possibility, 3/4, has
   nonintegral surprisal. None signals that the exact rational profile
   cannot evaluate an observation involving that mass. *)
Definition dyadic_surprisal (p : Q) : option nat :=
  if Qeq_bool p 1 then Some 0%nat else
  if Qeq_bool p (1#2) then Some 1%nat else
  if Qeq_bool p (1#4) then Some 2%nat else None.

Lemma dyadic_surprisal_exact p k :
  dyadic_surprisal p = Some k -> p * 2 ^ (Z.of_nat k) == 1.
Proof.
  unfold dyadic_surprisal.
  destruct (Qeq_bool p 1) eqn:E1.
  - intros [= <-]. rewrite (Qeq_bool_eq _ _ E1); reflexivity.
  - destruct (Qeq_bool p (1#2)) eqn:E2.
    + intros [= <-]. rewrite (Qeq_bool_eq _ _ E2); reflexivity.
    + destruct (Qeq_bool p (1#4)) eqn:E4; try discriminate.
      intros [= <-]. rewrite (Qeq_bool_eq _ _ E4); reflexivity.
Qed.

(* Shannon entropy is E[-log2(P(f=f(w)))]. Average over worlds, so each
   observed value occurs with its true multiplicity. *)
Definition shannon_entropy {A} (ea : equality_decision A) (f : fair_world -> A) : option Q :=
  let bits := fun w => dyadic_surprisal (event_mass ea f (f w)) in
  match bits (false,false), bits (false,true), bits (true,false), bits (true,true) with
  | Some a, Some b, Some c, Some d =>
      Some (Qred (inject_Z (Z.of_nat (a+b+c+d)) / 4))
  | _, _, _, _ => None
  end.

Definition mutual_information {A B} (ea : equality_decision A) (eb : equality_decision B)
    (f : fair_world -> A) (g : fair_world -> B) : option Q :=
  match shannon_entropy ea f, shannon_entropy eb g,
        shannon_entropy (pair_decision ea eb) (observe_pair f g) with
  | Some hf, Some hg, Some hfg => Some (Qred (hf + hg - hfg))
  | _, _, _ => None
  end.

(* Every successful computation is an expectation of exact base-two
   surprisals of the observed values. In particular the finite lookup
   never rounds a logarithm. *)
Theorem shannon_entropy_certificate {A} ea (f : fair_world -> A) h :
  shannon_entropy ea f = Some h ->
  exists bits : fair_world -> nat,
    (forall w, event_mass ea f (f w) * 2 ^ Z.of_nat (bits w) == 1) /\
    h == fair_mean (fun w => inject_Z (Z.of_nat (bits w))).
Proof.
  unfold shannon_entropy.
  destruct (dyadic_surprisal (event_mass ea f (f (false,false)))) as [ff|] eqn:E00;
    try discriminate.
  destruct (dyadic_surprisal (event_mass ea f (f (false,true)))) as [ft|] eqn:E01;
    try discriminate.
  destruct (dyadic_surprisal (event_mass ea f (f (true,false)))) as [tf|] eqn:E10;
    try discriminate.
  destruct (dyadic_surprisal (event_mass ea f (f (true,true)))) as [tt|] eqn:E11;
    try discriminate.
  intros [= <-].
  exists (fun w => match w with (false,false) => ff | (false,true) => ft
                             | (true,false) => tf | (true,true) => tt end).
  split.
  - intros [[|] [|]]; apply dyadic_surprisal_exact; assumption.
  - change (Qred (inject_Z (Z.of_nat (ff + ft + tf + tt)) / 4) ==
            (inject_Z (Z.of_nat ff) + inject_Z (Z.of_nat ft) +
             inject_Z (Z.of_nat tf) + inject_Z (Z.of_nat tt)) / 4).
    rewrite !Nat2Z.inj_add, !inject_Z_plus. apply Qred_correct.
Qed.

(* AND has a fiber of mass 3/4. This input exercises propagation of the
   unsupported logarithm through both entropy and mutual information. *)
Theorem nonintegral_surprisal_propagates :
  let conjunction := fun w : fair_world => andb (fst w) (snd w) in
  event_mass bool_dec conjunction false == 3#4 /\
  shannon_entropy bool_dec conjunction = None /\
  mutual_information bool_dec bool_dec fst conjunction = None.
Proof. repeat split; reflexivity. Qed.

Theorem c06_xor_mutual_information :
  mutual_information bool_dec bool_dec fst observe_xor = Some 0 /\
  mutual_information bool_dec bool_dec snd observe_xor = Some 0 /\
  mutual_information (pair_decision bool_dec bool_dec) bool_dec
                     observe_world observe_xor = Some 1.
Proof. repeat split; reflexivity. Qed.

Theorem c06_sum_mutual_information :
  mutual_information bool_dec Nat.eq_dec fst observe_sum = Some (1#2) /\
  mutual_information bool_dec Nat.eq_dec snd observe_sum = Some (1#2) /\
  mutual_information (pair_decision bool_dec bool_dec) Nat.eq_dec
                     observe_world observe_sum = Some (3#2).
Proof. repeat split; reflexivity. Qed.
