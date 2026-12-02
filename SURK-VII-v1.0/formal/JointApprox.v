From SURKVII Require Export Substitution Levels.
From Stdlib Require Import Lia.
Set Universe Polymorphism.
Definition coherent {W} (a : Obs W) (f : matrix) m : Pred W := fun w =>
  forall r s k, m <= r -> m <= s -> k <= r -> k <= s ->
  ev (f r k) (a w) = ev (f s k) (a w).
Definition FiniteCover {W} (a q : Obs W) :=
  exists K : nat -> Pred W,
    (forall m, ClosedQ a (K m)) /\ (forall m, inclP (K m) (K (S m))) /\
    (forall w, exists m, K m w) /\
    (forall m k, exists b : form, forall w, K m w -> ev b (a w) = q w k).
Definition Ambient {W} (a q : Obs W) :=
  exists G : nat -> stream -> stream,
    (forall m x k, exists t, forall y, pref t x y -> G m x k = G m y k) /\
    forall w, exists M, forall m, M <= m -> eqs (G m (a w)) (q w).
Lemma choice_matrix (C : CountChoice) {T : Type} (R : nat -> nat -> T -> Prop) :
  (forall m k, exists t, R m k t) ->
  exists f : nat -> nat -> T, forall m k, R m k (f m k).
Proof.
  intro H. apply (C (nat -> T) (fun m f => forall k, R m k (f k))).
  intro m; apply (C T (R m)), H.
Qed.
Lemma increasing_mono {W} (K : nat -> Pred W) :
  (forall m, inclP (K m) (K (S m))) ->
  forall m n, m <= n -> inclP (K m) (K n).
Proof. intros E m n L. induction L; [firstorder|]. intros w W'; apply E, IHL, W'. Qed.

(* VII-J02-01 *)
Lemma coherent_closed {W} (a : Obs W) f m : DecProp -> ClosedQ a (coherent a f m).
(* Extract a failing finite triple classically. Locality of its TWO formulas
   witnesses an open complement. No continuity of q is used. *)
Proof.
intros D w _ E. unfold negP, coherent in E.
destruct (not_all_dec D _ E) as [r R].
destruct (not_all_dec D _ R) as [s S'].
destruct (not_all_dec D _ S') as [k K].
assert (B : m <= r /\ m <= s /\ k <= r /\ k <= s).
{ repeat split; apply (Nat.le_ngt); intro L; apply K; intros; lia. }
destruct B as [A [B [C F]]].
exists (Nat.max (horizon (f r k)) (horizon (f s k))).
intros v _ H J. apply K; intros.
rewrite (finite_horizon (f r k) (a w) (a v)), (finite_horizon (f s k) (a w) (a v)).
- apply J; auto.
- eapply pref_weaken; [|exact H]; lia.
- eapply pref_weaken; [|exact H]; lia.
Qed.
(* VII-J02-02 *)
Lemma coherent_exact {W} (a q : Obs W) f : good a q f -> forall m k w,
  coherent a f m w -> ev (f (Nat.max m k) k) (a w) = q w k.
(* Compare the chosen row with max(m,k,N(w)); bounds matter at k=m. *)
Proof.
intros G m k w C. destruct (G w) as [n N].
pose (r := Nat.max m k). pose (s := Nat.max r n).
change (ev (f r k) (a w) = q w k).
rewrite (C r s k) by (unfold s, r; lia).
apply N; unfold s, r; lia.
Qed.
(* VII-J02-03 *)
Lemma joint_cover {W} (a q : Obs W) : DecProp -> joint a q -> FiniteCover a q.
Proof.
intros D [f G]. exists (coherent a f). split.
- intro m; apply coherent_closed, D.
- split.
  + intros m w H r s k R S' K L; apply H; lia.
  + split.
    * intro w; destruct (G w) as [n N]; exists n.
      intros r s k R S' K L; now rewrite N, N.
    * intros m k; exists (f (Nat.max m k) k); intros w; apply (coherent_exact a q f G).
Qed.
(* VII-J02-04 *)
Lemma cover_joint {W} (a q : Obs W) : CountChoice -> FiniteCover a q -> joint a q.
(* Choose codes for all (m,k), then use n-th cover member after first entry.
   Flatten the pair index, or apply countable choice twice. *)
Proof.
intros C [K [_ [M [A B]]]].
destruct (choice_matrix C _ B) as [f F]. exists f.
intro w. destruct (A w) as [n N]; exists n. intros m k L _.
apply F, (increasing_mono K M n m L w N).
Qed.
(* VII-J02-05 *)
Lemma joint_ambient {W} (a q : Obs W) : joint a q -> Ambient a q.
(* G m x k := ev (f (max m k) k) x on the ENTIRE Cantor cube. *)
Proof.
intros [f H]. exists (fun m x k => ev (f (Nat.max m k) k) x). split.
- intros m x k; exists (horizon (f (Nat.max m k) k)); apply finite_horizon.
- intro w; destruct (H w) as [n N]; exists n; intros m M k; apply N; lia.
Qed.
(* VII-J02-06 *)
Lemma ambient_joint {W} (a q : Obs W) : DecProp -> CountChoice ->
  Ambient a q -> joint a q.
(* Each coordinate is continuous on the compact full cube. compact_local_table
   produces a finite formula for each pair (n,k), then choose the family. *)
Proof.
intros D C [G [H J]].
assert (E : forall n k, exists p, forall x, ev p x = G n x k).
{ intros n k. destruct (compact_local_table full whole (fun x => G n x k) D
    (compact_full_stream D)) as [p P].
  - intros x _; destruct (H n x k) as [t T]; exists t; intros y _; apply T.
  - exists p; intro x; apply (P x I). }
destruct (choice_matrix C _ E) as [f F]. exists f.
intro w; destruct (J w) as [n N]; exists n. intros m k M _.
rewrite F; apply N; exact M.
Qed.
Definition prefix_uniform {W} (a q : Obs W) (K : Pred W) :=
  forall d, exists m, forall w v, K w -> K v -> pref m (a w) (a v) ->
    pref d (q w) (q v).
(* VII-J02-07 *)
Lemma uniform_piece {W} (a q : Obs W) K : DecProp ->
  (prefix_uniform a q K <-> forall k, exists b : form,
    forall w, K w -> ev b (a w) = q w k).
(* For output length d take the finite maximum of d formula horizons;
   conversely, prefix length S k yields one table for coordinate k. *)
Proof.
intro D; split.
- intros H k. destruct (H (S k)) as [n N].
  apply (finite_from_uniform a K (fun w => q w k) n); [|exact D].
  intros w v A B P; apply (N w v A B P k); lia.
- intros H d.
  assert (B : forall k, k < d -> exists m, forall n, m <= n ->
    forall w v, K w -> K v -> pref n (a w) (a v) -> q w k = q v k).
  { intros k _; destruct (H k) as [p P]; exists (horizon p).
    intros n N w v A C E. rewrite <- (P w A), <- (P v C).
    apply finite_horizon. eapply pref_weaken; eauto. }
  destruct (finite_bound _ d B) as [n N]. exists n.
  intros w v A E F k L; eapply N; eauto.
Qed.
(* VII-J02-08 *)
Theorem t08_three_forms {W} (a q : Obs W) : DecProp -> CountChoice ->
  (joint a q <-> FiniteCover a q) /\ (joint a q <-> Ambient a q).
Proof.
intros D C; split; split; auto using joint_cover, cover_joint, joint_ambient, ambient_joint.
Qed.
