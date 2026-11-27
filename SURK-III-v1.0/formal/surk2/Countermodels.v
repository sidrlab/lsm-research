From SURKII Require Import Interpretations Common.
Definition first (p : bool * bool) := fst p.
Definition second (p : bool * bool) := snd p.
Theorem incomparable_observations : ~ refines first second /\ ~ refines second first.
Proof.
  split; intro H.
  - specialize (H (false,false) (false,true) eq_refl); discriminate H.
  - specialize (H (false,false) (true,false) eq_refl); discriminate H.
Qed.
Theorem independent_common_total : forall x y : bool * bool,
  common (ker first) (ker second) x y.
Proof.
  intros [a b] [c d]. eapply c_trans with (y := (a,d)).
  - apply c_left; reflexivity.
  - apply c_right; reflexivity.
Qed.
Theorem static_not_dynamic : exists x y : bool * bool,
  ker first x y /\ ~ ker first (snd x, fst x) (snd y, fst y).
Proof. exists (false,false), (false,true); split; [reflexivity|discriminate]. Qed.
