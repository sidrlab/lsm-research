From SURKVII Require Import CompactBridge ExternalJR.
Set Universe Polymorphism.
(* VII-AS01-01 *)
Theorem t09_with_verified_jr {W} (a q : Obs W) :
  DecProp -> CountChoice -> DepChoice -> SigmaCompact a ->
  (agrees_level StableQ a (tagged a q) <-> joint a q).
(* Assemble ONLY after the external chain is closed and audited. *)
Proof.
  intros D C DC Compact'.
  apply (t09_conditional a q D C).
  exact (jr_compact_independent D (fun T R H => C T R H) DC).
  exact Compact'.
Qed.
