From Stdlib Require Import ZArith Lia.
Open Scope Z_scope.
Set Universe Polymorphism.
Section Additivity.
Context {A S : Type}.
Definition additive (E : A -> S -> Prop) (F : A -> S -> Z) :=
 exists u : A -> Z, exists v : S -> Z,
 forall a s, E a s -> F a s = u a + v s.
Definition rectangle (F : A -> S -> Z) a b s t :=
 F a s - F a t - F b s + F b t.
Theorem rectangle_necessary E F :
 additive E F -> forall a b s t, E a s -> E a t -> E b s -> E b t ->
 rectangle F a b s t = 0.
Proof.
 intros [u [v H]] a b s t H1 H2 H3 H4.
 unfold rectangle. rewrite (H a s H1),(H a t H2),(H b s H3),(H b t H4). lia.
Qed.
Theorem full_rectangle (F : A -> S -> Z) a0 s0 :
 additive (fun _ _ => True) F <->
 forall a s, rectangle F a a0 s s0 = 0.
Proof.
 split.
 - intros H a s. apply (rectangle_necessary _ _ H); trivial.
 - intro H. exists (fun a => F a s0), (fun s => F a0 s - F a0 s0).
   intros a s _. specialize (H a s). unfold rectangle in H. lia.
Qed.
Theorem additive_restrict (E D : A -> S -> Prop) F :
 (forall a s, D a s -> E a s) -> additive E F -> additive D F.
Proof.
 intros H [u [v K]]. exists u,v. intros a s HD. apply K,H,HD.
Qed.
Theorem left_additive E F (u : A -> Z) :
 (forall a s, E a s -> F a s = u a) -> additive E F.
Proof. intro H. exists u,(fun _ => 0). intros a s HE. rewrite (H a s HE); lia. Qed.
Theorem right_additive E F (v : S -> Z) :
 (forall a s, E a s -> F a s = v s) -> additive E F.
Proof. intro H. exists (fun _ => 0),v. intros a s HE. rewrite (H a s HE); lia. Qed.
Theorem same_residual (F G : A -> S -> Z) a0 s0 :
 (forall a s, rectangle F a a0 s s0 = rectangle G a a0 s s0) <->
 additive (fun _ _ => True) (fun a s => F a s - G a s).
Proof.
 split.
 - intro H. apply (proj2 (full_rectangle _ a0 s0)).
   intros a s; specialize (H a s); unfold rectangle in *; lia.
 - intros H a s. pose proof (proj1 (full_rectangle _ a0 s0) H a s) as K.
   unfold rectangle in *; lia.
Qed.
End Additivity.

Section Compression.
Context {A S B T : Type} (f : A -> B) (g : S -> T).
Theorem additive_pullback (E : A -> S -> Prop) (D : B -> T -> Prop)
 (F : A -> S -> Z) (G : B -> T -> Z) :
 (forall a s, E a s -> D (f a) (g s)) ->
 (forall a s, E a s -> F a s = G (f a) (g s)) ->
 additive D G -> additive E F.
Proof.
 intros H K [u [v L]]. exists (fun a => u (f a)),(fun s => v (g s)).
 intros a s E0. rewrite (K a s E0). apply L,H,E0.
Qed.
End Compression.

Section Walk.
Context {V : Type} (edge : V -> V -> Z -> Prop).
(* A walk can traverse each given oriented edge in either direction. *)
Inductive walk : V -> V -> Z -> Prop :=
| empty_walk : forall x, walk x x 0
| forward_walk : forall x y z c d, edge x y c -> walk y z d -> walk x z (c+d)
| backward_walk : forall x y z c d, edge y x c -> walk y z d -> walk x z (-c+d).
Theorem potential_walk (p : V -> Z) :
 (forall x y c, edge x y c -> c = p y - p x) ->
 forall x y c, walk x y c -> c = p y - p x.
Proof. intros H x y c W; induction W; try lia;
  match goal with E : edge _ _ _ |- _ => specialize (H _ _ _ E); lia end.
Qed.
Theorem potential_closed (p : V -> Z) :
 (forall x y c, edge x y c -> c = p y - p x) ->
 forall x c, walk x x c -> c=0.
Proof. intros H x c W. pose proof (potential_walk p H x x c W); lia. Qed.
(* Given path sums independent of choice, a supplied rooted path to every
   vertex yields a potential; no global choice axiom is introduced. *)
Theorem rooted_potential (r : V) (p : V -> Z) :
 (forall x, walk x r (-p x)) ->
 (forall x y c d, walk x y c -> walk x y d -> c=d) ->
 forall x y c, edge x y c -> c = p y - p x.
Proof.
 intros H K x y c E.
 pose proof (forward_walk x y r c (-p y) E (H y)) as W.
 pose proof (K x r _ _ W (H x)) as Q. lia.
Qed.
End Walk.
