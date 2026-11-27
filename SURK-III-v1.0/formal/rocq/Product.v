From Coq Require Import Lists.List.
From GSF Require Import System.
Definition product {X Y L M : Type} (A : TS X L) (B : TS Y M) : TS (X*Y) (L*M) :=
  {| initial := fun p => initial A (fst p) /\ initial B (snd p);
     step := fun p a q => step A (fst p) (fst a) (fst q) /\
                          step B (snd p) (snd a) (snd q) |}.
Definition assoc {X Y Z : Type} (p : (X*Y)*Z) : X*(Y*Z) :=
  (fst (fst p), (snd (fst p), snd p)).
Definition unassoc {X Y Z : Type} (p : X*(Y*Z)) : (X*Y)*Z :=
  ((fst p, fst (snd p)), snd (snd p)).
Lemma assoc_inverse {X Y Z : Type} :
  (forall p : (X*Y)*Z, unassoc (assoc p) = p) /\
  (forall p : X*(Y*Z), assoc (unassoc p) = p).
Proof. split; [intros [[x y] z] | intros [x [y z]]]; reflexivity. Qed.

Theorem T05_initial {X Y Z L M N : Type}
    (A : TS X L) (B : TS Y M) (C : TS Z N) :
  forall p, initial (product (product A B) C) p <->
            initial (product A (product B C)) (assoc p).
Proof.
  intros [[x y] z]. simpl. split; [intros [[Ha Hb] Hc] | intros [Ha [Hb Hc]]];
    repeat split; assumption.
Qed.
Theorem T05_step {X Y Z L M N : Type}
    (A : TS X L) (B : TS Y M) (C : TS Z N) :
  forall p a q, step (product (product A B) C) p a q <->
                step (product A (product B C)) (assoc p) (assoc a) (assoc q).
Proof.
  intros [[x y] z] [[l m] n] [[x' y'] z']. simpl.
  split; [intros [[Ha Hb] Hc] | intros [Ha [Hb Hc]]]; repeat split; assumption.
Qed.

(* Independent structural namespaces: tagged disjoint sums. *)
Definition sum_assoc {A B C : Type} (v : (A+B)+C) : A+(B+C) :=
  match v with inl (inl a) => inl a | inl (inr b) => inr (inl b) | inr c => inr (inr c) end.
Definition sum_unassoc {A B C : Type} (v : A+(B+C)) : (A+B)+C :=
  match v with inl a => inl (inl a) | inr (inl b) => inl (inr b) | inr (inr c) => inr c end.
Lemma sum_inverse {A B C : Type} :
  (forall v : (A+B)+C, sum_unassoc (sum_assoc v) = v) /\
  (forall v : A+(B+C), sum_assoc (sum_unassoc v) = v).
Proof. split; [intros [[a|b]|c] | intros [a|[b|c]]]; reflexivity. Qed.

Definition tagged_relation {P Q X Y K H : Type}
    (ra : X -> K -> list P -> Prop) (rb : Y -> H -> list Q -> Prop)
    (s : X*Y) (k : K+H) (ps : list (P+Q)) : Prop :=
  match k with
  | inl a => exists xs, ra (fst s) a xs /\ map (@inl P Q) xs = ps
  | inr b => exists ys, rb (snd s) b ys /\ map (@inr P Q) ys = ps
  end.

(* Transport of each independent leaf's tagged part tuple. *)
Lemma T05_tag_A {A B C : Type} (xs : list A) :
  map (@sum_assoc A B C) (map (fun a => inl (inl a)) xs) = map (@inl A (B+C)) xs.
Proof. induction xs; simpl; [reflexivity | now rewrite IHxs]. Qed.
Lemma T05_tag_B {A B C : Type} (xs : list B) :
  map (@sum_assoc A B C) (map (fun b => inl (inr b)) xs) = map (fun b => inr (inl b)) xs.
Proof. induction xs; simpl; [reflexivity | now rewrite IHxs]. Qed.
Lemma T05_tag_C {A B C : Type} (xs : list C) :
  map (@sum_assoc A B C) (map (@inr (A+B) C) xs) = map (fun c => inr (inr c)) xs.
Proof. induction xs; simpl; [reflexivity | now rewrite IHxs]. Qed.
