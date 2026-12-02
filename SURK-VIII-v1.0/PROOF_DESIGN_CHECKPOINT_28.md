# PD-28 — second elaboration pass and remaining root syntax error

Status OPEN / PARTIAL DESIGN. Parent d81d2041a57bd04cac382e2f3deb7b889640172c. Frozen theory 590bb0a94ff5c229951c226dfa107bc867215564; protected base e50316ac87f0ae76c7fa4695bbc3b7faacf8e879.

Diagnostic run [46771655312](https://github.com/sidrlab/lsm-research/actions/runs/46771655312), job 143086446360, diagnostic SHA 3024da48fb7340a2c604f466f4f8a394a737ab86: 33 attempted, 23 elaborated with holes, 1 primary error, 9 downstream blocked imports. All eight first failures reported in PD-27 are absent; seven repaired modules now compile, and Synthesis advances from line 48 to line 81. No semantic validation or proof acceptance.

Synthesis line 81: unnamed parenthesized types in the constructor declaration Stage(Cal)(row->Schedule) are parsed as malformed closed binders. Candidate correction Stage(c:Cal)(next:row->Schedule) preserves constructor arity, input types and continuation semantics. No theorem statement changes intended. New compiler pass required.

Successful modules: F2, Strategic, Cost, ReviewModels, Repair, Core, Choice, Linear, ExactDynamics, LinearAccess, Layers, Games, CostGame, Hypergraph, GraphRank, GraphFactors, ChainFactor, GraphChainBridge, FiniteSupport, EdgePackets, Dual, C31Graph, AccessRegression.
Blocked: SequentialSynthesis, PriorityModels, Models, ModelBridges, CostModels, LateModels, EarlyModels, C28Operational, C28Semantic.

O-ELAB and O-REUSE OPEN. Next synchronize exact snapshot and diagnose remaining downstream interfaces, then generate Check/Print/Print Assumptions evidence for generalized signatures, distinguish declared holes from external assumptions, and perform source equivalence audit. C23/C26 bridge completion remains outstanding. No changes to theory, protected corpus, main CI, H10/H10-L, H09/N01/N04 status. No mechanization, merge or revision 0.6. 72 IDs / 33 templates unchanged.
