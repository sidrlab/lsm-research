# OBLIGATIONS — open ledger

Source freeze: theory 590bb0a94ff5c229951c226dfa107bc867215564; math d4ea1bf917225231d38071fbf8bef6ebacad0b8e; review 4e4b32169ae5b08819f2e63e9aa4fa860f9dbd9b; protected baseline e50316ac87f0ae76c7fa4695bbc3b7faacf8e879. Rocq 9.3.0 only.

**Status: OPEN — PARTIAL DESIGN.** No new statement is kernel-checked. No claim of full semantic coverage or approval for mechanization. English technical documents preserve canonical Russian mathematical sources by stable ID; no source changes.

## Canonical statement obligations (all OPEN)
- **O-T01** [DRAFT/BRIDGE-OPEN] Core.T01_graph/decoder/factive — Decoder on realized image, not all observation values; prove no extra knowledge.
- **O-T02** [DRAFT/BRIDGE-OPEN] Core.T02_kernel/cells/determined/common — Information cells and all common-good sets unchanged; not just one property.
- **O-T03** [DRAFT/BRIDGE-OPEN] Core.T03_selector/finite/choice/certified/certificate_selector — Nonempty realized cells; no extraction from Prop; exact uniform policy and completeness distinction.
- **O-T04** [DRAFT/BRIDGE-OPEN] Core.T04_mono/new; Hypergraph.T04_hypergraph/no_singletons — New action iff excluded witness in larger cell; exact hypergraph criterion, singleton obstruction.
- **O-T05** [DRAFT/BRIDGE-OPEN] Core.T05 — Same fixed evaluation order and contract throughout; no metric rewriting.
- **O-T06** [DRAFT/BRIDGE-OPEN] Core.T06 — Both directions; arbitrary finite family, not only one query.
- **O-T07** [DRAFT/BRIDGE-OPEN] Core.T07 — Forward and reverse guarantee where source/target coverage holds; do not infer completeness from one-way abstraction.
- **O-T08** [DRAFT/BRIDGE-OPEN] Core.T08_semantic/not_effective/search — Existence ≠ computable selector; fair search only under actual effectiveness hypotheses.
- **O-T09** [DRAFT/BRIDGE-OPEN] Core.T09/strength — No global LPO; pointwise stabilization not finite stopping.
- **O-T10** [DRAFT/BRIDGE-OPEN] Core.T10_nodup/bound/wf — Distinguish bounded increasing real/rational sequence from well-founded order.
- **O-T11** [DRAFT/BRIDGE-OPEN] ModelBridges.T11; Models.C04/C05 — Dedicated general comparison signatures still needed; concrete examples cannot prove implication not stated.
- **O-T12** [DRAFT/BRIDGE-OPEN] Core.T12_sound/complete_finite — k=0 base, all realized outcomes; history policy vs memoryless abstraction; empty action alphabet edge case.
- **O-T13** [DRAFT/BRIDGE-OPEN] Hypergraph.T13_partition/cover/old — Exact minimum number of new symbols, not sum over old cells.
- **O-T14** [DRAFT/BRIDGE-OPEN] Hypergraph.T14_test_cover/private/arity/strength/sharp/countable_failure/compact/realize/realize_edges — Every bound and sharpness; no selector from compactness alone; finite decision for tests.
- **O-T15** [DRAFT/BRIDGE-OPEN] Choice.T15_D/F/C/S/chain/compact/countable/finite_image — Four exact iff and chain; compact F=C, countable S=D, finite all; strict examples and no effective conclusion.
- **O-T16** [DRAFT/BRIDGE-OPEN] Choice.T16_always/indicators/countable_S — Sufficient indicator condition not necessary; distinguish effective enumeration, semantic existence and stabilization.
- **O-T17** [DRAFT/BRIDGE-OPEN] Games.T17_decreasing/stabilizes/stable_at_bound/depth/no_infinite — Every reached safe prefix has successor; infinite strict progress excluded only under rank conditions.
- **O-T18** [DRAFT/BRIDGE-OPEN] Games.T18_inner_fixed/outer_fixed/T18/bounded — Büchi progress, not mere safety or arbitrary infinite strict quality; bounds and progress event.
- **O-T19** [DRAFT/BRIDGE-OPEN] Games.T19_down — No hidden pointwise assumption for collective H; failure model C11.
- **O-T20** [DRAFT/BRIDGE-OPEN] Dual.T20_pull_injective/descent/all_descend/dual_iso/extensions — All equivalences including restricted subspace, nondegenerate pairing and naturality; graph/weight bridge OPEN.
- **O-T21** [DRAFT/BRIDGE-OPEN] Games.T21_horizon; ExactDynamics transfer bridge — Action bijection/translation and all outcomes; exact belief quotient; both horizon and infinite progress.
- **O-T22** [DRAFT/BRIDGE-OPEN] Strategic.T22_count/T22 — No vacuous win at dead prefix; bound by strategies and maximal areas; collective exception.
- **O-T23** [DRAFT/BRIDGE-OPEN] Repair.T23_exact/recurrence — Static only; all outcomes; optimality and attainment; adaptive vs fixed cost separate.
- **O-T24** [DRAFT/BRIDGE-OPEN] Choice.T24/D_kernel/finite — For restricted P require membership of tested indicators; distinguish expressive inclusion and effective realizability.
- **O-T25** [DRAFT/BRIDGE-OPEN] Choice.T25_closed/no_D_gain — All accessible initial profile retained, no external info; D not F/C/S unless separate proof.
- **O-T26** [DRAFT/BRIDGE-OPEN] Layers.T26_trans/bound — Common fixed Ω and benchmark; independent certificate, no existence of physical mechanism assumed.
- **O-T27** [DRAFT/BRIDGE-OPEN] ModelBridges.T27; Models.C16 — All eight combinations, not merely pairwise independence; C17 nontrivial combined model.
- **O-T28** [DRAFT/BRIDGE-OPEN] Choice.T28_F_translate/F_atoms/order/strict/C — Complete profile order reduced to F; local C analog; restricted P countermodel; no effective translator without witness.
- **O-T29** [DRAFT/BRIDGE-OPEN] Choice.T29_local/compact — New atoms C; preserve C/S/D, F only compact; noncompact first-one example; operational assumptions.
- **O-T30** [DRAFT/BRIDGE-OPEN] Synthesis.T30/mono/strict_one/compile_correct — P_b for arbitrary Boolean functions monotone; linear criterion exact; new nonzero parity strict at b=1; full D unchanged.
- **O-T31** [DRAFT/BRIDGE-OPEN] Synthesis.T31_stage/budget_nat/ablation — Exact general-price k(na+c), capacity, nonempty M, restricted alphabet injectivity, affine dimension, amortization; nat only currently.
- **O-T32** [DRAFT/BRIDGE-OPEN] GraphFactors.T32; GraphRank; ExactDynamics; ChainFactor — Actual graph quotient with retained edge IDs; all semantics/invariants iff auxiliary forest under stipulated local conditions.
- **O-T33** [DRAFT/BRIDGE-OPEN] GraphRank.T33_exchange/maximal/greatest/greedy — Greatest iff nonloops forest; prefix realization, distinct-weight uniqueness, nonpositive weight profile; nat draft only.
- **O-T34** [DRAFT/BRIDGE-OPEN] Games.T34_fixed/rank/T34 — Exact public/hidden state, joint constraints, all outcomes; minimal resource, ∞ and stop semantics.
- **O-T35** [DRAFT/BRIDGE-OPEN] GraphFactors.T35/prefix/maximal/greatest/perspective/independent; GraphRank; ChainFactor; ExactDynamics — Exact quotient iff ranks equal, maximal/greatest quotient, hereditary zero defect; exchange only independent generators.
- **O-T36** [DRAFT/BRIDGE-OPEN] Synthesis.T36_necessary/rank_lower/extension; LinearAccess specialization — All-prefix equality by one policy; mandatory signature path for minimax; full erasure vs transcript-only; public arbitrary L_i scheduler OPEN.
- **O-T37** [DRAFT/BRIDGE-OPEN] LinearAccess.T37_*; cumulative_scheduler/tight_scheduler/two_scheduler; posterior_exact/affine; factor_code_exact; F2.two_stage_* — All branch quantifiers, realized path only; no future oracle; exact two-stage lower/attainment; factor operational only under access/price conditions; CE-A/B/C.
- **O-T38** [DRAFT/BRIDGE-OPEN] ChainFactor.T38_*; GraphChainBridge.T38_joint_exact/joint_finite; graph_boundary_square; EdgePackets; ExactDynamics.T38_* — Finite dim only; actual vertex/edge chain bridge, both defects, dynamics+certs, packet selection, composition, atomic contract, CE-D.
- **O-T39** [DRAFT/BRIDGE-OPEN] CostGame.T39_* (history_optimum/all_prefix_budget/initial_threshold/observed_residual included); explicit CompressionOK — Goal + all collective/admissibility ell-invariant; no branch filtering; exact public-state updates, reserve, unbounded caveats and CE-E.
- **O-C01** [DRAFT/BRIDGE-OPEN] Models.C01 — Two worlds incompatible actions, distinct observation repairs; bridge realized cell.
- **O-C02** [DRAFT/BRIDGE-OPEN] Models.C02 — Three pairwise compatible domains but triple conflict; minimum two colors, no singleton/pair edge.
- **O-C03** [FRAGMENT] Models.C03 (fragment) — Constant observation and arbitrary postprocessing cannot split two worlds; replace trivial equality with full kernel statement.
- **O-C04** [DRAFT/BRIDGE-OPEN] Models.C04 — Functional rank grows, loss of determined t; exact source/target models.
- **O-C05** [DRAFT/BRIDGE-OPEN] Models.C05 — Epistemic access grows at fixed functionality; use same benchmark.
- **O-C06** [DRAFT/BRIDGE-OPEN] Core.T08_semantic/not_effective — Direct instantiate halting selector with finite action encoding; no new undecidability premise.
- **O-C07** [DRAFT/BRIDGE-OPEN] Core.T09/strength — Reuse exact VII-C02 stable-but-not-local with local stream_LPO.
- **O-C08** [DRAFT/BRIDGE-OPEN] Models.C08 — Strict rational q_n=1−2^-n bounded; no finite termination follows.
- **O-C09** [FRAGMENT] Models.C09 (fragment) — Keep/forget identical initial improvement; exact R1,R2,R3 and winning horizon distinction.
- **O-C10** [FRAGMENT] Models.C10 (fragment) — Unsound certificate acceptance and metric rewrite not true improvement; encode actual cert/predicate.
- **O-C11** [FRAGMENT] Models.C11 (fragment) — One action, collective cap; hereditary, minimal bad size r+1; show transition and local Good.
- **O-C12** [DRAFT/BRIDGE-OPEN] Models.C12 — Three worlds, two-step policy codes; pairs compatible, all incompatible; explicit policy area.
- **O-C13** [DRAFT/BRIDGE-OPEN] Models.C13 — Four worlds, 3 fixed tests necessary, 2 adaptive suffice; unit-cost value.
- **O-C14** [FRAGMENT] Models.C14_profiles (fragment) — Prefix activation, 2^j profiles, memory of prior bit, exact n-j horizon; not synthesis.
- **O-C15** [FRAGMENT] Models.C15 (fragment) — Expressive target exists but no legal transition; replace trivial proposition with actual mechanism/profile.
- **O-C16** [DRAFT/BRIDGE-OPEN] Models.C16 — Eight independent combinations, explicit functional/structural/epistemic flags.
- **O-C17** [DRAFT/BRIDGE-OPEN] ModelBridges.C17/labels — Square plus two leaves; merge leaves and edges, H1 iso; right relation/readout and nonzero class preserve.
- **O-C18** [DRAFT/BRIDGE-OPEN] ModelBridges.C18 — Full coordinate stream, add has_one; D equal, F/C grow, S via local LPO.
- **O-C19** [DRAFT/BRIDGE-OPEN] ModelBridges.C19 — P={has_one}, constant vs coordinates: F both empty, S/D differ; restricted benchmark exception.
- **O-C20** [DRAFT/BRIDGE-OPEN] Models.C20 — 4-dim parity e1+e2 old 2, new 1; no semantic D gain.
- **O-C21** [DRAFT/BRIDGE-OPEN] Models.C21 — 11 candidates initially, 10 next; prices 5/10 at unit costs; actual schedule bridge.
- **O-C22** [DRAFT/BRIDGE-OPEN] Models.C22 — B4 impossible, B5 first yes second no, insufficient slots separately.
- **O-C23** [DRAFT/BRIDGE-OPEN] ModelBridges.C23 — Four maximal forests, no greatest; deleting one edge gives unique greatest.
- **O-C24** [FRAGMENT] Models.C24 (fragment) — Collective H requiring ≥2 worlds; exact measurement creates singleton and violates H.
- **O-C25** [DRAFT/BRIDGE-OPEN] Models.C25 — Constant observation charges executor, enables progress; exact game vs static redundancy.
- **O-C26** [DRAFT/BRIDGE-OPEN] ModelBridges.C26 — Overlapping triangle r_H=r_L=2, redundant generator; exact quotient not matroid on arbitrary lists.
- **O-C27** [DRAFT/BRIDGE-OPEN] Models.C27 — Ranks 2,3,3, bits 2,1,0, cost 6; all-traces erasure cost 5 measurements, journal-only insufficient.
- **O-C28** [DRAFT/BRIDGE-OPEN] C28Operational.C28_*; C28Semantic.C28_*; VIII_C28Graph.C28_H1 (FiniteSupport); PriorityModels semantic projection — Explicit binary head, independent θ and x, 2^k profiles, old square + leaf, correct calibration ablation, same policy countably with replenishment; catalog 2^k only fixed full packages.
- **O-C29** [DRAFT/BRIDGE-OPEN] AccessRegression.Finite.C29_*; PriorityModels.C29 — A1=e1,A2=e2,W1=0,W2=e1+e2: 2 reads rank1; variant e1: early mandatory one read despite prefix rank0.
- **O-C30** [DRAFT/BRIDGE-OPEN] AccessRegression.Finite.C30_*; PriorityModels.C30 — Only u of (u,v) needed, unique p=u; no u impossible; both codes good permits zero reads; x independent.
- **O-C31** [DRAFT/BRIDGE-OPEN] C31Graph.C31_*; PriorityModels.C31 — Disjoint edges + square → parallel edges + square → single edge + square; defects +1/−1, composite exact, intermediate not; same H1 but dynamics ablation separately.
- **O-C32** [DRAFT/BRIDGE-OPEN] CostModels.C32_*; PriorityModels.C32/cheap_dead — Cheap x1 no future info, expensive x1 plus θ read; goal one growth min1, two min4; exact Bellman bridge.
- **O-C33** [DRAFT/BRIDGE-OPEN] CostModels.C33_*; PriorityModels.C33 — Same posterior and global max2, opposite correlation; future (0,2), maxima 2 vs4; exact trajectory bridge.

