# DEPENDENCY_GRAPH — proof-design DAG

Source freeze: theory 590bb0a94ff5c229951c226dfa107bc867215564; math d4ea1bf917225231d38071fbf8bef6ebacad0b8e; review 4e4b32169ae5b08819f2e63e9aa4fa860f9dbd9b; protected baseline e50316ac87f0ae76c7fa4695bbc3b7faacf8e879. Rocq 9.3.0 only.

**Status: OPEN — PARTIAL DESIGN.** No new statement is kernel-checked. No claim of full semantic coverage or approval for mechanization. English technical documents preserve canonical Russian mathematical sources by stable ID; no source changes.

Edges below are provisional assertion-level dependencies, not a claim about established imports. Arrow points from prerequisite to dependent. Infrastructure nodes: CORE-REUSE, FINITE, LOGIC, COST, LIN, F2, GRAPH, TRACE, CERT, MODEL. Keep theorem-level graph acyclic; helper interfaces for shared proofs can be extracted without importing later theorem modules.

```mermaid
graph TD
  T01 --> T02
  T01 --> T03
  T03 --> T04
  T03 --> T05
  T01 --> T06
  T01 --> T07
  T03 --> T07
  T03 --> T08
  T03 --> T09
  T08 --> T09
  T05 --> T10
  T01 --> T11
  T04 --> T11
  T03 --> T12
  T05 --> T12
  T03 --> T13
  T04 --> T13
  T04 --> T14
  T13 --> T14
  T03 --> T15
  T09 --> T15
  T15 --> T16
  T12 --> T17
  T17 --> T18
  T04 --> T19
  T12 --> T19
  T01 --> T20
  T12 --> T21
  T17 --> T21
  T18 --> T21
  T20 --> T21
  T04 --> T22
  T12 --> T22
  T13 --> T22
  T14 --> T22
  T19 --> T22
  T22 --> T23
  T15 --> T24
  T16 --> T24
  T01 --> T25
  T24 --> T25
  T05 --> T26
  T24 --> T26
  T01 --> T27
  T20 --> T27
  T26 --> T27
  T15 --> T28
  T24 --> T28
  T25 --> T29
  T28 --> T29
  T24 --> T30
  T25 --> T30
  T30 --> T31
  T20 --> T32
  T21 --> T32
  T32 --> T33
  T12 --> T34
  T17 --> T34
  T18 --> T34
  T32 --> T35
  T33 --> T35
  T30 --> T36
  T31 --> T36
  T01 --> T37
  T03 --> T37
  T30 --> T37
  T36 --> T37
  T20 --> T38
  T21 --> T38
  T32 --> T38
  T33 --> T38
  T35 --> T38
  T23 --> T39
  T34 --> T39
  T03 --> C01
  T04 --> C02
  T13 --> C02
  T02 --> C03
  T11 --> C04
  T01 --> C04
  T11 --> C05
  T01 --> C05
  T08 --> C06
  T09 --> C07
  T10 --> C08
  T12 --> C09
  T17 --> C09
  T03 --> C10
  T05 --> C10
  T19 --> C11
  T22 --> C11
  T22 --> C12
  T23 --> C13
  T26 --> C14
  T26 --> C15
  T27 --> C16
  T20 --> C17
  T21 --> C17
  T27 --> C17
  T38 --> C17
  T28 --> C18
  T29 --> C18
  T24 --> C19
  T28 --> C19
  T30 --> C20
  T31 --> C21
  T31 --> C22
  T34 --> C22
  T32 --> C23
  T33 --> C23
  T19 --> C24
  T34 --> C24
  T23 --> C25
  T34 --> C25
  T35 --> C26
  T36 --> C27
  T26 --> C28
  T30 --> C28
  T37 --> C28
  T37 --> C29
  T03 --> C30
  T37 --> C30
  T38 --> C31
  T39 --> C32
  T39 --> C33
  LIN --> T20
  LIN --> T38
  F2 --> T30
  F2 --> T36
  F2 --> T37
  COST --> T23
  COST --> T31
  COST --> T34
  COST --> T39
  GRAPH --> T32
  GRAPH --> T35
  TRACE --> T37
  TRACE --> T39
  CERT --> T03
```

