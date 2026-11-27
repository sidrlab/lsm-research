(* One-sorted, binary relational profile. *)
Definition hom {A B : Type} (R : A -> A -> Prop) (S : B -> B -> Prop)
  (f : A -> B) : Prop := forall x y, R x y -> S (f x) (f y).
Definition emb {A B : Type} (R : A -> A -> Prop) (S : B -> B -> Prop)
  (f : A -> B) : Prop :=
  (forall x y, f x = f y -> x = y) /\
  (forall x y, R x y <-> S (f x) (f y)).
Definition onto {A B : Type} (f : A -> B) : Prop := forall y, exists x, f x = y.
Definition iso {A B : Type} (R : A -> A -> Prop) (S : B -> B -> Prop)
  (f : A -> B) : Prop := emb R S f /\ onto f.

Theorem hom_id {A : Type} (R : A -> A -> Prop) : hom R R (fun x => x).
Proof. intros x y H; exact H. Qed.
Theorem hom_comp {A B C : Type} (R : A -> A -> Prop) (S : B -> B -> Prop)
  (T : C -> C -> Prop) (f : A -> B) (g : B -> C) :
  hom R S f -> hom S T g -> hom R T (fun x => g (f x)).
Proof. intros Hf Hg x y H; apply Hg, Hf, H. Qed.
Theorem emb_hom {A B : Type} (R : A -> A -> Prop) (S : B -> B -> Prop) (f : A -> B) :
  emb R S f -> hom R S f.
Proof. intros [_ H] x y E; apply (proj1 (H x y)); exact E. Qed.
Theorem emb_comp {A B C : Type} (R : A -> A -> Prop) (S : B -> B -> Prop)
  (T : C -> C -> Prop) (f : A -> B) (g : B -> C) :
  emb R S f -> emb S T g -> emb R T (fun x => g (f x)).
Proof.
  intros [Fi Fr] [Gi Gr]; split.
  - intros x y E; apply Fi, Gi, E.
  - intros x y; split; intro H.
    + apply (proj1 (Gr (f x) (f y))), (proj1 (Fr x y)), H.
    + apply (proj2 (Fr x y)), (proj2 (Gr (f x) (f y))), H.
Qed.
Theorem iso_comp {A B C : Type} (R : A -> A -> Prop) (S : B -> B -> Prop)
  (T : C -> C -> Prop) (f : A -> B) (g : B -> C) :
  iso R S f -> iso S T g -> iso R T (fun x => g (f x)).
Proof.
  intros [F Fs] [G Gs]; split.
  - apply emb_comp with (S := S); assumption.
  - intro z; destruct (Gs z) as [y Hy]; destruct (Fs y) as [x Hx].
    exists x; now rewrite Hx.
Qed.
Definition prod_rel {A B : Type} (R : A -> A -> Prop) (S : B -> B -> Prop)
  (x y : A * B) : Prop := R (fst x) (fst y) /\ S (snd x) (snd y).
Theorem prod_left {A B : Type} (R : A -> A -> Prop) (S : B -> B -> Prop) :
  hom (prod_rel R S) R (@fst A B).
Proof. intros x y [H _]; exact H. Qed.
Theorem prod_right {A B : Type} (R : A -> A -> Prop) (S : B -> B -> Prop) :
  hom (prod_rel R S) S (@snd A B).
Proof. intros x y [_ H]; exact H. Qed.
Theorem prod_pair {P A B : Type} (Q : P -> P -> Prop) (R : A -> A -> Prop)
  (S : B -> B -> Prop) (f : P -> A) (g : P -> B) :
  hom Q R f -> hom Q S g -> hom Q (prod_rel R S) (fun x => (f x,g x)).
Proof. intros F G x y H; split; [apply F|apply G]; exact H. Qed.