## Shared obligations (all OPEN)
- O-REUSE: complete source and actual formal interface inventory for prior eight libraries; check import/namespace/axioms, exact prior theorem correspondence.
- O-ELAB: isolated signature elaboration, notation and universe audit, fix obvious shadowed S, explicit imports; no active .v or build edits. Do not treat draft compilation with holes as verification.
- O-LOGIC: exact constructive assumptions per lemma, finite choice of Type witnesses, local DecProp/CountChoice/stream_LPO; generic subspace basis existence needs local classical or supplied effective basis, not unconditional constructive claim. Remove unjustified assumptions from draft or report discrepancy.
- O-CORE: certified selectors, effective search, reverse representation transport, empty-action horizon case, exact histories.
- O-HYP: finite minimal obstruction deletion; private witnesses; finite decidability of tests and maximal independent subsets; compact finite intersection property.
- O-PROFILE: finite table/countable uniform coding, all strict examples, restricted benchmark and fixed-point equivalence, no hidden effective claims.
- O-GAME: exact realized branches, prefix nondead, finite strategy enumeration/count, nested fixed-point sound/completeness, resource and min attainment.
- O-COST: ordered nonnegative additive cost profile, finite extrema and witnesses, general prices (nat specializations insufficient); observed residual only cancellative or translated state.
- O-F2: fixed length closure, rank exchange, span equivalence, double annihilator, affine replay, relative basis and two-stage joint optimum; constructive deterministic basis schedule.
- O-LIN: arbitrary field laws, Steinitz, subspace basis under explicit logic, rank-nullity, quotient dimension, dual extension and actual graph weight/cycle pairing.
- O-GRAPH: component rank and incidence proof; quotient on vertices retaining edges, local stability closure; T32/T35 full semantic bridges; distinct/nonpositive weights; edge packet minimal cost.
- O-TRACE: public information update/replay, exact quotient lift from any representative, observation-label compatibility and policy translation; no hidden actual-world parameter.
- O-T36-SCHED: one causal policy on arbitrary public reveal, tagged disjoint circuits, exact prefix equality and price; erase all dependent artifacts for independent retraining.
- O-T37-OPER: actual grammar and contract bridge, prefix schedules, finite termination of each stage, two-stage construction W1 basis first, quotient signatures and access-price conditions.
- O-T38-PACKET: full vertex/edge maps, incidence commuting, exact sequence quotient graph, finite dim existence, packet basis with same kernel, exact labeled dynamics and certificate transport, atomic versus prefix obligations.
- O-T39-STATE: exact (w,d) set and all prefix outcomes, finite plan attainment, no empty branches, observed costs, unbounded finite-branching caveat, max-plus terminal Goal and all constraints.
- O-MODELS: upgrade fragments to full source-equivalent examples; C06/07 reuse alias and C17/18/19/23/26 concrete model elaboration; C28–33 bridges to canonical predicates.
- O-CE05-A: 3-stage example b,u,v; offline max2, common policy min3; independent proof with public causal schedule.
- O-CE05-B: W=e3; A1=span(e1,e2), A2=span(e1+e3,e2+e3); U_a/U_b minimal dim2, intersection infeasible, no least factor.
- O-CE05-C: finite-support countable θ, all finite horizons achievable, any finite initial transcript misses future coordinate; no single infinite policy.
- O-CE05-D: countable two-leaf components plus square; dim A=dim C=aleph0 yet lost cycle nonzero; no cardinal subtraction.
- O-CE05-E: CostModels.CE05_E_value states actual optional ell equality, different Goal and J_0; proof/type and semantic validation open.
- O-R05-04: preserve diagnostic algorithms in future authorized revision, not required to prove theorem; no invented reproducibility counts.
- O-R05-05: historical citation correction logged, no modification to frozen source.

