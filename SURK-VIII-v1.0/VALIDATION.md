# VALIDATION — source-to-formal traceability

Source freeze: theory 590bb0a94ff5c229951c226dfa107bc867215564; math d4ea1bf917225231d38071fbf8bef6ebacad0b8e; review 4e4b32169ae5b08819f2e63e9aa4fa860f9dbd9b; protected baseline e50316ac87f0ae76c7fa4695bbc3b7faacf8e879. Rocq 9.3.0 only.

**Status: OPEN — PARTIAL DESIGN.** No new statement is kernel-checked. No claim of full semantic coverage or approval for mechanization. English technical documents preserve canonical Russian mathematical sources by stable ID; no source changes.

72/72 IDs registered. A named candidate signature is not a full formal translation. SPEC-ONLY = no dedicated complete Rocq interface; FRAGMENT = intentionally incomplete model; DRAFT/BRIDGE-OPEN = draft candidates or reuse, no accepted equivalence to source. The matrix is an index of obligations, not a proof certificate. All rows require independent clause-by-clause review. Exact source text wins if draft differs.

| ID | Canonical source | Interface / goal | Status | Semantic acceptance |
|---|---|---|---|---|
| T01 | FOUNDATIONS §3 T01 | Core.T01_graph/decoder/factive | DRAFT/BRIDGE-OPEN | Decoder on realized image, not all observation values; prove no extra knowledge |
| T02 | FOUNDATIONS §3 T02 | Core.T02_kernel/cells/determined/common | DRAFT/BRIDGE-OPEN | Information cells and all common-good sets unchanged; not just one property |
| T03 | FOUNDATIONS §3 T03 | Core.T03_selector/finite/choice/certified/certificate_selector | DRAFT/BRIDGE-OPEN | Nonempty realized cells; no extraction from Prop; exact uniform policy and completeness distinction |
| T04 | FOUNDATIONS §§3–4 | Core.T04_mono/new; Hypergraph.T04_hypergraph/no_singletons | DRAFT/BRIDGE-OPEN | New action iff excluded witness in larger cell; exact hypergraph criterion, singleton obstruction |
| T05 | FOUNDATIONS §3 T05 | Core.T05 | DRAFT/BRIDGE-OPEN | Same fixed evaluation order and contract throughout; no metric rewriting |
| T06 | FOUNDATIONS §3 T06 | Core.T06 | DRAFT/BRIDGE-OPEN | Both directions; arbitrary finite family, not only one query |
| T07 | FOUNDATIONS §3 T07 | Core.T07 | DRAFT/BRIDGE-OPEN | Forward and reverse guarantee where source/target coverage holds; do not infer completeness from one-way abstraction |
| T08 | FOUNDATIONS §3 T08 | Core.T08_semantic/not_effective/search | DRAFT/BRIDGE-OPEN | Existence ≠ computable selector; fair search only under actual effectiveness hypotheses |
| T09 | FOUNDATIONS §3 T09 | ModelBridges.C07; Core.T09/strength | DRAFT/BRIDGE-OPEN | No global LPO; pointwise stabilization not finite stopping |
| T10 | FOUNDATIONS §3 T10 | Core.T10_nodup/bound/wf | DRAFT/BRIDGE-OPEN | Distinguish bounded increasing real/rational sequence from well-founded order |
| T11 | FOUNDATIONS §3 T11 | ModelBridges.T11; Models.C04/C05 | DRAFT/BRIDGE-OPEN | Dedicated general comparison signatures still needed; concrete examples cannot prove implication not stated |
| T12 | FOUNDATIONS §§3,6 | Core.T12_sound/complete_finite | DRAFT/BRIDGE-OPEN | k=0 base, all realized outcomes; history policy vs memoryless abstraction; empty action alphabet edge case |
| T13 | FOUNDATIONS §4 | Hypergraph.T13_partition/cover/old | DRAFT/BRIDGE-OPEN | Exact minimum number of new symbols, not sum over old cells |
| T14 | FOUNDATIONS §4 | Hypergraph.T14_test_cover/private/arity/strength/sharp/countable_failure/compact/realize/realize_edges | DRAFT/BRIDGE-OPEN | Every bound and sharpness; no selector from compactness alone; finite decision for tests |
| T15 | FOUNDATIONS §5 | Choice.T15_D/F/C/S/chain/compact/countable/finite_image | DRAFT/BRIDGE-OPEN | Four exact iff and chain; compact F=C, countable S=D, finite all; strict examples and no effective conclusion |
| T16 | FOUNDATIONS §5 | Choice.T16_always/indicators/countable_S | DRAFT/BRIDGE-OPEN | Sufficient indicator condition not necessary; distinguish effective enumeration, semantic existence and stabilization |
| T17 | FOUNDATIONS §6 | Games.T17_decreasing/stabilizes/stable_at_bound/depth/no_infinite | DRAFT/BRIDGE-OPEN | Every reached safe prefix has successor; infinite strict progress excluded only under rank conditions |
| T18 | FOUNDATIONS §6 | Games.T18_inner_fixed/outer_fixed/T18/bounded | DRAFT/BRIDGE-OPEN | Büchi progress, not mere safety or arbitrary infinite strict quality; bounds and progress event |
| T19 | FOUNDATIONS §6 | Games.T19_down | DRAFT/BRIDGE-OPEN | No hidden pointwise assumption for collective H; failure model C11 |
| T20 | FOUNDATIONS §7 | Dual.T20_pull_injective/descent/all_descend/dual_iso/extensions | DRAFT/BRIDGE-OPEN | All equivalences including restricted subspace, nondegenerate pairing and naturality; graph/weight bridge OPEN |
| T21 | FOUNDATIONS §7 | Games.T21_horizon; ExactDynamics transfer bridge | DRAFT/BRIDGE-OPEN | Action bijection/translation and all outcomes; exact belief quotient; both horizon and infinite progress |
| T22 | FOUNDATIONS §8 | Strategic.T22_count/T22 | DRAFT/BRIDGE-OPEN | No vacuous win at dead prefix; bound by strategies and maximal areas; collective exception |
| T23 | FOUNDATIONS §8 | Repair.T23_exact/recurrence | DRAFT/BRIDGE-OPEN | Static only; all outcomes; optimality and attainment; adaptive vs fixed cost separate |
| T24 | FOUNDATIONS §9 | Choice.T24/D_kernel/finite | DRAFT/BRIDGE-OPEN | For restricted P require membership of tested indicators; distinguish expressive inclusion and effective realizability |
| T25 | FOUNDATIONS §9 | Choice.T25_closed/no_D_gain | DRAFT/BRIDGE-OPEN | All accessible initial profile retained, no external info; D not F/C/S unless separate proof |
| T26 | FOUNDATIONS §9 | Layers.T26_trans/bound | DRAFT/BRIDGE-OPEN | Common fixed Ω and benchmark; independent certificate, no existence of physical mechanism assumed |
| T27 | FOUNDATIONS §9 | ModelBridges.T27; Models.C16 | DRAFT/BRIDGE-OPEN | All eight combinations, not merely pairwise independence; C17 nontrivial combined model |
| T28 | REFLEXIVE_TRANSITION §2 | Choice.T28_F_translate/F_atoms/order/strict/C | DRAFT/BRIDGE-OPEN | Complete profile order reduced to F; local C analog; restricted P countermodel; no effective translator without witness |
| T29 | REFLEXIVE_TRANSITION §3 | Choice.T29_local/compact | DRAFT/BRIDGE-OPEN | New atoms C; preserve C/S/D, F only compact; noncompact first-one example; operational assumptions |
| T30 | REFLEXIVE_TRANSITION §4 | Synthesis.T30/mono/strict_one/compile_correct | DRAFT/BRIDGE-OPEN | P_b for arbitrary Boolean functions monotone; linear criterion exact; new nonzero parity strict at b=1; full D unchanged |
| T31 | REFLEXIVE_TRANSITION §5 | Synthesis.T31_stage/budget_nat/ablation | DRAFT/BRIDGE-OPEN | General-price, affine/restricted/price candidates in SequentialSynthesis; remaining operational and repeated-evaluation bridges |
| T32 | LSM-N01 T32 | GraphFactors.T32; GraphRank; ExactDynamics; ChainFactor | DRAFT/BRIDGE-OPEN | Actual graph quotient with retained edge IDs; all semantics/invariants iff auxiliary forest under stipulated local conditions |
| T33 | LSM-N01 T33 | GraphRank.T33_exchange/maximal/greatest/greedy | DRAFT/BRIDGE-OPEN | Greatest iff nonloops forest; prefix realization, distinct-weight uniqueness, nonpositive weight profile; nat draft only |
| T34 | LSM-N04 T34 | Games.T34_fixed/rank/T34 | DRAFT/BRIDGE-OPEN | Exact public/hidden state, joint constraints, all outcomes; minimal resource, ∞ and stop semantics |
| T35 | LSM-N01 T35 | GraphFactors.T35/prefix/maximal/greatest/perspective/independent; GraphRank; ChainFactor; ExactDynamics | DRAFT/BRIDGE-OPEN | Exact quotient iff ranks equal, maximal/greatest quotient, hereditary zero defect; exchange only independent generators |
| T36 | REFLEXIVE_TRANSITION T36 | Synthesis.T36_necessary/rank_lower/extension; LinearAccess specialization | DRAFT/BRIDGE-OPEN | Causal reference and affine prefix candidates in SequentialSynthesis; mandatory minimax, actual mount/erasure and types OPEN |
| T37 | REFLEXIVE_TRANSITION §7 T37 | LinearAccess.T37_*; cumulative_scheduler/tight_scheduler/two_scheduler; posterior_exact/affine; factor_code_exact; F2.two_stage_* | DRAFT/BRIDGE-OPEN | All branch quantifiers, realized path only; no future oracle; exact two-stage lower/attainment; factor operational only under access/price conditions; CE-A/B/C |
| T38 | LSM-N01 T38 | ChainFactor.T38_*; GraphChainBridge.T38_joint_exact/joint_finite; graph_boundary_square; EdgePackets; ExactDynamics.T38_* | DRAFT/BRIDGE-OPEN | Finite dim only; actual vertex/edge chain bridge, both defects, dynamics+certs, packet selection, composition, atomic contract, CE-D |
| T39 | LSM-N04 T39 | CostGame.T39_* (history_optimum/all_prefix_budget/initial_threshold/observed_residual included); explicit CompressionOK | DRAFT/BRIDGE-OPEN | Goal + all collective/admissibility ell-invariant; no branch filtering; exact public-state updates, reserve, unbounded caveats and CE-E |
| C01 | COUNTERMODELS C01 | Models.C01 | DRAFT/BRIDGE-OPEN | Two worlds incompatible actions, distinct observation repairs; bridge realized cell |
| C02 | COUNTERMODELS C02 | Models.C02 | DRAFT/BRIDGE-OPEN | Three pairwise compatible domains but triple conflict; minimum two colors, no singleton/pair edge |
| C03 | COUNTERMODELS C03 | Models.C03; EarlyModels.C03_kernel | DRAFT/BRIDGE-OPEN | Constant observation and arbitrary postprocessing cannot split two worlds; replace trivial equality with full kernel statement |
| C04 | COUNTERMODELS C04 | Models.C04 | DRAFT/BRIDGE-OPEN | Functional rank grows, loss of determined t; exact source/target models |
| C05 | COUNTERMODELS C05 | Models.C05 | DRAFT/BRIDGE-OPEN | Epistemic access grows at fixed functionality; use same benchmark |
| C06 | COUNTERMODELS C06 | ModelBridges.C06; Core.T08_semantic/not_effective | DRAFT/BRIDGE-OPEN | Direct instantiate halting selector with finite action encoding; no new undecidability premise |
| C07 | COUNTERMODELS C07 | ModelBridges.C07; Core.T09/strength | DRAFT/BRIDGE-OPEN | Reuse exact VII-C02 stable-but-not-local with local stream_LPO |
| C08 | COUNTERMODELS C08 | Models.C08 | DRAFT/BRIDGE-OPEN | Strict rational q_n=1−2^-n bounded; no finite termination follows |
| C09 | COUNTERMODELS C09 | Models.C09; EarlyModels.C09_exact | DRAFT/BRIDGE-OPEN | Keep/forget identical initial improvement; exact R1,R2,R3 and winning horizon distinction |
| C10 | COUNTERMODELS C10 | Models.C10; EarlyModels.C10_unsound | DRAFT/BRIDGE-OPEN | Unsound certificate acceptance and metric rewrite not true improvement; encode actual cert/predicate |
| C11 | COUNTERMODELS C11 | Models.C11; EarlyModels.C11_exact | DRAFT/BRIDGE-OPEN | One action, collective cap; hereditary, minimal bad size r+1; show transition and local Good |
| C12 | COUNTERMODELS C12 | Models.C12 | DRAFT/BRIDGE-OPEN | Three worlds, two-step policy codes; pairs compatible, all incompatible; explicit policy area |
| C13 | COUNTERMODELS C13 | Models.C13 | DRAFT/BRIDGE-OPEN | Four worlds, 3 fixed tests necessary, 2 adaptive suffice; unit-cost value |
| C14 | COUNTERMODELS C14 | Models.C14_profiles; EarlyModels.C14_* | DRAFT/BRIDGE-OPEN | Prefix activation, 2^j profiles, memory of prior bit, exact n-j horizon; not synthesis |
| C15 | COUNTERMODELS C15 | Models.C15; EarlyModels.C15_unreachable | DRAFT/BRIDGE-OPEN | Expressive target exists but no legal transition; replace trivial proposition with actual mechanism/profile |
| C16 | COUNTERMODELS C16 | Models.C16 | DRAFT/BRIDGE-OPEN | Eight independent combinations, explicit functional/structural/epistemic flags |
| C17 | COUNTERMODELS C17 | ModelBridges.C17/labels | DRAFT/BRIDGE-OPEN | Square plus two leaves; merge leaves and edges, H1 iso; right relation/readout and nonzero class preserve |
| C18 | COUNTERMODELS C18 | ModelBridges.C18 | DRAFT/BRIDGE-OPEN | Full coordinate stream, add has_one; D equal, F/C grow, S via local LPO |
| C19 | COUNTERMODELS C19 | ModelBridges.C19 | DRAFT/BRIDGE-OPEN | P={has_one}, constant vs coordinates: F both empty, S/D differ; restricted benchmark exception |
| C20 | COUNTERMODELS C20 | Models.C20 | DRAFT/BRIDGE-OPEN | 4-dim parity e1+e2 old 2, new 1; no semantic D gain |
| C21 | COUNTERMODELS C21 | Models.C21 | DRAFT/BRIDGE-OPEN | 11 candidates initially, 10 next; prices 5/10 at unit costs; actual schedule bridge |
| C22 | COUNTERMODELS C22 | Models.C22 | DRAFT/BRIDGE-OPEN | B4 impossible, B5 first yes second no, insufficient slots separately |
| C23 | COUNTERMODELS C23 | ModelBridges.C23 | DRAFT/BRIDGE-OPEN | Four maximal forests, no greatest; deleting one edge gives unique greatest |
| C24 | COUNTERMODELS C24 | Models.C24; LateModels.C24_actual | DRAFT/BRIDGE-OPEN | Collective H requiring ≥2 worlds; exact measurement creates singleton and violates H |
| C25 | COUNTERMODELS C25 | Models.C25 | DRAFT/BRIDGE-OPEN | Constant observation charges executor, enables progress; exact game vs static redundancy |
| C26 | COUNTERMODELS C26 | ModelBridges.C26 | DRAFT/BRIDGE-OPEN | Overlapping triangle r_H=r_L=2, redundant generator; exact quotient not matroid on arbitrary lists |
| C27 | COUNTERMODELS C27 | Models.C27 | DRAFT/BRIDGE-OPEN | Ranks 2,3,3, bits 2,1,0, cost 6; all-traces erasure cost 5 measurements, journal-only insufficient |
| C28 | COUNTERMODELS C28 + REFLEXIVE_TRANSITION §7 | C28Operational.C28_*; C28Semantic.C28_*; VIII_C28Graph.C28_H1 (FiniteSupport); PriorityModels semantic projection | DRAFT/BRIDGE-OPEN | Explicit binary head, independent θ and x, 2^k profiles, old square + leaf, correct calibration ablation, same policy countably with replenishment; catalog 2^k only fixed full packages |
| C29 | COUNTERMODELS C29 | AccessRegression.Finite.C29_*; PriorityModels.C29 | DRAFT/BRIDGE-OPEN | A1=e1,A2=e2,W1=0,W2=e1+e2: 2 reads rank1; variant e1: early mandatory one read despite prefix rank0 |
| C30 | COUNTERMODELS C30 | AccessRegression.Finite.C30_*; PriorityModels.C30 | DRAFT/BRIDGE-OPEN | Only u of (u,v) needed, unique p=u; no u impossible; both codes good permits zero reads; x independent |
| C31 | COUNTERMODELS C31 | C31Graph.C31_*; PriorityModels.C31 | DRAFT/BRIDGE-OPEN | Disjoint edges + square → parallel edges + square → single edge + square; defects +1/−1, composite exact, intermediate not; same H1 but dynamics ablation separately |
| C32 | COUNTERMODELS C32 | CostModels.C32_*; PriorityModels.C32/cheap_dead | DRAFT/BRIDGE-OPEN | Cheap x1 no future info, expensive x1 plus θ read; goal one growth min1, two min4; exact Bellman bridge |
| C33 | COUNTERMODELS C33 | CostModels.C33_*; PriorityModels.C33 | DRAFT/BRIDGE-OPEN | Same posterior and global max2, opposite correlation; future (0,2), maxima 2 vs4; exact trajectory bridge |

