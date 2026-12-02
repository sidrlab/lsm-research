# PD-14 — C32/C33 and CE05-E: concrete cost-game instances

Status DRAFT, no Rocq elaboration or execution. Frozen source: COUNTERMODELS C32/C33, LSM-N04 T39, review CE05-E.

- NatCost carrier and operations made transparent separately from draft proof fields; avoids opaque type C NatCost blocking finite-model expressions. Numeric proofs still open.
- CostModels.v.in instantiates actual CostGame.J and update with concrete outcomes, finite actions, explicit goals and boolean decision interfaces. The aliases are candidates; verify actual Section argument order in isolated Rocq.
- C32: horizon counts strict readout growth, not actions. Cheap root branch costs 1 and gives same evaluation profile as Expensive; cannot guarantee second growth. Expensive costs 2, calibration 1, second mount 1. Signatures assert J=1 for one growth when action bound ≥1; J=4 for two when action bound ≥3; ∞ below 3. No arithmetic-only substitute for game optimality. Old square plus leaf must still be linked to C28/T38.
- C33: two actual initial actions from zero cost yield I33a and I33b under same constant observation and public state. One forced final action has world-correlated price. Values 2/4, initial optimum 2. This is an exact-state counterexample to global max + posterior.
- CE05-E: instantiate optional ell with absence distinct from zero, same ell but different Goal and J_0. No transition needed; this isolates terminal condition from transition/admissibility invariance.

Decisions: keep full T39 exact state and finite action list; finite boolean reflectors supply transparent decision paths. No extra source assumptions or new accepted claims. All obligations for actual type checking and proofs remain open. Next: C28 explicit read/mount and resource/graph model; CE05-D countable chain.

SHA: commit introducing this file.