## Prospective research (excluded from approval and 72-count)
- RP05-01: Nonanticipating access-loss price; compact state (i,s,Q,λ), efficient alternatives to subspace enumeration. Status RESEARCH-OPEN; not a theorem obligation for acceptance of VIII 0.5.
- RP05-02: Operational linear factor feasibility and Pareto/minimal vs least; CE05-B. Status RESEARCH-OPEN; not a theorem obligation for acceptance of VIII 0.5.
- RP05-03: Countable continuation under locally finite access and supply; no horizon compactness without assumptions. Status RESEARCH-OPEN; not a theorem obligation for acceptance of VIII 0.5.
- RP05-04: Relative causal ablation of knowledge, synthesis, and newly built calibration. Status RESEARCH-OPEN; not a theorem obligation for acceptance of VIII 0.5.
- RP05-05: Relative H09 indistinguishability across reachable mechanisms; absolute H09 open. Status RESEARCH-OPEN; not a theorem obligation for acceptance of VIII 0.5.
- RP05-06: Operational comparison of grammars and transaction/atomic package semantics; higher complexes. Status RESEARCH-OPEN; not a theorem obligation for acceptance of VIII 0.5.

H09, LSM-N01, LSM-N04 remain OPEN. H10/H10-L unchanged and not general theorems established by special models.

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