## Review fences
R05-01: T38 requires finite chain dimensions for numeric subtraction, but exact sequence arbitrary dimension. R05-02: T39 Goal and all admissibility/collective/cert conditions must be invariant under per-world max; upper bounds not hidden filters. R05-03: C28 mathematical grammar and fixed-package catalog only. R05-04: diagnostics not reproduced here. R05-05: log historical attribution van Ditmarsch–Kooi, cs/0610093; no frozen-source edit. R05-06: no multi-stage extrapolation, no least operational factor, no infinite policy from separate finite horizons.

CE05-A/C have public-policy signatures in AccessRegression.v.in; CE05-B in ReviewModels.v.in; CE05-D has finite-support countable basis signatures in FiniteSupport.v.in; CE05-E has an exact Bellman instance in CostModels.v.in. None kernel-checked. All CE IDs stay separate from C01–33.

Acceptance: reviewer compares quantifiers, scopes, hypotheses, actual model, cost and conclusion with frozen clauses; verify no silent strengthening/weakening. A formal proof of a proper fragment is insufficient. After approval of corrected design and later proof, rocq check and Print Assumptions plus original corpus check. No assertion earns VERIFIED from a diagnostic or Admitted.

## PD-10/11 update
GraphFactors.v.in, EdgePackets.v.in, ReviewModels.v.in and ModelBridges.v.in add candidate T11/T27/T32/T35, edge-packet optimum, C06/07/17/18/19/23/26 and CE05-A/B/C core signatures. No isolated elaboration or proof check. All 72 IDs now have named draft statements (some are only fragments or reuse aliases); this is not full exact-signature coverage. O-ELAB must check all Section variables used only in eventual proofs: Admitted may omit them from generalized types. Make local decision, choice or basis assumptions explicit where necessary; minimize them against source. Several exact operational/graph bridges and all proof/type validation remain open; PD-12–18 add CE05-D and the other priority signatures. No acceptance status changed.

