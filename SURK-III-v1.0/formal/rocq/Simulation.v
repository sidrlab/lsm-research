From GSF Require Import System Reach.
Definition sim {X Y L : Type} (A : TS X L) (B : TS Y L)
    (f : X -> Y) : Prop :=
  (forall x, initial A x -> initial B (f x)) /\
  (forall x a y, step A x a y -> step B (f x) a (f y)).

Theorem T02_compose {X Y Z L : Type}
    (A : TS X L) (B : TS Y L) (C : TS Z L)
    (f : X -> Y) (g : Y -> Z) :
  sim A B f -> sim B C g -> sim A C (fun x => g (f x)).
Proof.
  intros [Hi Hs] [Gi Gs]. split.
  - intros x H. exact (Gi _ (Hi _ H)).
  - intros x a y H. exact (Gs _ _ _ (Hs _ _ _ H)).
Qed.

Theorem reachable_sim {X Y L : Type} (A : TS X L) (B : TS Y L)
    (f : X -> Y) : sim A B f -> forall x, reachable A x -> reachable B (f x).
Proof.
  intros [Hi Hs] x Hr.
  induction Hr as [x Hx | x a y Hr IH Hxy].
  - apply reach_initial. exact (Hi _ Hx).
  - eapply reach_step; [exact IH | exact (Hs _ _ _ Hxy)].
Qed.

Theorem T02_transfer {X Y L : Type} (A : TS X L) (B : TS Y L)
    (f : X -> Y) (J : Y -> Prop) :
  sim A B f -> (forall y, reachable B y -> J y) ->
  forall x, reachable A x -> J (f x).
Proof.
  intros Hsim HJ x Hr. apply HJ. exact (reachable_sim A B f Hsim x Hr).
Qed.