### Refined unresolved obligations
- O-PD12-QUOTIENT: transport retained public histories/permissions/physical contracts through factor_code; exact quotient policy theorem, not code fibers alone.
- O-PD13-LOGIC: local finite branching compactness proof and finite-resource embedding; static R4 and generalized price bridges; check compression extensionality and exact terminal conditions.
- O-PD14-INSTANCE: elaborate actual CostGame.J/update/ell aliases and finite reflectors, check exact values and physical readout/leaf links.
- O-PD15-CHAIN: build finite-support setoid/vector-space bridge, prove actual incidence and basis maps; CE05-D no dimension subtraction.
- O-PD16-FACTOR: full exact belief and certificate transport; all related Bellman/fixed-point consequences; instantiate C31 constant labels, distinguish atomic contract from physical execution.
- O-PD17-REPLAY: complete deterministic public prefix reasoning and nonanticipating minimax; C29/30 independent x and graph invariants.
- O-PD18-C28: exact correspondence of public histories, syntactic vs semantic verifier, finite tree restriction, dependent-profile lower bound, actual resource accounting, VII language bridge and source-equivalence. Physical material availability remains an explicit model premise.
- O-ELAB and O-REUSE remain OPEN. All formal proof obligations remain OPEN. RP05-01–06 remain research only.