Provisional topological stages: foundational T01–10; T11–16 and T17–20; T21–29; T30–36 (T34 independent resource branch); T37–39; concrete C models after relevant definitions. T11 and T27 are comparison/independence descriptions, not mutual theorem dependencies; C04/05 are standalone models and only validate T11; C16 validates T27. Remove any implementation cycles by factoring shared definitions. T36 general adaptive disclosure is not derived from later mandatory-path T37. ExactDynamics and CostGame share a trace interface; T38 value transport is instantiated after T39 without reverse importing T38 into T39.

Adjacency list:
- T01 ← —
- T02 ← T01
- T03 ← T01
- T04 ← T03
- T05 ← T03
- T06 ← T01
- T07 ← T01,T03
- T08 ← T03
- T09 ← T03,T08
- T10 ← T05
- T11 ← T01,T04
- T12 ← T03,T05
- T13 ← T03,T04
- T14 ← T04,T13
- T15 ← T03,T09
- T16 ← T15
- T17 ← T12
- T18 ← T17
- T19 ← T04,T12
- T20 ← T01
- T21 ← T12,T17,T18,T20
- T22 ← T04,T12,T13,T14,T19
- T23 ← T22
- T24 ← T15,T16
- T25 ← T01,T24
- T26 ← T05,T24
- T27 ← T01,T20,T26
- T28 ← T15,T24
- T29 ← T25,T28
- T30 ← T24,T25
- T31 ← T30
- T32 ← T20,T21
- T33 ← T32
- T34 ← T12,T17,T18
- T35 ← T32,T33
- T36 ← T30,T31
- T37 ← T01,T03,T30,T36
- T38 ← T20,T21,T32,T33,T35
- T39 ← T23,T34
- C01 ← T03
- C02 ← T04,T13
- C03 ← T02
- C04 ← T11,T01
- C05 ← T11,T01
- C06 ← T08
- C07 ← T09
- C08 ← T10
- C09 ← T12,T17
- C10 ← T03,T05
- C11 ← T19,T22
- C12 ← T22
- C13 ← T23
- C14 ← T26
- C15 ← T26
- C16 ← T27
- C17 ← T20,T21,T27,T38
- C18 ← T28,T29
- C19 ← T24,T28
- C20 ← T30
- C21 ← T31
- C22 ← T31,T34
- C23 ← T32,T33
- C24 ← T19,T34
- C25 ← T23,T34
- C26 ← T35
- C27 ← T36
- C28 ← T26,T30,T37
- C29 ← T37
- C30 ← T03,T37
- C31 ← T38
- C32 ← T39
- C33 ← T39

## Draft-module DAG refinement (PD-12–18, candidate imports)
```mermaid
graph TD
 F2 --> LinearAccess
 Cost --> LinearAccess
 Cost --> CostGame
 CostGame --> CostModels
 PriorityModels --> CostModels
 F2 --> ReviewModels
 ReviewModels --> AccessRegression
 F2 --> C28Operational
 Cost --> C28Operational
 PriorityModels --> C28Operational
 AccessRegression --> C28Semantic
 C28Operational --> C28Semantic
 Choice --> C28Semantic
 SURKVII_Levels --> C28Semantic
 Linear --> FiniteSupport
 FiniteSupport --> C31Graph
 Linear --> ChainFactor
 ChainFactor --> GraphChainBridge
 ExactDynamics --> GraphChainBridge
 Linear --> EdgePackets
```
This graph records draft-level interfaces, not verified build order. Before integration derive actual imports from elaborated modules; none of these are registered in the active corpus.

