(* Join the two independently compiled branches. *)
From SURKVII Require Import Effective Limit.
Set Universe Polymorphism.

(* VII-AS01-02 *)
Theorem c10_with_verified_jumps : DecProp ->
  (effectiveS singletonObs haltset /\ ~ relative_decides empty_oracle haltset) /\
  (LocalQ singletonObs jump2 /\ ~ effectiveS singletonObs jump2).
Proof. intro D; exact (c10_conditional D (shoenfield_independent D) jump_strict_independent). Qed.
