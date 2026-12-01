# PD-25 — explicit graph premises and C17 coupled semantics

Status OPEN / PARTIAL DESIGN. Parent 7a027722d7a5900dc47c3c086f4d6c327cbeb86e. No Rocq, compilation or proof verification.

## Source clauses and candidate changes

- T33 (LSM-N01 §VIII-T33): graph rank depends on a complete duplicate-free vertex enumeration; reachable equivalence must be decided with explicit equality and finite coverage. GraphRank.connected_dec previously omitted both from its type when Admitted generalized the Section. They are now explicit in the helper, and the enumeration NoDup premise is explicit in rank and forest theorems. Added extension to maximal forest, prefix feasibility, uniqueness for distinct positive nat weights and signed integer positive-stock greedy optimum. The source permits nonpositive weights and possibly tied optima. Uniqueness is equality of edge sets, not lists. General ordered additive weights still need an exchange proof and explicit domain.
- T32/T35: GraphFactors.conn_dec now receives local finite equality and enumeration coverage. FiniteStructure records exact source finite graph hypotheses (carrier, edges, stock, orientation, same-side pairs). LocalStructure adds nondead and singleton saturation/stability; theorem signatures expose these local premises. This is not a theorem that arbitrary equivalences preserve cycles or dynamics. Full_factor currently uses relations, stable labelled successors and cycles; need actual future/belief and certificate bridge before full acceptance.
- T38: ExactDynamics.T38_relation_unique and T38_semantic_factor previously relied on Section surjectivity used only in proof/comment. Without surjectivity, e.g. empty source and singleton target, stable is vacuous, but unique target metadata is false; two distinct predicates on an unrealized target tuple may both satisfy the pullback. Surjectivity is now explicit. The horizon bridge also explicitly requires a nonempty successor for enabled actions. No source defect found.
- C17 / T27 (FOUNDATIONS T27; COUNTERMODELS C17): added weight pullback, exact pairing and nonzero cycle witness over one arbitrary Field; actual two-phase vertex-of-edge-state map with only increment, public (phase,right endpoint), and exact successor reflection. The graph projection is fixed. Leaf distinguishability cannot factor. Added separate strict epistemic gain from constant initial observation with no functional gain or structural preservation. Need compose explicit phase interface with exact belief/game transfer and Dual.T20. C16 original flag model retained.

## Logical audit

All newly necessary assumptions are local signature binders, not global axioms. The new helpers still have admitted proof holes and may have inferred-argument/notation problems. In particular validate all callers after parameterization; no isolated Rocq available in this session. The finite graph rank computation has no meaning on a duplicate vertex list: adding repeated isolated vertex entries can inflate |vs|-#components without adding edges. The fix enforces the source profile instead of weakening it.

## Status

33 templates, 72 registered IDs, no semantic acceptance and no proof count increase. Remaining C23/C26 actual finite graph instantiations, other C-model bridges, general T33 weights, T32/T35 exact belief/certificates, T37–T39 full clause audit, T01–T27 and O-REUSE/O-ELAB. No changes to frozen theory or protected corpus; H10/H10-L preserved, H09/N01/N04 remain OPEN. No mechanization or independent review readiness asserted.