## PD-20 import/dependency delta
F2 + Synthesis + Cost -> SequentialSynthesis (T31 general profile, T36 affine/replay/scheduler/price, tagged synthesis, certificate combinations). T30 -> tag mount bridge; F2 separation + affine basis -> posterior/necessity -> prefix lower; basis scan + finite posterior -> prefix exact -> price exact; mandatory reveal + lower + exact -> minimax. No dependency on T37 or T39 for T36; physical/operational transfer and C27 erasure remain downstream. Proposed import DAG, not compiled.

## PD-21 dependency delta
Core + Models + F2 + Choice + Layers + Hypergraph + Repair + Cost -> EarlyModels. Core.R instantiation for C09/C11/C12/C14; Core.Good for C04/05/09/10/11/14/15; Hypergraph for C02; Repair.J for C13; VII finite image and Choice for C14/15. No reverse dependency from generic theorem to model except explicit separation witnesses, which use the independent local model definitions. Verify import DAG when elaborating.

## PD-22 dependency delta
T03 graph -> local definite description (conditional), finite pair selection independent of soundness. T17 finite coverage + decisions -> fixedpoint; T18 explicit progress subset + finite profile; T21 exact predecessor -> common nested iteration -> finite stabilization -> Büchi transfer. T34 finite attractor -> StopPolicy and converse finite complement; no post-goal action. T23 explicit test coverage and Goal extensionality. No new module imports.

## PD-23 delta (OPEN)
- T04/T13/T14: explicit finite profile; attained cardinal minimum, static weighted budget/optimum, compactness and realization premises. Audit precise minimal premises and typecheck all new interfaces. Hypergraph imports Cost (Cost has no draft dependencies).
- O-ELAB: declaration scan across all 32 draft modules found duplicate VIII_Games.R; hereditary recursion renamed R_belief. Static scan only, not a parser or compiler.
- O-REUSE: see REUSE_AUDIT.md for 11 protected source files, exact symbols and missing adapters. No reuse obligation closed by citation alone.


PD-43: exact PD-42 E1 PASS; independently downloaded and reconciled both diagnostic and canonical ZIPs. 33/33 templates, 1606 source-spelled constants (810 closed-reported definitions, 607 self-admitted obligations, 189 dependent-only; no external assumption names in queried inventory); protected 801/81/8 verified. E2 inventory subaudit PASS, E2 semantic/universe scope and E3 OPEN. General T32/T35 bridge and exact C23/C26 generalized type audit in [PD-43](PROOF_DESIGN_CHECKPOINT_43.md); O-REUSE/O-GRAPH/full 72-ID clause audit remain OPEN. No draft changes or proof acceptance. STOP before mechanization.

General graph proof design dependencies: finite representation -> generated saturation/stability -> exact relation & labelled traces -> exact beliefs/certificates/H/Good -> T21/T18 game semantics; forest/actual incidence -> rank/cycle equality -> VI dual weight classes -> full contract equivalence -> T33 and T35 maximal/greatest/prefix -> C23/C26. No reverse dependency from concrete models to general contract.

## PD-44 delta (OPEN)
PD-44 candidate: general actual quotient, operational and certified trace contract, finite T21/T18, partition-incidence rank obstruction, and VI signed-chain/index/weight adapter added to GraphFactors.v.in. See PD44_GENERAL_CONTRACT.md. Fresh exact diagnostics required; E1 for PD-43 only, E2/E3/O-REUSE/O-GRAPH and complete clause audit OPEN. Legacy eqE-free types and remaining full T33/T35 clauses not closed. STOP before mechanization.

## PD-45 delta (OPEN)
PD-44 canonical CI PASS, diagnostic FAIL (31/33, GraphFactors:376 binder inference; ModelBridges cascade). Candidate binder fix and explicit family/relative full-contract, T35 extension/maximal/greatest/prefix and strictly ordered additive T33 interfaces; independent partition-flow and exchange arguments, representation and weak-cost limits in [PD45_GENERAL_CONTRACT.md](PD45_GENERAL_CONTRACT.md). New diagnostic and full semantic/reuse audits remain OPEN. No registered proofs or mechanization.