## PD-20 delta (all OPEN)
- O-T31: SequentialSynthesis.T31_budget_general/restricted/posterior_singleton/affine/evaluation_minimum/amortization_nat; general additive budget candidate replaces nat-only gap, not a verified proof. Remaining: operational schedule/certificate/installation equivalence, repeated-evaluation and real/rational amortization, elaboration.
- O-T36: SequentialSynthesis.affine_necessary/T36_prefix_lower/prefix_exact/price_exact/mandatory_minimax/mount_bridge/combo_sound/combo_complete; candidate reference policy over actual history. Remaining: fixed-map explicit threshold, erasure model C27, actual certificate checker and physical mount contract, normalized unreachable reveal extension, all elaboration and proof obligations.
- O-ELAB: verify Synthesis.schedule_ok/total_bound recursive binder/structural recursion; new module requires F2, Synthesis, Cost. No Rocq installed here.

## PD-21 delta (OPEN)
- O-C01–C05/C09–C15: EarlyModels candidate exact interfaces, see PD-21 row map; semantic bridges and elaboration still required. C06–C08 unchanged.
- O-T02/O-ELAB: Core.T02_common omitted argument u (static source type mismatch).
- O-T03: T03_selector is a definitional restatement, not general cellwise sufficiency; explicit choice profile must be checked.
- O-T15/O-T19/O-T21/O-ELAB: essential Section hypotheses in Choice and Games may vanish under Admitted; explicit premise audit and repair pending. Do not confuse this with verified type error or source defect.

## PD-22 delta (OPEN)
- O-T02: missing u corrected in draft; O-ELAB pending.
- O-T03: symbol-extensional selector/graph and finite certificate criteria drafted; prove extraction without proof irrelevance, validate all downstream calls.
- O-T12/O-T34: optional policies permit empty action carrier at terminal; old T34 total-action countermodel recorded. Prove finite complement adversary and resource bridge.
- O-T15/O-T16/O-T17/O-T18/O-T19/O-T21/O-T23/O-T25/O-T26/O-T29: explicit premises added in corresponding modules. T21_buchi_iter candidate common-bound transfer; stabilization bridge OPEN. Audit actual generalized types and avoid unnecessary strengthening in constructive directions.
- O-T22: finite carrier coverage and nonempty profile explicit. Remaining strategy-area/hypergraph bounds OPEN.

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

## PD-26 delta (OPEN)
Diagnostic setup only: baseline 81 modules compiled in run 46767253501 (not a new full audit); draft dependency order returned 49 entries for 33 targets. Diagnostic-only fix 45c61194ef1405fe5f91583e45702b371676e12c, run 46767690126 not yet concluded. O-ELAB remains OPEN, no draft compiled. C23/C26 concrete graph bridge plan and static risks in PD-26; O-REUSE and full clause/assumption audit OPEN. No proof registration or mechanization.

## PD-28 delta (OPEN)
Rocq diagnostic 46771655312: 23/33 draft modules elaborate with holes; Synthesis syntax error at Stage binder, nine downstream blocked imports. Candidate syntax correction in PD-28. O-ELAB requires fresh exact-snapshot diagnostic and generalized signatures/assumptions, not mere compilation. O-REUSE and C23/C26 remain OPEN. No proof closure.