## PD-12–18 continuation (current design status)

The priority gaps received candidate signatures, not completed proofs:

| Checkpoint | Drafts | Scope |
|---|---|---|
| PD-12 | LinearAccess | Explicit public cumulative/tight/two-stage policies, visible profile premises, exact posterior and cost, factor codes |
| PD-13 | CostGame | Actual history semantics, all-prefix budget, observed residual, local König bridge and explicit CompressionOK |
| PD-14 | Cost, CostModels | Transparent nat cost carrier; C32/C33 and CE05-E direct J instances |
| PD-15 | C28Operational, FiniteSupport | Paid read/mount distinction, explicit evidence, countable chains and actual leaf graph |
| PD-16 | ChainFactor, GraphChainBridge, C31Graph | Finite dimension existence; induced graph maps; joint factor and two defects; composite cycle model |
| PD-17 | AccessRegression | CE05-A/C public policies and C29/30 common-code models |
| PD-18 | C28Semantic, C28Operational | F/C/S/D on finite realized profiles, sound-verifier-independent lower bound and odd/even resource supply |

Acceptance remains OPEN. Source text is frozen. No new kernel check, no proof registration. Candidate interfaces must be elaborated and matched clause-by-clause to the source. In particular check Section generalization, explicit premises, argument order of specialized aliases, totality of reference decisions, and that model proofs use the intended actual transitions (not a substitute arithmetic predicate). Existing fragment rows outside the priority group are still fragments.