## PD-46 delta (OPEN)
PD-45 actual diagnostic and canonical artifacts independently downloaded and hashed; 33/33 templates, 1735 queried constants, 660 admitted, 231 dependent-only, 844 closed-reported; 801/81/8 protected corpus PASS. Scope label stale (exact 33 source blobs match). Candidate C23/C26 generic GF instantiations, mask isomorphism and semantic bridges; empty-mask raw progress discrepancy explicitly resolved on H domain, relative certified protocol transport. See [PD46_MODEL_BRIDGES.md](PD46_MODEL_BRIDGES.md). New diagnostics and complete E2/E3/O-REUSE/O-GRAPH/clause audit OPEN; no mechanization.


## PD-47 delta (OPEN)

[PD47 semantic audit](PD47_SEMANTIC_AUDIT.md): independently checked exact PD-46 archives; 33/33 drafts, 1796 source constants, 677 self-listed admitted, 275 dependent-only, 844 closed-reported; protected 801/81/8 PASS. All 33 archived source blobs match both input refs. Candidate actual component carrier/GraphRank bridge, isolated weight sections, generic ordered C23 optimum, relative composition/public word and prefix-local certified transport. 77-ID index with targeted reviews, not a completed clause audit. E2/E3/O-REUSE/O-GRAPH remain OPEN; fresh exact diagnostics required. No mechanization.

PD-47 candidate new direct draft edges: `GraphFactors -> GraphRank` (uses actual component rank/forest); `ModelBridges -> GraphRank` (WeightLaws for C23). GraphRank has only Stdlib dependencies. No dependency cycle introduced by these edges; new diagnostic must confirm.


## PD-FINAL-R1 delta (OPEN)

R1 adds no import edges. The CostModels countermodel uses existing CostGame/PriorityModels imports, and EdgePackets keeps its imports. The draft-import graph (`evidence/draft-import-graph.json`) still has to be regenerated on one snapshot, because the C31Graph→ChainFactor edge from PD-FINAL is not yet in it (RV-PD-06–09, open).

## PD-FINAL-R3 delta (CLOSED)

R3 adds four import edges: ModelBridges→ChainFactor,Dual (C17 Space square consumes T38_iso_iff and Dual.T20_dual_iso); FiniteSupport→ChainFactor (window adapter); AccessRegression→LinearAccess and C28Operational→LinearAccess (Public bridge and C28 instance). Internal: Linear.VIII_KVec is consumed by ModelBridges.C17Space and FiniteSupport.VIII_ReviewDWindow. All 33 drafts still elaborate in dependency order (diag 47034121160, PASS); module count 81 and load paths unchanged.

## PD-FINAL-R4 delta (CLOSED)

R4 fixes semantic defects inside existing R3 draft blocks; **no new import edges and no new load paths** (module count 81, draft count 33 unchanged). Concrete edits: `C28Operational.v.in` `VIII_C28LinearInstance` (`words`→`words_le`/`words_eq`, `LArows`, `LAAccept`, `coordC`, `C28_LA_cut_rank`, added `Section R4_Regression` with KERNEL-VERIFIED repro/non-degeneracy lemmas); `GraphFactors.v.in` (`relative_contract_operational_transfer` forward-only + new `relative_contract_operational_pullback`, clarified `relative_certified_transitive` comment); `FiniteSupport.v.in` `VIII_ReviewDWindow` (`wbd`/`wV` oriented-boundary signs); `AccessRegression.v.in` `CostBlind.CBpolicy` (now mounts once). The four R3 import edges above remain the only cross-module dependencies. CI PASS on the R4 close-out SHA; protected corpus 1267/1267 unchanged.