## PD-29 delta (OPEN)
Diagnostic 46775520537: 24/33 draft modules elaborate with holes, 3 primary failures, 6 cascades. Synthesis correction confirmed. Candidate type/name annotations in SequentialSynthesis, PriorityModels, Models. O-ELAB/O-REUSE require further evidence; no proof closure.

## PD-30 delta (OPEN)
Diagnostic 46782456495: 25/33 draft modules elaborate with holes; two primary failures and six blocked imports. Candidate scope and type corrections in Models and PriorityModels. Generalized-signature audit and semantic equivalence still required. O-ELAB/O-REUSE OPEN.

## PD-31 delta (OPEN)
Diagnostic 46783084408: 28/33 elaborate with holes, 3 primary failures, 2 blocked imports. Candidate type/import corrections in ModelBridges, CostModels, C28Operational. Generalized signatures/assumptions and natural/rational transport audit outstanding. O-ELAB/O-REUSE OPEN.

## PD-32 delta (OPEN)
Diagnostic 46786572622: 30/33 elaborate with holes, 2 primary failures, 1 blocked import. Candidate fixes: universe-polymorphic SequentialSynthesis (NatCost instantiation in LateModels), explicit Eval carrier for C28_profiles. Re-elaborate all dependent declarations and inspect generalized types/assumptions. No proof closure.

## PD-33 delta (OPEN)
Diagnostic 46787639851 PASS: 33/33 templates elaborate with holes. O-ELAB E1 PASS on PD-32, E2 (generalized types/universes/assumptions) and E3 (source premise correspondence) OPEN; no theorem closure. O-REUSE/C23/C26 OPEN. Diagnostic-only declaration inventory planned; no canonical infrastructure changes.

## PD-34 delta (OPEN)
PD-33 actual diagnostic artifact 15560801955 verified by SHA-256: 1326 constants reconciled with source, 714 closed-reported, 612 open, 500 explicitly admitted assumption names, 112 dependent-only, no other names. Candidate removal of redundant Section premises for T15/T19/T21; explicit hypotheses retained. E1/E2 rerun required on PD-34, E3 still OPEN. O-REUSE and C23/C26 OPEN.

## PD-35 delta (OPEN)
Choice T16/T25/T29 redundant Section premises removed; explicit premises retained. T25_finite_family and T29_family_atoms/family add candidate family-level clauses, with fixed per-test program realization and explicit local DecProp/CountChoice. Expected +4 constants/+3 holes; not yet machine observed. E1/E2/E3 recheck required; O-REUSE, C23/C26 and full source audit OPEN.

## PD-36 delta (OPEN)
PD-35 diagnostics PASS (33/33, 1330 constants). Actual23/Actual26 in ModelBridges instantiate actual GraphFactors rank, quotient and factor predicates; finite profile, rank equations, maximal/greatest/optimality and redundancy are candidate obligations. Re-elaborate; full belief/trace/certificate transport and field cycle proofs remain OPEN. O-ELAB/O-REUSE OPEN.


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

## PD-FINAL delta (OPEN — stage not complete)

Deliverables:
- [PD_FINAL_SEMANTIC_AUDIT](PD_FINAL_SEMANTIC_AUDIT.md) (Block A, 77/77);
- [PD_FINAL_CONTRACTS](PD_FINAL_CONTRACTS.md) (Blocks B, D);
- [PD_FINAL_MACHINE_EVIDENCE](PD_FINAL_MACHINE_EVIDENCE.md) (Blocks C, E).

Closed on evidence:
- **O-ELAB E1/E2/E3**, with limits L-CE05 and L-LONG.
- **O-REUSE**: inventory and classification; reuse claims downgraded to 7 FORMAL uses.
- **O-GRAPH** at design level, except L-GRAPH.
- **E-B1, E-B2**, and **R-A2** (T37 premise records match the author profile).

Fixed defects:
- A-T11 (`EarlyModels.T11_separations`);
- T17_depth duplicate premise;
- the false GraphFactors comment on Section abstraction;
- `id-matrix.mjs` statement truncation;
- reuse-continuity DESIGN detection.

New instance links: `C31Graph.C31_T38_composition_instance` and `ModelBridges.C17_T21_instance`.

Open:
- **O-D1**: LinearAccess → AccessRegression.Public embedding, and C28 as a LinearAccess instance.
- **O-D2**: C17 → Dual.T20/ChainFactor through Space instances.
- **O-D3**: CE05-D → T38_iso_iff.
- ~~A-CE05~~: withdrawn in PD-FINAL-R1 (the primary source is the R05 review branch 4e4b321).
- **R-A1, R-A3, R-B1, R-B2, L-GRAPH.**
- **Gaps A-T16/T20/T21/T22/T26/T29/T34** (no formal declaration; instance routes are in the audit §3.3).

H09, N01 and N04 remain OPEN. H10/H10-L are unchanged. Nothing is mechanized; no 0.6 and no merge.

## PD-FINAL-R1 delta (OPEN)