### Priority negative controls
| Review ID | Candidate interface | Required semantic boundary |
|---|---|---|
| CE05-A | AccessRegression.Finite.CE05_A_* | Individual trace rank 2 vs one public policy minimax 3 |
| CE05-B | ReviewModels.CE05_B_* | Two incomparable minimum-size operational factors; no least |
| CE05-C | AccessRegression.Countable.CE05_C_* | Each finite horizon vs one policy with every finite prefix |
| CE05-D | VIII_ReviewD.CE05_D_* (FiniteSupport) | Equal countably infinite basis sizes with nonzero lost cycle |
| CE05-E | CostModels.CE05_E_value | Equal ell, unequal Goal and J_0 |

PD-FINAL-R1: rows CE05-A–E were compared clause by clause with the primary source `review-surk-viii-0.5` (4e4b321) `review-0.5/COUNTEREXAMPLES.md`. All match; CE05-C matches up to 0-based coordinate labels (PD_FINAL_R1_RESPONSE §1.2). R05-01–06 are mapped in §1.3 there. R05-02 now has a separating instance for each CompressionOK conjunct (`CostModels.R05_02_accept_necessary` added). None of these is kernel-checked.

PD-FINAL-R4 (independent semantic audit): re-audited O-D1–O-D3, VIII_KVec, C17Space, CE05-D/window, T20/T36/T37/T38, the 21 graph conjuncts, RCC-01…RCC-13. Six blocking defects found and fixed (R4-01 degenerate `words`/vacuous `C28_LA_wellformed`; R4-02 `LArows` from `auth` makes first install impossible and `LAAccept` reads `auth` not transcript `q` so `Sound` is false; R4-03 `GraphFactors.relative_contract_operational_transfer` false in `->`; R4-04 window `wbd`/`wV` signs disagree with countably-many `bd0`/`pushV`; R4-05 `AccessRegression.CBpolicy` loops on `Read` and never mounts; R4-06 `C28_LA_cut_rank` false span clause). The C17Space cycle space is genuinely 1-dimensional (only the perimeter; leaves are pendant) — not a defect. `C28Operational.Section R4_Regression` holds KERNEL-VERIFIED repro/non-degeneracy lemmas (`old_words_empty`, `words_le_nonempty`, `nC_positive`, `enc_length`); `coordC_valid`/`coordC_enc_dot` remain proof-design. None of the draft additions is kernel-checked against the protected corpus; the protected corpus (801/81/8) is unchanged and passes. See PD_FINAL_R4_AUDIT.md and PD_FINAL_R4_COUNTEREXAMPLES.md.

