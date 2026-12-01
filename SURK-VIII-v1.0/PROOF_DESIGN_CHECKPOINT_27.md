# PD-27 — first root elaboration defects

Status OPEN / PARTIAL DESIGN. Parent e37c73ca5d3493620b8c684eecd013e9a893fe39. Frozen theory 590bb0a94ff5c229951c226dfa107bc867215564; protected base e50316ac87f0ae76c7fa4695bbc3b7faacf8e879.

Run [46767690126](https://github.com/sidrlab/lsm-research/actions/runs/46767690126), diagnostic SHA 45c61194ef1405fe5f91583e45702b371676e12c: baseline 81 modules compiled; dependency classifier 49 entries = 33 drafts + 16 registered dependencies. All 33 drafts attempted. 14 elaborated with holes; 8 root errors; 11 downstream missing imports. No proof accepted. This establishes diagnostic execution, not proof validity.

| Module | First compiler failure | Candidate correction |
|---|---|---|
| Synthesis | 48, cannot infer type | row and (nat*bool) annotation |
| Core | 207, has_one not in scope | import actual SURKVII.Streams (C02 imports, not exports, it) |
| ExactDynamics | 86, S shadowed by source carrier | qualify Datatypes.S in recursive matches |
| LinearAccess | 92, unknown concat element type | A:State->list row in M and access_at |
| CostGame | 284, unresolved pair types | uniform on Info and C K |
| Hypergraph | 38, unresolved implicit list carrier | proper on list W |
| GraphRank | 31, connected_dec missing arguments | pass local veq, vertices, vertices_all as in reps |
| AccessRegression | 94, unresolved if condition | beta:bool |

14 successful modules: F2, Strategic, Cost, ReviewModels, Repair, Choice, Linear, Games, GraphFactors, ChainFactor, FiniteSupport, EdgePackets, Dual, C31Graph. Blocked imports: SequentialSynthesis, PriorityModels, Models, ModelBridges, Layers, CostModels, LateModels, GraphChainBridge, EarlyModels, C28Operational, C28Semantic.

All changes are candidate elaboration repairs, no theorem proof, no new axiom, no removal of hypotheses or source claims intended. Further errors may emerge once first errors are repaired. No semantic acceptance implied by a successful module. C23/C26 bridges still open; prioritize removing import cascade before adding new templates. O-ELAB and O-REUSE OPEN; 72 registered IDs, 33 templates; H09/N01/N04 OPEN. No mechanization, merge, theory changes or infrastructure changes on design branch.

Next: synchronize diagnostic tree with this exact design commit, inspect next run, repeat root-error classification; later inspect generalized types and assumptions rather than equating successful compilation with semantic equivalence.