Response: PD_FINAL_R1_RESPONSE.md. Premises and universes: PD_FINAL_ASSUMPTION_AUDIT.md. Review package: PD_FINAL_REVIEW_PACKAGE.md.

- **Closed:** A-CE05 and L-CE05 (CE05-A–E vs R05 primary text); R05-01, R05-02 (every CompressionOK conjunct witnessed; `CostModels.R05_02_accept_necessary`) and R05-06 verified in the templates; the universe-normalization flaw (replaced by tools/universe-audit.mjs: 5 entailed, 62 strict generalizations, 0 hidden strengthening); EdgePackets T38_packet_exists ⇐ (local EM; necessity split out).
- **Re-opened:** O-ELAB E3 and O-REUSE (the content-contract criterion is not met). O-GRAPH closure withdrawn pending RV-PD-05.
- **New:** O-R1-PB (constructive status of T38_packet_basis); O-R1-UC (∃-functional statements of Dual need unique choice or Type-level coordinates).
- **For author approval:** R05-05 (FOUNDATIONS §12 attribution of cs/0610093 → van Ditmarsch–Kooi; the frozen file is not edited).
- **Open, in order:** RV-PD-03 contracts; RV-PD-04 (R-B2: 85 GraphFactors / 13 GraphRank / ModelBridges; R-A1/R-A3/R-B1); RV-PD-05 (O-D1/O-D2/O-D3, L-GRAPH, A-T gaps); RV-PD-02 remainder (Hypergraph, Games, GraphFactors/GraphRank, L-LONG); one-snapshot regeneration of id-matrix / decl↔ID / import graph.

H09, N01 and N04 remain OPEN; H10/H10-L are unchanged; no mechanization, no 0.6, no merge.

## PD-FINAL-R2 (OPEN)

See [PD_FINAL_R2_RESPONSE.md](PD_FINAL_R2_RESPONSE.md).
- **CLOSED:**
  - RV-R1-01: C33 interpretation corrected; `R2_cost_dependent_breaks_ell`; clause-wise necessity limits.
  - RV-R1-02: two-path `=` entailment; regression tests; REF graph in CI.
  - R-B2: 214/214 exact deletions; truth audit.
  - O-R1-PB: local `lem`; ∇ℚ meta-argument.
  - O-R1-UC: `coordinate_system`, the minimal premise.
  - R-A1: T15 DecProp→EM, a strict generalization; WLEM necessity.
  - R-A3: T38_defects constructive from witnesses.
  - Edge-ID: eqE ⇔ Type-level edge index; not derivable from the Prop record.
  - Missing consequences A-T20, A-T21, A-T22, A-T26, A-T29, A-T34, C21 (eae7f4d, 916e29a; CI PASS); C17 already present; A-T16 DOC_ONLY (justified).
  - E3 truth audit on paper of Hypergraph and GraphRank: no defect (over-premised: T14_compact inhabitedU, rank_add nd).
  - Import graph, id-matrix (77/77 C2) and inventory regenerated against 916e29a (runs 47005128374/491).
- **OPEN:**
  - Rocq instances for O-D1, C28-in-LinearAccess, O-D2, O-D3 (contracts fixed in R2 §5);
  - L-GRAPH (c);
  - E3 written proofs (relative_contract_generated, T36/T37 L-LONG);
  - author approvals (R05-05; local binders `lem` and `coordinate_system`).

## PD-FINAL-R3 delta

See [PD_FINAL_R3_RESPONSE.md](PD_FINAL_R3_RESPONSE.md). Draft content `09b1fc6` (fix rounds 9d7f9d7 → a76cc7f → d781b67 → 4d5192d → fb321f0 → 2370612 → 09b1fc6); frozen files and protected corpus untouched; no new draft files (33/33), no new load paths (81 modules), no global axioms, no weakened statements.

- **CLOSED on CI PASS of `09b1fc6` (runs 47034121160 / 47034120979, commit-back ab7992d):**
  - O-D1 (RV-R2-01): span measurement class fix formalized (`AccessRegression.RV_R2_01_counterexample`, `pub_access`); run-projection embedding with preserved invariants; cost recoverable; Public = restricted-profile abstraction, NOT an exact factor (`Public_not_exact_factor`); three-way certificate-semantics separation; C28 as LinearAccess instance in Independent/Dependent/CutAfterFirst (`C28_LA_*`, no ∃π∀k instance per R05-06).
  - O-D2: `Linear.VIII_KVec` tuple Spaces; `ModelBridges.C17Space` — boundaries/cycle spaces/coordinate systems/cycle-map injectivity+surjectivity/`C17_T20_dual_instance` (Dual.T20_dual_iso)/`C17_T38_iso` (ChainFactor.T38_iso_iff)/exact weight-class correspondence.
  - O-D3: CE05-D push onto + non-reflection (`VIII_ReviewD`) and the N=0 window Space square (`VIII_ReviewDWindow`) with `W_lost_nonzero`/`W_not_cycle_iso`; adapter obstruction kept exact; `T38_defects` NOT instantiated (R05-01 by typing).
  - Priority III: 21 named conjuncts + decompose/recompose; `relative_contract_transitive`/`relative_certified_transitive` (composition along chains); operational transfer (states/histories/policies/collective H); certificate content (translator composition, public words); `local_criterion_exact_scope` (limits). L-GRAPH (c) closed for finite chains; generalizations stay open.
  - Priority II (L-LONG): clause-by-clause T36/T37 reconstruction in R3_RESPONSE §6 with exact template anchors; residual gaps (a)-(c) recorded, non-blocking.
  - O-REUSE (RV-PD-03): REUSE_AUDIT "RV-PD-03 content contracts" RCC-01…RCC-13; PD-39 remains the single carried formal obligation.