The count of 72 is ID registration only; these five review regressions are additional checks, not new author claims.

## PD-20 clause audit delta
T31 and T36 candidate general-profile interfaces added in SequentialSynthesis; detailed source clause-to-type mapping and open bridge list in [PD-20](PROOF_DESIGN_CHECKPOINT_20.md). Supersedes older nat-only / scheduler-absent descriptions, not their OPEN status. All 72 canonical IDs remain open, no full equivalence or verification claim.

## PD-21 delta
EarlyModels contains explicit candidate interfaces for C01–C05 and C09–C15; replaces prior fragment-only descriptions but not OPEN status. C06–C08 retain prior candidates. Source/model clause mapping and remaining obligations in [PD-21](PROOF_DESIGN_CHECKPOINT_21.md). No type or semantic acceptance.

## PD-22 delta
Static signature defects repaired for T02/T03/T12/T15–T19/T21–T23/T25–T26/T29/T34 as detailed in [PD-22](PROOF_DESIGN_CHECKPOINT_22.md). None accepted as exact or kernel-checked. The prior T34 total-action interface fails on an initial terminal goal with empty Act; the accepted source does not. Optional terminal policy corrects the candidate model.

## PD-23 delta (OPEN)
- T04/T13/T14: explicit finite profile; attained cardinal minimum, static weighted budget/optimum, compactness and realization premises. Audit precise minimal premises and typecheck all new interfaces. Hypergraph imports Cost (Cost has no draft dependencies).
- O-ELAB: declaration scan across all 32 draft modules found duplicate VIII_Games.R; hereditary recursion renamed R_belief. Static scan only, not a parser or compiler.
- O-REUSE: see REUSE_AUDIT.md for 11 protected source files, exact symbols and missing adapters. No reuse obligation closed by citation alone.

