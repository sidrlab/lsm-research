# PD-42 — concrete C23/C26 clause audit and handoff

Status CANDIDATE CLAUSE COVERAGE / OPEN; not semantic acceptance. Parent afcbbf0c4018e2966af17f1e79fd89cc75b813d2. Frozen author theory 590bb0a94ff5c229951c226dfa107bc867215564; protected corpus e50316ac87f0ae76c7fa4695bbc3b7faacf8e879.

## PD-41 exact diagnosis
Diagnostic run 46796511732, job 143171827468, head 1ec60f6b13fc90feae9098f738598e5e883348a9 SUCCESS. 33/33 modules, 1599 constants, 809 CLOSED_REPORTED, 790 OPEN_OR_OTHER_CONTEXT; artifact 15563617912, reported SHA256 6c07f090c5af2d50262b9146afb04d5b303ca182ed5b7db9b30bf7d548d8e3ac. Canonical run 46796511727 SUCCESS. Actual T18 profile and Good horizon interfaces elaborate. No independent ZIP classification; no proof claim. E1 PASS at PD-41 only, E2/E3 OPEN.

## Source-to-candidate clause map
Frozen sources inspected: COUNTERMODELS C23/C26; FOUNDATIONS T18/T20/T21/T32/T33/T35. All listed concrete targets are in drafts/ModelBridges.v.in, module VIII_ModelBridges.
| Source clause | Concrete signature(s) | Remaining proof/design |
|---|---|---|
| C23 four initial components, L square, distinct matching generators | Actual23.C23_disjoint, C23_actual_ranks | GF connectivity and actual incidence/rank proofs |
| C23 any three compatible, all four not | Finite23.C23_final_contract; Actual23.C23_actual | local saturation/stability, finite semantic and weight bridges |
| C23 four distinct maximal quotients, no greatest | Finite23.C23_full_maximal | transfer via final_contract iff full; list-order invariance |
| C23 equal positive weights, all four optimal | Finite23.C23_full_equal_positive_optima | nat common positive weights explicit; source arbitrary ordered additive weights: equal sum k*w, strict monotonicity for w>0; general T33 scalar profile remains OPEN |
| C23 delete any one permitted generator, greatest unique | Finite23.C23_full_deleted | restrict stock; same quotient up to mutual coarsening |
| C26 overlapping generators, r_H=r_L=2, L triangle | Actual26.C26_overlapping, C26_actual_ranks | actual rank counts |
| C26 full stock compatible, third redundant; greatest | Finite26.C26_full_redundant, C26_final_contract | full stock and two-generator paths induce identical equivalence |
| Shared structural, dynamic, epistemic, linear, game components | Finite23/26 C*_finite_semantics, C*_trace_transfer, C*_weight_bridge, C*_actual_buchi, C*_metadata, C*_good_horizon, final_contract* | actual GF relation saturation and stable classes; exact labelled post; nonempty belief reflection; normalized unit action/certificate and public trace; T18 policy equivalence; VI cochain adapter |

The C23/C26 model signatures now carry the concrete source clauses explicitly, rather than relying only on GF.full_factor. All new theorem bodies are deliberately Admitted. Final contract means a candidate concrete conjunction, not an accepted proof or general full-factor equivalence T32/T35. The normalized code in these models has a singleton action and a singleton certificate; unit and unit*unit are isomorphic, with explicit bijection tt -> (tt,tt) and inverse -> tt; acceptance is H=nonempty, all public metadata constant. General certificate policies and history-dependent resources are not inferred. No new global axiom.

## Independent finite combinatorial cross-check (not Rocq)
A separate union-find enumeration used exactly the endpoints and pair stocks in Actual23/26, not GF's admitted rank functions. Index L_i=i and R_i=i+n. For each binary subset X, union selected pair endpoints, count quotient vertices, then union original edges plus X and count components. rH=original vertices minus quotient vertices; rL=original components minus quotient components; beta=e-v'+c'. Check coarsening by implication between equivalence kernels. Treat exactness solely as rank equality for this numerical check (the theorem connecting it with semantic compatibility remains a proof obligation).

| model | subsets | rank-equal | distinct maximal rank-equal kernels | full rH/rL/beta |
|---|---:|---:|---:|---|
| C23 | 16 | 15 | 4 | 4/3/1 |
| C26 | 8 | 8 | 1 | 2/2/0 |

C23 by subset size (k,rH,rL,beta): (0,0,0,0),(1,1,1,0),(2,2,2,0),(3,3,3,0),(4,4,3,1); maximal binary masks 7,11,13,14; deleting any one generator yields a greatest kernel among permitted subsets. C26: (0,0,0,0),(1,1,1,0),(2,2,2,0),(3,2,2,0); maximal masks 3,5,6,7 all denote one equivalence. This is finite consistency evidence, not independent proof verification. For C23 full stock the chain (1,-1,-1,1) has zero quotient boundary and nonzero original boundary over every field, including characteristic 2. C26 retained graph is forest/star with no cycles. The GF rank theorem and VI duality are not discharged by enumeration.

## Gate and next stage
C23/C26: CANDIDATE CLAUSE COVERAGE, BRIDGE-OPEN (no acceptance status changed). New PD-42 exact elaboration required; no new mechanization, no registration, no merge, no 0.6. H09/N01/N04 OPEN; H10/H10-L unchanged. O-GRAPH, O-REUSE, O-ELAB E2/E3, full 72-ID clause audit and independent review package remain OPEN. Next verify PD-42 diagnostics, classify exact inventory/assumptions and do eight-library reuse audit; do not keep expanding concrete examples merely to produce new checkpoints. Report material gaps rather than claiming completion. The owner gate remains STOP until independent review and approval.