- **OPEN (exact):**
  - primary-source check of realizability/effective-topos remarks — blocked: sandbox outbound restricted to github/npm/pypi this stage;
  - PD-39 (VI cochain interface) — formal basis of RCC-09;
  - author approvals: R05-05; local binders `lem`, `coordinate_system`; R3 profile changes registry (R3_RESPONSE §10, items 1–6);
  - by standing scope: H09, general N01/N04, L-GRAPH beyond finite chains, T36 minimax beyond `target_only`.
- **Snapshot:** done — id-matrix (77/77, C2 none) and design inventory regenerated against 09b1fc6; evidence commit-back `ab7992d` under `evidence/ci/`; the temporary `evidence/diag-failures/` capture removed from the final snapshot.

## PD-FINAL-R4 delta (independent semantic audit — PASS, residual assumptions registered)

See [PD_FINAL_R4_AUDIT.md](PD_FINAL_R4_AUDIT.md), [PD_FINAL_R4_COUNTEREXAMPLES.md](PD_FINAL_R4_COUNTEREXAMPLES.md), [PD_FINAL_R4_RESPONSE.md](PD_FINAL_R4_RESPONSE.md). Base `55f35ea`; fixes in `C28Operational.v.in`, `GraphFactors.v.in`, `FiniteSupport.v.in`, `AccessRegression.v.in`.

- **6 blocking defects found and fixed (machine-checked where possible):**
  - **R4-01** `C28_LinearInstance.words` degenerate (base `[]` ⇒ `nC=0`, vacuous `C28_LA_wellformed`): replaced by `words_le`/`words_eq` (full binary prefix tree, `nC=2^{k+1}−1≥1`). KERNEL VERIFIED repro `old_words_empty` + `words_le_nonempty`/`nC_positive`/`enc_length` in `C28Operational` §R4_Regression.
  - **R4-02** `LArows` read `auth` (first install impossible) and `LAAccept` read `auth` not transcript `q` (false `Sound`): fixed to `current::heads` and transcript `q` with `sub nC (LAA f)(transcript_rows q)`.
  - **R4-03** `GraphFactors.relative_contract_operational_transfer` false in `->` (backward pullback not implied by base contract): restricted to forward equivalence + separate `relative_contract_operational_pullback` with strengthened hypotheses. `relative_certified_transitive` conclusion `relative_certificate_exact X Z` is valid (translators compose); comment clarified.
  - **R4-04** `FiniteSupport.VIII_ReviewDWindow` `wbd`/`wV` signs/grouping disagreed with countably-many `bd0`/`pushV`: corrected to oriented `dst +c, src −c` and left-collapse.
  - **R4-05** `AccessRegression.CBpolicy` keyed on `completed` (looped on `Read`, never mounted): fixed to key on `known` gated by `completed`.
  - **R4-06** `C28_LA_cut_rank` false span clause: replaced by `succeeds ... 2 P f -> False` (impossibility of second install under cut).
- **R3 blocks re-audited SEMANTIC PASS:** O-D1 (counterexample true/true/false, Public ≠ exact factor), O-D2 (`VIII_KVec`/`C17Space`; C17 cycle space is genuinely 1-dim — only the perimeter, leaves pendant), O-D3 (window now matches countably-many model), T20/T36/T37/T38, the 21 graph conjuncts, RCC-01…RCC-13. `C28_LA_dependent_span` is a necessary inclusion lemma, not the rank-k−1 proof (rank via `C28_dependent`+`T37`).
- **CLOSED (no new vacuous claims):** all six R4 defects; the R3 obligations remain closed as recorded above.
- **OPEN (exact, unchanged scope):** primary-source realizability check (sandbox network); PD-39 (basis of RCC-09); author approvals (R05-05, `lem`, `coordinate_system`, R3 profile registry §10); standing scope H09, general N01/N04, L-GRAPH beyond finite chains, T36 minimax beyond `target_only`.
- **Snapshot:** 33/33 ELABORATED_WITH_HOES; protected 81 modules 1267/1267 PASS; universe audit hidden 0; id-matrix 77/77; `Section R4_Regression` KERNEL VERIFIED. Final SHA and CI run IDs in the R4 close-out commit (`evidence/ci/<sha7>/`).