## PD-24 delta (OPEN)
- C24/C25/C27: LateModels.v.in adds actual belief successor, T39 Bellman/static split ablation, and explicit cumulative vs all-trace erasure vs readable-code profiles. See [PD-24](PROOF_DESIGN_CHECKPOINT_24.md). No typechecking or proof acceptance; mounting/D and physical contracts still OPEN.
- Synthesis schedule recursion binder clarified; O-ELAB remains OPEN. 33 draft modules, 72 IDs. All scientific open problems and author gate unchanged.

## PD-25 delta (OPEN)
- GraphRank/GraphFactors: explicit finite connectivity and source-profile premises; T33 extension, prefix, positive distinct-weight uniqueness, signed integer optimization candidates. ExactDynamics: explicit surjectivity in relation uniqueness/semantic factor and nonempty enabled successor in horizon bridge. C17/T27: weight/cycle and two-phase exact local interface, leaf distinction ablation, separate epistemic expansion. See [PD-25](PROOF_DESIGN_CHECKPOINT_25.md).
- O-ELAB/O-REUSE and full clause audit remain OPEN. 33 draft modules, 72 IDs; no mechanization, no author gate opened.


## PD-37 delta (OPEN)
PD-36 diagnostic 46792253020 PASS (33/33, 1397 constants, 738 closed-reported, 659 open). See [PD-37](PROOF_DESIGN_CHECKPOINT_37.md) for concrete rank/cycle reasoning and candidate extensional belief/post/certificate signatures in ExactDynamics. New draft requires isolated diagnostic. Finite canonical belief carrier, exact game and actual C23/C26 instantiation, VI weight classes, O-REUSE, E2/E3 and 72-ID audit remain OPEN. No mechanization or author gate opened.


