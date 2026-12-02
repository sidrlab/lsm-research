# PD-23 — protected-corpus reuse audit (candidate adapters, OPEN)

Protected source SHA: `e50316ac87f0ae76c7fa4695bbc3b7faacf8e879`.
The following names and statement shapes were reread directly in that snapshot; no recompilation, proof import or closure is asserted. This extends the PD-01 inventory. Logical namespaces must still be checked against the protected _CoqProject files during isolated elaboration.

| Protected file / symbol (line at snapshot) | VIII target | Required adapter / restriction |
|---|---|---|
| SURK-III-v1.0/formal/rocq/Observation.v:11 T03_graph; :42 T03_function | T03 | Kernel-respecting map iff unique graph on image; executable extraction uses explicit definite description. Does not itself supply a common action in a cell. |
| SURK-III-v1.0/formal/surk2/Interpretations.v:2 ker; :18 joint_kernel; :37 joint_redundant | T02,T04 | Restrict kernel to B, join observation maps; prove intersection inclusion separately. |
| SURK-IV-v1.0/formal/Factor.v:83 tuple_exact_factor; :98 binary_exact_factor | T07,T38 | Exact factor via coordinatewise saturation / Forall2 kernel. Need labelled transition, belief and certificate reflection separately. |
| SURK-V-v1.0/formal/Futures.v:43 family_joint_queries; :22 family_future_equivalence | T06,T21 | Instantiate t and test family, both matching directions; arbitrary stable restrictions in former, finite tests in latter. No dynamic simulation follows solely from matching. |
| SURK-V-v1.0/formal/Certificates.v:131 minimum_cost_selection; :63 finite_minimal_cover | T13,T14,T23 | Enumerated stock, decidable validity, feasible subset; cardinal/nat cost only as stated. General Cost weighted optimization needs its own finite minimum bridge. Private witnesses for minimal cover are not the minimal-bad-edge witnesses without duality. |
| SURK-VI-v1.0/formal/Dimension.v:46 fundamental_chord_basis; :55 quotient_dimension | T32,T38,C31 | NoDup edges and vertices, endpoint coverage, actual scan/spanning forest. Relate quotient_basis/chords to VIII chain coordinates. Formula length E + length roots - length vs is finite, not infinite-dimensional. |
| SURK-VI-v1.0/formal/Restriction.v:270 restriction_kernel_dimension | T38,C31 | Nested forests, old edges included in new, same vertex set, explicit finite indexed basis. Not an arbitrary quotient-map dimension theorem. |
| SURK-VII-v1.0/formal/C02.v:38 c02_event_with_lpo; :42 c02_original_iff_lpo | T15,C28 | Preserve stream_LPO premise exactly; cannot assert stability without it. Transfer realized stream profile and local/prefix semantics. |
| SURK-VII-v1.0/formal/Jump.v:244 jump_strict_independent; Machine.v:80 haltset_not_decidable | T08,C06 | Compose JumpSeparation with haltset undecidability relative to empty oracle. Map binary improvement to decision; no external oracle for the policy. |
| SURK-VII-v1.0/formal/Resources.v:47 parity_tree_spec; :57 parity_lower; :211 c08_finite_queries | T16,T31,T36 | Coordinate-query depth lower bound with flip-complete input, exact parity tree, tagged parity single query and unchanged FiniteQ. Cannot substitute for arbitrary linear-query rank theorem or physical synthesis. |

All rows are candidate reuse interfaces, not closed obligations. Remaining: actual symbol imports/implicit arguments; precise source-equivalence of wrappers; VII Semantics/Levels/Extension and graph/chain adapters; constructive profile audit and no hidden classical or choice assumptions. No modification of the protected corpus.


## PD-39: VI cycle/cochain interface (OPEN)
Protected SHA unchanged. Reread `SURK-VI-v1.0/formal/Abelian.v` (`abelian_exact_iff_closed`, additive group laws, signed closed routes), `Coordinates.v` (`chart_class`, `chart_onto`, ring_theory, spans, NoDup for onto), `Dimension.v` (`fundamental_chord_basis`, `quotient_dimension`, endpoint coverage). These theorems concern cochains modulo gradients, not cycle chains. `GraphFactors.weight_eq_iff_pairing` requires bridge from GF boundary and coefficient pairing to fundamental closed-route sums; construct forest/chord chart, adapt VIII Field to VI ring_theory and connectivity, preserve original edge identifiers. `retained_weight_iso` can use indicator potentials directly for reverse implication, no global classical axiom. Exact imports and proofs not yet established. No reuse obligation closed.
