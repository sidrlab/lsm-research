# PD-24 — late countermodel semantics and erasure

Status OPEN / PARTIAL DESIGN. Parent e1fee590be2e7d5631ec7ed92584cf560906bfdf. No Rocq execution or mechanization. Verified input branch head, nontruncated trees: 102 protected paths identical in blob/mode to e50316ac87f0ae76c7fa4695bbc3b7faacf8e879; all frozen VIII source blobs identical to 590bb0a94ff5c229951c226dfa107bc867215564. This is a Git comparison, not a fresh proof check.

## C24/C25/C27

Read COUNTERMODELS C16–C27, REFLEXIVE_TRANSITION T36, Models, ModelBridges, Games, Repair, CostGame, CostModels, F2, Synthesis, SequentialSynthesis; PD-20–23 and current handoff/registries. LateModels.v.in adds candidate interfaces.

| Source clause | Candidate | Proof-design argument / boundary |
|---|---|---|
| C24 exact measurement, collective H before phase change | C24_actual | Full two-world belief satisfies H. Measure is common Good and both outcomes realized, but each exact successor is singleton; R_belief 1 fails since R_belief 0 requires H. No hereditary H assumption. |
| C25 constant test changes executor | C25_dynamic | Off→On via Read, On→Done via Use, all labels unit; update retains both worlds and adds read cost. Bellman value r+u at horizon >=2; shorter horizon or ablated stock impossible. Repair.splits false, so static pruning cannot be transferred to dynamic game. |
| C27 all available traces erased | C27_fresh_stage / C27_all_trace_erasure | Fresh stage tree independent of theta. Replay any realized transcript; all compatible parameters agree on target. Separation forces target rank <= branch reads (2,2,1), even for same theta. Fixed coordinate queries attain; independent stage reset explicitly removes all theta-dependent artifacts. |
| C27 journal erased, old instrument code readable | C27_readable_code | Accessible first code fixes theta1,theta2. Two parameters differing only in theta3 require different stage-2 signatures: at least one query, attained reading e3. First two codes determine theta1,theta3, so zero reads at stage 3. Free read of code is stipulated; actual price must be included if charged. |
| C27 cumulative rank/price/slots | C27_reference | Fixed target maps L1=(e1,e2), L2=(e2,e3), L3=(e1+e3). T36 gives rank and cumulative counts (2,3,3); 3 mounts at unit cost yield 6; fixed target minimax gives threshold (3 slots,6 budget). T36_mount_bridge gives strict P1 on tagged disjoint blocks; independent evaluation basis gives no D gain. |

No new mathematical source claim, no proof closure. All model conclusions remain BRIDGE-OPEN pending elaboration and semantic review. In particular check inferred argument lists of R_belief, Repair.splits and CostGame.J/update. Actual code accessibility and complete erasure are separate specified profiles, not claims about physical devices.

## Static defect in existing Synthesis

schedule_ok and total_bound use binder S for library and constructor S in pattern; make old library name explicit and recursion structurally on k. This is a static risk correction, not a compiler result. Check all remaining Section hypotheses under Admitted. No global axiom.

## Resume

33 draft modules; 72 canonical IDs unchanged. Remaining C16–C23/C26 exact bridges, C27 mounting and D mapping, priority T37–39 full audit, T31 physical contract, all remaining T01–T27 clause audit, O-REUSE and O-ELAB. Do not claim design completeness, independent review readiness or owner approval. H09, N01, N04 OPEN; H10/H10-L unchanged. Rocq 9.3.0 normative.
