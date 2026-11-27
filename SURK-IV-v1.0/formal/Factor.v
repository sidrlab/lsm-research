From Stdlib Require Import Lists.List.
From SURKIV Require Import Invariant.
Import ListNotations.
Set Universe Polymorphism.

Definition kernel {X Y} (h : X -> Y) : rel := fun x y => h x = h y.

Lemma kernel_eqv {X Y} (h : X -> Y) : eqv (kernel h).
Proof. unfold eqv, kernel. repeat split; congruence. Qed.

Theorem invariant_function {X Z} (D : @rel X) (h : X -> Z) :
  sub D (kernel h) <-> sub (cl D) (kernel h).
Proof.
  split; [apply cl_least, kernel_eqv |].
  intros H x y d. apply H, ce, d.
Qed.

(* Maps out of the quotient setoid are respectful functions on X.
   Pointwise equality needs no functional extensionality. *)
Theorem setoid_factor {X Z} (D : @rel X) (h : X -> Z) :
  sub D (kernel h) <->
  exists H : X -> Z, sub (cl D) (kernel H) /\
    (forall x, H x = h x) /\
    forall G, (forall x, G x = h x) -> forall x, G x = H x.
Proof.
  split.
  - intro E. exists h. split; [exact (proj1 (invariant_function D h) E) | auto].
  - intros [H [stableH [comm _]]] x y d.
    unfold kernel. rewrite <- (comm x), <- (comm y). apply stableH, ce, d.
Qed.

Section Quotient.
Context {X Q Z : Type} (q : X -> Q) (h : X -> Z).
Definition factor_graph u z := exists x, q x = u /\ h x = z.

Theorem factor_graph_unique :
  (forall u, exists x, q x = u) -> sub (kernel q) (kernel h) ->
  forall u, exists! z, factor_graph u z.
Proof.
  intros onto respects u. destruct (onto u) as [x Hx]. exists (h x). split.
  - exists x. auto.
  - intros z [y [Hy <-]]. apply respects. unfold kernel. congruence.
Qed.

Theorem factor_with_representative (s : Q -> X) :
  (forall u, q (s u) = u) -> sub (kernel q) (kernel h) ->
  exists H : Q -> Z, (forall x, H (q x) = h x) /\
    forall G, (forall x, G (q x) = h x) -> forall u, G u = H u.
Proof.
  intros section respects. exists (fun u => h (s u)). split.
  - intro x. apply respects, section.
  - intros G comm u. rewrite <- (comm (s u)), section. reflexivity.
Qed.

(* With exact kernel, the graph induces a bijection onto the image of h. *)
Theorem complete_invariant_graph :
  (forall u, exists x, q x = u) ->
  (forall x y, q x = q y <-> h x = h y) ->
  (forall u, exists! z, factor_graph u z) /\
  (forall z, (exists x, h x = z) -> exists! u, factor_graph u z).
Proof.
  intros onto exact_kernel. split.
  - apply factor_graph_unique; [exact onto | intros x y; apply exact_kernel].
  - intros z [x <-]. exists (q x). split; [exists x; auto |].
    intros u [y [<- Hy]]. apply exact_kernel. symmetry; exact Hy.
Qed.
End Quotient.

(* A list of length n represents an n-tuple. The construction works
   for predicates on lists of any length, including the empty tuple. *)
Section Relations.
Context {X Q : Type} (q : X -> Q).

Lemma tuple_kernel xs ys :
  Forall2 (kernel q) xs ys <-> map q xs = map q ys.
Proof.
  split.
  - intro E. induction E; simpl; unfold kernel in *; congruence.
  - revert ys. induction xs as [|x xs IH]; intros [|y ys] E; simpl in E;
      try discriminate; constructor; inversion E; auto.
Qed.

Theorem tuple_exact_factor (R : list X -> Prop) :
  (forall xs ys, Forall2 (kernel q) xs ys -> (R xs <-> R ys)) <->
  exists S : list Q -> Prop, forall xs, R xs <-> S (map q xs).
Proof.
  split.
  - intro stableR. exists (fun us => exists xs, map q xs = us /\ R xs).
    intro xs. split; [intro H; exists xs; auto |].
    intros [ys [E H]]. apply (proj1 (stableR ys xs (proj2 (tuple_kernel ys xs) E))), H.
  - intros [S exactR] xs ys E. apply tuple_kernel in E.
    rewrite (exactR xs), (exactR ys), E. tauto.
Qed.

Definition exact_binary (R : @rel X) (S : @rel Q) :=
  forall x y, R x y <-> S (q x) (q y).

Theorem binary_exact_factor R :
  sat (kernel q) R <-> exists S, exact_binary R S.
Proof.
  split.
  - intro H. exists (fun u v => exists x y, q x = u /\ q y = v /\ R x y).
    intros x y. split; [intro E; exists x,y; auto |].
    intros [a [b [A [B E]]]]. apply (proj1 (H a x b y A B)), E.
  - intros [S H] x x' y y' E F. unfold kernel in *.
    rewrite (H x y), (H x' y'), E, F. tauto.
Qed.

Theorem binary_factor_unique R S T :
  (forall u, exists x, q x = u) -> exact_binary R S -> exact_binary R T ->
  forall u v, S u v <-> T u v.
Proof.
  intros onto HS HT u v. destruct (onto u) as [x <-], (onto v) as [y <-].
  specialize (HS x y). specialize (HT x y). tauto.
Qed.
End Relations.

Theorem tuple_factor_unique {X Q} (q : X -> Q) (R : list X -> Prop)
  (S T : list Q -> Prop) :
  (forall u, exists x, q x = u) ->
  (forall xs, R xs <-> S (map q xs)) -> (forall xs, R xs <-> T (map q xs)) ->
  forall us, S us <-> T us.
Proof.
  intros onto HS HT us.
  assert (lift : exists xs, map q xs = us).
  { induction us as [|u us [xs <-]]; [exists []; reflexivity |].
    destruct (onto u) as [x <-]. exists (x :: xs). reflexivity. }
  destruct lift as [xs <-]. specialize (HS xs); specialize (HT xs); tauto.
Qed.