## PD-38 delta (OPEN)
Finite canonical mask carrier, exact finite post/next candidate signatures and actual q23/q26 identity/certificate instantiation added; see [PD-38](PROOF_DESIGN_CHECKPOINT_38.md). Prior CI in progress at inspection. New exact snapshot CI required. Game/trace/weight-class bridge, O-ELAB/O-REUSE and full clause audit remain OPEN. No mechanization.


## PD-39 delta (OPEN)
PD-37 33/33 PASS (1415 constants); PD-38 30/33 FAIL (Boolean scope, two dependency cascades). Candidate scope repair, concrete Games horizon/iteration interfaces and retained-edge cycle/cochain pairing bridge; see [PD-39](PROOF_DESIGN_CHECKPOINT_39.md). Exact diagnostics and finite game/trace/VI bridge completion pending. O-ELAB/O-REUSE and 72-ID audit OPEN. No mechanization.


## PD-40 delta (OPEN)
PD-39 31/33 FAIL: unused X in GraphFactors.weight_pull_surjective lacks type; ModelBridges cascaded; canonical CI PASS. Explicit pullback map/typed X, finite labelled histories and concrete C23/C26 combined contract signatures added. See [PD-40](PROOF_DESIGN_CHECKPOINT_40.md). New exact diagnostics, actual T18 finite-profile/policy and VI bridge still required. O-ELAB/O-REUSE and full source audit OPEN; no mechanization.


## PD-41 delta (OPEN)
PD-40 exact diagnostics PASS 33/33, 1555 constants (803 closed-reported, 752 open). PD-41 adds actual T18 profile, W/buchi_win, explicit Good (distinct from progress), terminal/safe/progress reflection and combined candidate contracts. See [PD-41](PROOF_DESIGN_CHECKPOINT_41.md). New exact diagnostics and independent semantic/source audit required. O-ELAB/O-REUSE OPEN. No mechanization.


## PD-42 delta (OPEN)
PD-41 exact E1 PASS 33/33; 1599 constants (809 closed-reported, 790 open); canonical CI PASS. Concrete C23 maximality/positive equal nat costs/deletion and C26 redundant greatest factor lifted to final_contract signatures. Independent finite rank enumeration agrees with source; no semantic or proof acceptance. Source clause map and residual obligations: [PD-42](PROOF_DESIGN_CHECKPOINT_42.md). PD-42 exact diagnostics required; O-ELAB E2/E3, O-REUSE, O-GRAPH and 72-ID audit remain OPEN. STOP before mechanization.


PD-43: exact PD-42 E1 PASS; independently downloaded and reconciled both diagnostic and canonical ZIPs. 33/33 templates, 1606 source-spelled constants (810 closed-reported definitions, 607 self-admitted obligations, 189 dependent-only; no external assumption names in queried inventory); protected 801/81/8 verified. E2 inventory subaudit PASS, E2 semantic/universe scope and E3 OPEN. General T32/T35 bridge and exact C23/C26 generalized type audit in [PD-43](PROOF_DESIGN_CHECKPOINT_43.md); O-REUSE/O-GRAPH/full 72-ID clause audit remain OPEN. No draft changes or proof acceptance. STOP before mechanization.

## PD-44 delta (OPEN)
PD-44 candidate: general actual quotient, operational and certified trace contract, finite T21/T18, partition-incidence rank obstruction, and VI signed-chain/index/weight adapter added to GraphFactors.v.in. See PD44_GENERAL_CONTRACT.md. Fresh exact diagnostics required; E1 for PD-43 only, E2/E3/O-REUSE/O-GRAPH and complete clause audit OPEN. Legacy eqE-free types and remaining full T33/T35 clauses not closed. STOP before mechanization.

## PD-45 delta (OPEN)
PD-44 canonical CI PASS, diagnostic FAIL (31/33, GraphFactors:376 binder inference; ModelBridges cascade). Candidate binder fix and explicit family/relative full-contract, T35 extension/maximal/greatest/prefix and strictly ordered additive T33 interfaces; independent partition-flow and exchange arguments, representation and weak-cost limits in [PD45_GENERAL_CONTRACT.md](PD45_GENERAL_CONTRACT.md). New diagnostic and full semantic/reuse audits remain OPEN. No registered proofs or mechanization.

## PD-46 delta (OPEN)
PD-45 actual diagnostic and canonical artifacts independently downloaded and hashed; 33/33 templates, 1735 queried constants, 660 admitted, 231 dependent-only, 844 closed-reported; 801/81/8 protected corpus PASS. Scope label stale (exact 33 source blobs match). Candidate C23/C26 generic GF instantiations, mask isomorphism and semantic bridges; empty-mask raw progress discrepancy explicitly resolved on H domain, relative certified protocol transport. See [PD46_MODEL_BRIDGES.md](PD46_MODEL_BRIDGES.md). New diagnostics and complete E2/E3/O-REUSE/O-GRAPH/clause audit OPEN; no mechanization.


## PD-47 delta (OPEN)

[PD47 semantic audit](PD47_SEMANTIC_AUDIT.md): independently checked exact PD-46 archives; 33/33 drafts, 1796 source constants, 677 self-listed admitted, 275 dependent-only, 844 closed-reported; protected 801/81/8 PASS. All 33 archived source blobs match both input refs. Candidate actual component carrier/GraphRank bridge, isolated weight sections, generic ordered C23 optimum, relative composition/public word and prefix-local certified transport. 77-ID index with targeted reviews, not a completed clause audit. E2/E3/O-REUSE/O-GRAPH remain OPEN; fresh exact diagnostics required. No mechanization.
