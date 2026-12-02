# PROOF_PLAN — SURK-VIII 0.5

Source freeze: theory 590bb0a94ff5c229951c226dfa107bc867215564; math d4ea1bf917225231d38071fbf8bef6ebacad0b8e; review 4e4b32169ae5b08819f2e63e9aa4fa860f9dbd9b; protected baseline e50316ac87f0ae76c7fa4695bbc3b7faacf8e879. Rocq 9.3.0 only.

**Status: OPEN — PARTIAL DESIGN.** No new statement is kernel-checked. No claim of full semantic coverage or approval for mechanization. English technical documents preserve canonical Russian mathematical sources by stable ID; no source changes.

## Architecture and order
Phase D0: baseline pin, exact source inventory and reuse audit (not yet full prior-file reading). D1: Core, Hypergraph, Choice, Games, Strategic, Repair, Layers, Cost. D2: generic Linear + Dual and finite F2 + Synthesis; graph rank. D3: LinearAccess, ChainFactor, ExactDynamics, CostGame; explicit graph/physical/scheduler bridges. D4: actual concrete models and negative controls. D5: independent semantic review of design and complete all remaining exact signatures; freeze only after owner approval. Implementation later on separate owner-authorized branch. No changes to original libraries or verification configuration here.

## Reuse and trusted boundary
GSF.Observation.T03_graph/T03_function; SURKII.Interpretations.ker/refines/joint_kernel/joint_redundant; SURKIV.Factor.tuple_exact_factor/binary_exact_factor; SURKV.Futures.family_joint_queries and Certificates; SURKVI.Dimension/Restriction (weight classes, not generic arbitrary-field linear algebra); SURKVII.Semantics/Language/Levels/C02/Streams/Jump/Machine/MachineModel/Resources/Extension/CompactBridge. Actual inspected declarations listed in PD-01. Need exact qualified imports, signatures and dependency verification for every remaining reuse before promotion. Existing eight _CoqProject files inspected. Do not treat external rank-nullity, Steinitz, matroid, compactness, well-order, König, or minimax theorem as axioms. Either prove via listed helper obligations or isolate explicit local conditional theorem and separate proof obligation. No external package decision approved.

## Per-assertion design cards
### VIII-T01
- Source: FOUNDATIONS §3 T01
- Candidate formal interface: Core.T01_graph/decoder/factive
- Dependencies (design, not established imports): —
- Constructive profile: Constructive relational graph; decoder requires explicit description
- Lemma/proof strategy: Kernel equality ↔ single-valued realized factor; actual-world membership gives factivity; GSF.Observation.T03_graph
- Semantic acceptance / difficulty: Decoder on realized image, not all observation values; prove no extra knowledge
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-T02
- Source: FOUNDATIONS §3 T02
- Candidate formal interface: Core.T02_kernel/cells/determined/common
- Dependencies (design, not established imports): T01
- Constructive profile: Constructive
- Lemma/proof strategy: Postprocessing paired with original observation; kernel equalities
- Semantic acceptance / difficulty: Information cells and all common-good sets unchanged; not just one property
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-T03
- Source: FOUNDATIONS §3 T03
- Candidate formal interface: Core.T03_selector/finite/choice/certified/certificate_selector
- Dependencies (design, not established imports): T01
- Constructive profile: Finite decidable; general pointwise choice explicitly local
- Lemma/proof strategy: Common-good intersection and per-cell selector; certificate soundness relative to contract
- Semantic acceptance / difficulty: Nonempty realized cells; no extraction from Prop; exact uniform policy and completeness distinction
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-T04
- Source: FOUNDATIONS §§3–4
- Candidate formal interface: Core.T04_mono/new; Hypergraph.T04_hypergraph/no_singletons
- Dependencies (design, not established imports): T03
- Constructive profile: Finite decidable; hereditary inclusion constructive
- Lemma/proof strategy: Robust set inclusion; minimization of incompatible subsets by finite deletion
- Semantic acceptance / difficulty: New action iff excluded witness in larger cell; exact hypergraph criterion, singleton obstruction
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-T05
- Source: FOUNDATIONS §3 T05
- Candidate formal interface: Core.T05
- Dependencies (design, not established imports): T03
- Constructive profile: Constructive
- Lemma/proof strategy: Induction over certified steps; transitivity, invariant preservation
- Semantic acceptance / difficulty: Same fixed evaluation order and contract throughout; no metric rewriting
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-T06
- Source: FOUNDATIONS §3 T06
- Candidate formal interface: Core.T06
- Dependencies (design, not established imports): T01
- Constructive profile: Constructive relational
- Lemma/proof strategy: Equality of joint images ↔ all future-query images; SURKV.Futures.family_joint_queries
- Semantic acceptance / difficulty: Both directions; arbitrary finite family, not only one query
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-T07
- Source: FOUNDATIONS §3 T07
- Candidate formal interface: Core.T07
- Dependencies (design, not established imports): T01,T03
- Constructive profile: Constructive with explicit lift/transport
- Lemma/proof strategy: Exact represented good predicate, observation and reachable-cell correspondence
- Semantic acceptance / difficulty: Forward and reverse guarantee where source/target coverage holds; do not infer completeness from one-way abstraction
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-T08
- Source: FOUNDATIONS §3 T08
- Candidate formal interface: Core.T08_semantic/not_effective/search
- Dependencies (design, not established imports): T03
- Constructive profile: Classical semantic characteristic; machine nondecidability reused; effective search needs enumerable decidable certificates
- Lemma/proof strategy: SURKVII.Jump.jump_strict_independent; Machine.haltset_not_decidable; explicit computable encoding
- Semantic acceptance / difficulty: Existence ≠ computable selector; fair search only under actual effectiveness hypotheses
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-T09
- Source: FOUNDATIONS §3 T09
- Candidate formal interface: Core.T09/strength
- Dependencies (design, not established imports): T03,T08
- Constructive profile: Local stream_LPO exactly
- Lemma/proof strategy: SURKVII.C02.c02_original_iff_lpo; stable yes, locally certified no
- Semantic acceptance / difficulty: No global LPO; pointwise stabilization not finite stopping
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-T10
- Source: FOUNDATIONS §3 T10
- Candidate formal interface: Core.T10_nodup/bound/wf
- Dependencies (design, not established imports): T05
- Constructive profile: Constructive for explicit finite rank/well-founded relation
- Lemma/proof strategy: NoDup quality sequence; finite cardinal bound; accessibility induction
- Semantic acceptance / difficulty: Distinguish bounded increasing real/rational sequence from well-founded order
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-T11
- Source: FOUNDATIONS §3 T11
- Candidate formal interface: EarlyModels.T11_separations (= C04_fixed ∧ C05_fixed, PD-FINAL A-T11); ModelBridges.T11 is a legacy arithmetic fragment; Models.C04/C05 legacy
- Dependencies (design, not established imports): T01,T04
- Constructive profile: Constructive countermodels
- Lemma/proof strategy: Independent functional, epistemic and structural criteria
- Semantic acceptance / difficulty: Dedicated general comparison signatures still needed; concrete examples cannot prove implication not stated
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-T12
- Source: FOUNDATIONS §§3,6
- Candidate formal interface: Core.T12_sound/complete_finite
- Dependencies (design, not established imports): T03,T05
- Constructive profile: Finite decisions and finite selector; general existence proof conditional on choice
- Lemma/proof strategy: Induction on horizon, successor information exact, no dead branches
- Semantic acceptance / difficulty: k=0 base, all realized outcomes; history policy vs memoryless abstraction; empty action alphabet edge case
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-T13
- Source: FOUNDATIONS §4
- Candidate formal interface: Hypergraph.T13_partition/cover/old
- Dependencies (design, not established imports): T03,T04
- Constructive profile: Finite decidable
- Lemma/proof strategy: Proper coloring ↔ each cell admits common action ↔ cover by action domains; old-cell maximum
- Semantic acceptance / difficulty: Exact minimum number of new symbols, not sum over old cells
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-T14
- Source: FOUNDATIONS §4
- Candidate formal interface: Hypergraph.T14_test_cover/private/arity/strength/sharp/countable_failure/compact/realize/realize_edges
- Dependencies (design, not established imports): T04,T13
- Constructive profile: Finite decidable; compact witness local classical/topological premises
- Lemma/proof strategy: Minimal bad edge private witnesses and distinct profiles; transversal cover; arbitrary finite antichain; finite intersection property
- Semantic acceptance / difficulty: Every bound and sharpness; no selector from compactness alone; finite decision for tests
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-T15
- Source: FOUNDATIONS §5
- Candidate formal interface: Choice.T15_D/F/C/S/chain/compact/countable/finite_image
- Dependencies (design, not established imports): T03,T09
- Constructive profile: Finite/counted explicit coding; local DecProp/CountChoice as required by source
- Lemma/proof strategy: Reuse SURKVII.Semantics, Language, Levels, Streams; robust action sets, cylinder/closed covers, stable tables
- Semantic acceptance / difficulty: Four exact iff and chain; compact F=C, countable S=D, finite all; strict examples and no effective conclusion
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-T16
- Source: FOUNDATIONS §5
- Candidate formal interface: Choice.T16_always/indicators/countable_S
- Dependencies (design, not established imports): T15
- Constructive profile: Explicit uniform approximants; finite/locally finite selection
- Lemma/proof strategy: Constant safe action, indicator selectors, least index; countable approximation scheduling
- Semantic acceptance / difficulty: Sufficient indicator condition not necessary; distinguish effective enumeration, semantic existence and stabilization
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-T17
- Source: FOUNDATIONS §6
- Candidate formal interface: Games.T17_decreasing/stabilizes/stable_at_bound/depth/no_infinite
- Dependencies (design, not established imports): T12
- Constructive profile: Finite decidable
- Lemma/proof strategy: Descending R_k, fixed-point cardinal bound, depth and worst continuation
- Semantic acceptance / difficulty: Every reached safe prefix has successor; infinite strict progress excluded only under rank conditions
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-T18
- Source: FOUNDATIONS §6
- Candidate formal interface: Games.T18_inner_fixed/outer_fixed/T18/bounded
- Dependencies (design, not established imports): T17
- Constructive profile: Finite decidable
- Lemma/proof strategy: Nested least/greatest fixed points and rank strategy; adversarial complement
- Semantic acceptance / difficulty: Büchi progress, not mere safety or arbitrary infinite strict quality; bounds and progress event
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-T19
- Source: FOUNDATIONS §6
- Candidate formal interface: Games.T19_down
- Dependencies (design, not established imports): T04,T12
- Constructive profile: Constructive under stated downward assumptions
- Lemma/proof strategy: Induction under subset and exact observation restriction
- Semantic acceptance / difficulty: No hidden pointwise assumption for collective H; failure model C11
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-T20
- Source: FOUNDATIONS §7
- Candidate formal interface: Dual.T20_pull_injective/descent/all_descend/dual_iso/extensions
- Dependencies (design, not established imports): T01
- Constructive profile: Finite-dimensional algebra; explicit local EM or basis witnesses
- Lemma/proof strategy: Linear pairing, annihilators, extension on image; SURKVI.Dimension/Restriction weight class bridge
- Semantic acceptance / difficulty: All equivalences including restricted subspace, nondegenerate pairing and naturality; graph/weight bridge OPEN
- PD-FINAL threaded signatures (E-B2; Dual.v.in, machine types in evidence/ci/<sha>/signatures.tsv.gz): Section {K} {X Y:Space K} (P:subspace X) (Q:subspace Y) (g:Hom X Y), no Section hypotheses. `T20_pull_injective (Pc:closed X P): LocalEM -> finite_dim Y -> (pull_inj <-> onto_cycles)`; `T20_descent f (Pc): LocalEM -> finite_dim Y -> linear_on P f -> (descends f <-> forall x, P x -> app g x = v0 Y -> f x = f0 K)`; `T20_all_descend (Pc): LocalEM -> finite_dim X -> finite_dim Y -> ((forall f, linear_on P f -> descends f) <-> inject_on g P)`; `T20_dual_iso (Pc): LocalEM -> finite_dim X -> finite_dim Y -> ((pull_inj /\ forall f, linear_on P f -> descends f) <-> (onto_cycles /\ inject_on g P))`; `T20_extensions` premise-free. The earlier `maps`/`Qc` Section hypotheses were dropped as unnecessary (a separating functional against R = all Y is globally linear). LocalEM is a theorem premise, not an axiom.
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-T21
- Source: FOUNDATIONS §7
- Candidate formal interface: Games.T21_horizon; ExactDynamics transfer bridge
- Dependencies (design, not established imports): T12,T17,T18,T20
- Constructive profile: Constructive given exact transition correspondence
- Lemma/proof strategy: Induction on horizon, fixed-point conjugacy for Büchi
- Semantic acceptance / difficulty: Action bijection/translation and all outcomes; exact belief quotient; both horizon and infinite progress
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-T22
- Source: FOUNDATIONS §8
- Candidate formal interface: Strategic.T22_count/T22
- Dependencies (design, not established imports): T04,T12,T13,T14,T19
- Constructive profile: Finite decidable
- Lemma/proof strategy: Enumerate finite policy trees, local contracts; area family; hypergraph
- Semantic acceptance / difficulty: No vacuous win at dead prefix; bound by strategies and maximal areas; collective exception
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-T23
- Source: FOUNDATIONS §8
- Candidate formal interface: Repair.T23_exact/recurrence
- Dependencies (design, not established imports): T22
- Constructive profile: Finite exact queries, positive cost, ordered cost algebra
- Lemma/proof strategy: Induction by shrinking cell; redundant constant test deletion
- Semantic acceptance / difficulty: Static only; all outcomes; optimality and attainment; adaptive vs fixed cost separate
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-T24
- Source: FOUNDATIONS §9
- Candidate formal interface: Choice.T24/D_kernel/finite
- Dependencies (design, not established imports): T15,T16
- Constructive profile: Local semantic decisions for coding
- Lemma/proof strategy: Universal finite-action selection equivalence via indicators and unique binary good act
- Semantic acceptance / difficulty: For restricted P require membership of tested indicators; distinguish expressive inclusion and effective realizability
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-T25
- Source: FOUNDATIONS §9
- Candidate formal interface: Choice.T25_closed/no_D_gain
- Dependencies (design, not established imports): T01,T24
- Constructive profile: Constructive deterministic transcript
- Lemma/proof strategy: Kernel invariant under closed deterministic processing
- Semantic acceptance / difficulty: All accessible initial profile retained, no external info; D not F/C/S unless separate proof
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-T26
- Source: FOUNDATIONS §9
- Candidate formal interface: Layers.T26_trans/bound
- Dependencies (design, not established imports): T05,T24
- Constructive profile: Finite benchmark; explicit decisions
- Lemma/proof strategy: Strict inclusion transitivity, finite 4|P| rank, count cells for finite Ω
- Semantic acceptance / difficulty: Common fixed Ω and benchmark; independent certificate, no existence of physical mechanism assumed
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-T27
- Source: FOUNDATIONS §9
- Candidate formal interface: ModelBridges.T27; Models.C16
- Dependencies (design, not established imports): T01,T20,T26
- Constructive profile: Constructive finite models
- Lemma/proof strategy: Independent triple flags and exact structural relation / epistemic property
- Semantic acceptance / difficulty: All eight combinations, not merely pairwise independence; C17 nontrivial combined model
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-T28
- Source: REFLEXIVE_TRANSITION §2
- Candidate formal interface: Choice.T28_F_translate/F_atoms/order/strict/C
- Dependencies (design, not established imports): T15,T24
- Constructive profile: Uniform finite formulas; local DecProp/CountChoice where needed
- Lemma/proof strategy: Substitute each old atom, continuity and stable approximations
- Semantic acceptance / difficulty: Complete profile order reduced to F; local C analog; restricted P countermodel; no effective translator without witness
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-T29
- Source: REFLEXIVE_TRANSITION §3
- Candidate formal interface: Choice.T29_local/compact
- Dependencies (design, not established imports): T25,T28
- Constructive profile: Constructive finite run per input; compactness semantic
- Lemma/proof strategy: Finite terminating trace ⇒ finite prefix neighborhood; compact uniform bound
- Semantic acceptance / difficulty: New atoms C; preserve C/S/D, F only compact; noncompact first-one example; operational assumptions
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-T30
- Source: REFLEXIVE_TRANSITION §4
- Candidate formal interface: Synthesis.T30/mono/strict_one/compile_correct
- Dependencies (design, not established imports): T24,T25
- Constructive profile: Finite F2 decidable
- Lemma/proof strategy: All-zero path, annihilator separation, finite XOR sums, actual circuit semantics
- Semantic acceptance / difficulty: P_b for arbitrary Boolean functions monotone; linear criterion exact; new nonzero parity strict at b=1; full D unchanged
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-T31
- Source: REFLEXIVE_TRANSITION §5
- Candidate formal interface: Synthesis.T31_stage/budget_nat/ablation
- Dependencies (design, not established imports): T30
- Constructive profile: Finite constructivity; general ordered additive price
- Lemma/proof strategy: Binary realized-leaf count; adversary successive independent targets; explicit basis reads + synthesis
- Semantic acceptance / difficulty: Exact general-price k(na+c), capacity, nonempty M, restricted alphabet injectivity, affine dimension, amortization; nat only currently
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-T32
- Source: LSM-N01 T32
- Candidate formal interface: GraphFactors.T32; GraphRank; ExactDynamics; ChainFactor
- Dependencies (design, not established imports): T20,T21
- Constructive profile: Finite graph decisions; arbitrary field local logic
- Lemma/proof strategy: Local stability along pair-generated quotient; incidence rank; β'-β=|X|-r_L
- Semantic acceptance / difficulty: Actual graph quotient with retained edge IDs; all semantics/invariants iff auxiliary forest under stipulated local conditions
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-T33
- Source: LSM-N01 T33
- Candidate formal interface: GraphRank.T33_exchange/maximal/greatest/greedy
- Dependencies (design, not established imports): T32
- Constructive profile: Finite decidable; ordered weights
- Lemma/proof strategy: Graphic matroid exchange, extend forests, sorted greedy
- Semantic acceptance / difficulty: Greatest iff nonloops forest; prefix realization, distinct-weight uniqueness, nonpositive weight profile; nat draft only
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-T34
- Source: LSM-N04 T34
- Candidate formal interface: Games.T34_fixed/rank/T34
- Dependencies (design, not established imports): T12,T17,T18
- Constructive profile: Finite resource game decidable
- Lemma/proof strategy: Least attractor, rank induction, adversarial complement; resource monotonicity if lift
- Semantic acceptance / difficulty: Exact public/hidden state, joint constraints, all outcomes; minimal resource, ∞ and stop semantics
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-T35
- Source: LSM-N01 T35
- Candidate formal interface: GraphFactors.T35/prefix/maximal/greatest/perspective/independent; GraphRank; ChainFactor; ExactDynamics
- Dependencies (design, not established imports): T32,T33
- Constructive profile: Finite graph and arbitrary field
- Lemma/proof strategy: Overlapping pairs, incidence projection B_L=P B_H; r_H-r_L defect; forest generator
- Semantic acceptance / difficulty: Exact quotient iff ranks equal, maximal/greatest quotient, hereditary zero defect; exchange only independent generators
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-T36
- Source: REFLEXIVE_TRANSITION T36
- Candidate formal interface: Synthesis.T36_necessary/rank_lower/extension; LinearAccess specialization
- Dependencies (design, not established imports): T30,T31
- Constructive profile: Finite affine F2, public uniform scheduler
- Lemma/proof strategy: Replay same transcript, annihilator, basis extension, tagged circuits
- Semantic acceptance / difficulty: All-prefix equality by one policy; mandatory signature path for minimax; full erasure vs transcript-only; public arbitrary L_i scheduler OPEN
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-T37
- Source: REFLEXIVE_TRANSITION §7 T37
- Candidate formal interface: LinearAccess.T37_*; cumulative_scheduler/tight_scheduler/two_scheduler; posterior_exact/affine; factor_code_exact; F2.two_stage_*
- Dependencies (design, not established imports): T01,T03,T30,T36
- Constructive profile: Finite F2; explicit grammar, costs, public states, certificate relation
- Lemma/proof strategy: Affine posterior, row-span criteria; causal policy; prefix rank; two-stage projection/intersection; quotient dual
- Semantic acceptance / difficulty: All branch quantifiers, realized path only; no future oracle; exact two-stage lower/attainment; factor operational only under access/price conditions; CE-A/B/C
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-T38
- Source: LSM-N01 T38
- Candidate formal interface: ChainFactor.T38_*; GraphChainBridge.T38_joint_exact/joint_finite; graph_boundary_square; EdgePackets; ExactDynamics.T38_*
- Dependencies (design, not established imports): T20,T21,T32,T33,T35
- Constructive profile: Exact sequence relational arbitrary dimension; finite-dimensional arithmetic + local basis logic
- PD-FINAL-R1: `EdgePackets.T38_packet_exists_necessary` (aligned) : (∃S allowed ∧ exact) → C(available)=B, premise-free. `T38_packet_exists` (aligned) (lem : ∀P, P∨¬P) : ⇔. The unconditional ⇐ implies zero-decidability of every Field, which is not derivable (PD_FINAL_R1_RESPONSE §2). `T38_packet_basis` is unchanged; its constructive status is O-R1-PB. All T38 ChainFactor statements were re-derived by hand in R1.
- Lemma/proof strategy: A=ker E, B=im d∩ker V, C=dA; lift graph; kernel/cokernel; labeled relation conjugacy; basis greedy
- Semantic acceptance / difficulty: Finite dim only; actual vertex/edge chain bridge, both defects, dynamics+certs, packet selection, composition, atomic contract, CE-D
- PD-FINAL threaded signatures (E-B2; ChainFactor.v.in Section Square, variables d d' E Vmap only): `T38_iso_iff (Eonto:onto E) (commute:forall x, app d' (app E x) = app Vmap (app d x)) : cycle_iso <-> eqsub lost (only0 X1) /\ eqsub B C`; `T38_defects (Eonto) (commute) a b c dm dp beta beta' : finite_dim X0..Y1 -> has_dim X1 A a -> has_dim X0 B b -> has_dim X0 C c -> has_dim X1 lost dm -> quot_dim Y1 Z' old_image dp -> has_dim X1 Z beta -> has_dim Y1 Z' beta' -> dm=a-c /\ dp=b-c /\ beta'+dm=beta+dp /\ (cycle_iso <-> dm=0 /\ dp=0)`; `C_in_B`, `cycles_map`, `lift_in_B`, `lift_surj` take only commute; `lift_total` takes Eonto + commute; `loss_kernel`, `lift_unique_mod`, `lift_linear_*`, `exact_middle`, `T38_cokernel_graph` are premise-free (Hom linearity). Vonto removed. Eonto and commute are each necessary for T38_iso_iff and T38_defects (two countermodels, PD_FINAL_CONTRACTS §1.3g). Composition: `T38_comp_kernel/coker/iso` (Section Composition, g1 g2); C31 instance `C31Graph.C31_T38_composition_instance`.
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-T39
- Source: LSM-N04 T39
- Candidate formal interface: CostGame.T39_* (history_optimum/all_prefix_budget/initial_threshold/observed_residual included); explicit CompressionOK
- Dependencies (design, not established imports): T23,T34
- Constructive profile: Finite exact sets/decisions; ordered additive costs; local finite branching for unbounded horizon
- Lemma/proof strategy: Trajectory state (w,d), Bellman with nonempty outcomes, optimal finite policy; per-world max projection
- Semantic acceptance / difficulty: Goal + all collective/admissibility ell-invariant; no branch filtering; exact public-state updates, reserve, unbounded caveats and CE-E
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-C01
- Source: COUNTERMODELS C01
- Candidate formal interface: Models.C01
- Dependencies (design, not established imports): T03
- Constructive profile: Constructive finite unless stream/explicit local LPO or countable supply
- Lemma/proof strategy: Instantiate actual source model; prove Two worlds incompatible actions, distinct observation repairs; bridge realized cell
- Semantic acceptance / difficulty: Two worlds incompatible actions, distinct observation repairs; bridge realized cell
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-C02
- Source: COUNTERMODELS C02
- Candidate formal interface: Models.C02
- Dependencies (design, not established imports): T04,T13
- Constructive profile: Constructive finite unless stream/explicit local LPO or countable supply
- Lemma/proof strategy: Instantiate actual source model; prove Three pairwise compatible domains but triple conflict; minimum two colors, no singleton/pair edge
- Semantic acceptance / difficulty: Three pairwise compatible domains but triple conflict; minimum two colors, no singleton/pair edge
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-C03
- Source: COUNTERMODELS C03
- Candidate formal interface: Models.C03 (fragment)
- Dependencies (design, not established imports): T02
- Constructive profile: Constructive finite unless stream/explicit local LPO or countable supply
- Lemma/proof strategy: Instantiate actual source model; prove Constant observation and arbitrary postprocessing cannot split two worlds; replace trivial equality with full kernel statement
- Semantic acceptance / difficulty: Constant observation and arbitrary postprocessing cannot split two worlds; replace trivial equality with full kernel statement
- State: FRAGMENT. All unfinished proof and bridge obligations remain OPEN.

### VIII-C04
- Source: COUNTERMODELS C04
- Candidate formal interface: Models.C04
- Dependencies (design, not established imports): T11,T01
- Constructive profile: Constructive finite unless stream/explicit local LPO or countable supply
- Lemma/proof strategy: Instantiate actual source model; prove Functional rank grows, loss of determined t; exact source/target models
- Semantic acceptance / difficulty: Functional rank grows, loss of determined t; exact source/target models
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-C05
- Source: COUNTERMODELS C05
- Candidate formal interface: Models.C05
- Dependencies (design, not established imports): T11,T01
- Constructive profile: Constructive finite unless stream/explicit local LPO or countable supply
- Lemma/proof strategy: Instantiate actual source model; prove Epistemic access grows at fixed functionality; use same benchmark
- Semantic acceptance / difficulty: Epistemic access grows at fixed functionality; use same benchmark
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-C06
- Source: COUNTERMODELS C06
- Candidate formal interface: Core.T08_semantic/not_effective
- Dependencies (design, not established imports): T08
- Constructive profile: Constructive finite unless stream/explicit local LPO or countable supply
- Lemma/proof strategy: Instantiate actual source model; prove Direct instantiate halting selector with finite action encoding; no new undecidability premise
- Semantic acceptance / difficulty: Direct instantiate halting selector with finite action encoding; no new undecidability premise
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-C07
- Source: COUNTERMODELS C07
- Candidate formal interface: Core.T09/strength
- Dependencies (design, not established imports): T09
- Constructive profile: Constructive finite unless stream/explicit local LPO or countable supply
- Lemma/proof strategy: Instantiate actual source model; prove Reuse exact VII-C02 stable-but-not-local with local stream_LPO
- Semantic acceptance / difficulty: Reuse exact VII-C02 stable-but-not-local with local stream_LPO
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-C08
- Source: COUNTERMODELS C08
- Candidate formal interface: Models.C08
- Dependencies (design, not established imports): T10
- Constructive profile: Constructive finite unless stream/explicit local LPO or countable supply
- Lemma/proof strategy: Instantiate actual source model; prove Strict rational q_n=1−2^-n bounded; no finite termination follows
- Semantic acceptance / difficulty: Strict rational q_n=1−2^-n bounded; no finite termination follows
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-C09
- Source: COUNTERMODELS C09
- Candidate formal interface: Models.C09 (fragment)
- Dependencies (design, not established imports): T12,T17
- Constructive profile: Constructive finite unless stream/explicit local LPO or countable supply
- Lemma/proof strategy: Instantiate actual source model; prove Keep/forget identical initial improvement; exact R1,R2,R3 and winning horizon distinction
- Semantic acceptance / difficulty: Keep/forget identical initial improvement; exact R1,R2,R3 and winning horizon distinction
- State: FRAGMENT. All unfinished proof and bridge obligations remain OPEN.

### VIII-C10
- Source: COUNTERMODELS C10
- Candidate formal interface: Models.C10 (fragment)
- Dependencies (design, not established imports): T03,T05
- Constructive profile: Constructive finite unless stream/explicit local LPO or countable supply
- Lemma/proof strategy: Instantiate actual source model; prove Unsound certificate acceptance and metric rewrite not true improvement; encode actual cert/predicate
- Semantic acceptance / difficulty: Unsound certificate acceptance and metric rewrite not true improvement; encode actual cert/predicate
- State: FRAGMENT. All unfinished proof and bridge obligations remain OPEN.

### VIII-C11
- Source: COUNTERMODELS C11
- Candidate formal interface: Models.C11 (fragment)
- Dependencies (design, not established imports): T19,T22
- Constructive profile: Constructive finite unless stream/explicit local LPO or countable supply
- Lemma/proof strategy: Instantiate actual source model; prove One action, collective cap; hereditary, minimal bad size r+1; show transition and local Good
- Semantic acceptance / difficulty: One action, collective cap; hereditary, minimal bad size r+1; show transition and local Good
- State: FRAGMENT. All unfinished proof and bridge obligations remain OPEN.

### VIII-C12
- Source: COUNTERMODELS C12
- Candidate formal interface: Models.C12
- Dependencies (design, not established imports): T22
- Constructive profile: Constructive finite unless stream/explicit local LPO or countable supply
- Lemma/proof strategy: Instantiate actual source model; prove Three worlds, two-step policy codes; pairs compatible, all incompatible; explicit policy area
- Semantic acceptance / difficulty: Three worlds, two-step policy codes; pairs compatible, all incompatible; explicit policy area
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-C13
- Source: COUNTERMODELS C13
- Candidate formal interface: Models.C13
- Dependencies (design, not established imports): T23
- Constructive profile: Constructive finite unless stream/explicit local LPO or countable supply
- Lemma/proof strategy: Instantiate actual source model; prove Four worlds, 3 fixed tests necessary, 2 adaptive suffice; unit-cost value
- Semantic acceptance / difficulty: Four worlds, 3 fixed tests necessary, 2 adaptive suffice; unit-cost value
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-C14
- Source: COUNTERMODELS C14
- Candidate formal interface: Models.C14_profiles (fragment)
- Dependencies (design, not established imports): T26
- Constructive profile: Constructive finite unless stream/explicit local LPO or countable supply
- Lemma/proof strategy: Instantiate actual source model; prove Prefix activation, 2^j profiles, memory of prior bit, exact n-j horizon; not synthesis
- Semantic acceptance / difficulty: Prefix activation, 2^j profiles, memory of prior bit, exact n-j horizon; not synthesis
- State: FRAGMENT. All unfinished proof and bridge obligations remain OPEN.

### VIII-C15
- Source: COUNTERMODELS C15
- Candidate formal interface: Models.C15 (fragment)
- Dependencies (design, not established imports): T26
- Constructive profile: Constructive finite unless stream/explicit local LPO or countable supply
- Lemma/proof strategy: Instantiate actual source model; prove Expressive target exists but no legal transition; replace trivial proposition with actual mechanism/profile
- Semantic acceptance / difficulty: Expressive target exists but no legal transition; replace trivial proposition with actual mechanism/profile
- State: FRAGMENT. All unfinished proof and bridge obligations remain OPEN.

### VIII-C16
- Source: COUNTERMODELS C16
- Candidate formal interface: Models.C16
- Dependencies (design, not established imports): T27
- Constructive profile: Constructive finite unless stream/explicit local LPO or countable supply
- Lemma/proof strategy: Instantiate actual source model; prove Eight independent combinations, explicit functional/structural/epistemic flags
- Semantic acceptance / difficulty: Eight independent combinations, explicit functional/structural/epistemic flags
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-C17
- Source: COUNTERMODELS C17
- Candidate formal interface: ModelBridges.C17/labels
- Dependencies (design, not established imports): T20,T21,T27,T38
- Constructive profile: Constructive finite unless stream/explicit local LPO or countable supply
- Lemma/proof strategy: Instantiate actual source model; prove Square plus two leaves; merge leaves and edges, H1 iso; right relation/readout and nonzero class preserve
- Semantic acceptance / difficulty: Square plus two leaves; merge leaves and edges, H1 iso; right relation/readout and nonzero class preserve
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-C18
- Source: COUNTERMODELS C18
- Candidate formal interface: ModelBridges.C18
- Dependencies (design, not established imports): T28,T29
- Constructive profile: Constructive finite unless stream/explicit local LPO or countable supply
- Lemma/proof strategy: Instantiate actual source model; prove Full coordinate stream, add has_one; D equal, F/C grow, S via local LPO
- Semantic acceptance / difficulty: Full coordinate stream, add has_one; D equal, F/C grow, S via local LPO
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-C19
- Source: COUNTERMODELS C19
- Candidate formal interface: ModelBridges.C19
- Dependencies (design, not established imports): T24,T28
- Constructive profile: Constructive finite unless stream/explicit local LPO or countable supply
- Lemma/proof strategy: Instantiate actual source model; prove P={has_one}, constant vs coordinates: F both empty, S/D differ; restricted benchmark exception
- Semantic acceptance / difficulty: P={has_one}, constant vs coordinates: F both empty, S/D differ; restricted benchmark exception
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-C20
- Source: COUNTERMODELS C20
- Candidate formal interface: Models.C20
- Dependencies (design, not established imports): T30
- Constructive profile: Constructive finite unless stream/explicit local LPO or countable supply
- Lemma/proof strategy: Instantiate actual source model; prove 4-dim parity e1+e2 old 2, new 1; no semantic D gain
- Semantic acceptance / difficulty: 4-dim parity e1+e2 old 2, new 1; no semantic D gain
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-C21
- Source: COUNTERMODELS C21
- Candidate formal interface: Models.C21
- Dependencies (design, not established imports): T31
- Constructive profile: Constructive finite unless stream/explicit local LPO or countable supply
- Lemma/proof strategy: Instantiate actual source model; prove 11 candidates initially, 10 next; prices 5/10 at unit costs; actual schedule bridge
- Semantic acceptance / difficulty: 11 candidates initially, 10 next; prices 5/10 at unit costs; actual schedule bridge
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-C22
- Source: COUNTERMODELS C22
- Candidate formal interface: Models.C22
- Dependencies (design, not established imports): T31,T34
- Constructive profile: Constructive finite unless stream/explicit local LPO or countable supply
- Lemma/proof strategy: Instantiate actual source model; prove B4 impossible, B5 first yes second no, insufficient slots separately
- Semantic acceptance / difficulty: B4 impossible, B5 first yes second no, insufficient slots separately
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-C23
- Source: COUNTERMODELS C23
- Candidate formal interface: ModelBridges.C23
- Dependencies (design, not established imports): T32,T33
- Constructive profile: Constructive finite unless stream/explicit local LPO or countable supply
- Lemma/proof strategy: Instantiate actual source model; prove Four maximal forests, no greatest; deleting one edge gives unique greatest
- Semantic acceptance / difficulty: Four maximal forests, no greatest; deleting one edge gives unique greatest
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-C24
- Source: COUNTERMODELS C24
- Candidate formal interface: Models.C24 (fragment)
- Dependencies (design, not established imports): T19,T34
- Constructive profile: Constructive finite unless stream/explicit local LPO or countable supply
- Lemma/proof strategy: Instantiate actual source model; prove Collective H requiring ≥2 worlds; exact measurement creates singleton and violates H
- Semantic acceptance / difficulty: Collective H requiring ≥2 worlds; exact measurement creates singleton and violates H
- State: FRAGMENT. All unfinished proof and bridge obligations remain OPEN.

### VIII-C25
- Source: COUNTERMODELS C25
- Candidate formal interface: Models.C25
- Dependencies (design, not established imports): T23,T34
- Constructive profile: Constructive finite unless stream/explicit local LPO or countable supply
- Lemma/proof strategy: Instantiate actual source model; prove Constant observation charges executor, enables progress; exact game vs static redundancy
- Semantic acceptance / difficulty: Constant observation charges executor, enables progress; exact game vs static redundancy
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-C26
- Source: COUNTERMODELS C26
- Candidate formal interface: ModelBridges.C26
- Dependencies (design, not established imports): T35
- Constructive profile: Constructive finite unless stream/explicit local LPO or countable supply
- Lemma/proof strategy: Instantiate actual source model; prove Overlapping triangle r_H=r_L=2, redundant generator; exact quotient not matroid on arbitrary lists
- Semantic acceptance / difficulty: Overlapping triangle r_H=r_L=2, redundant generator; exact quotient not matroid on arbitrary lists
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-C27
- Source: COUNTERMODELS C27
- Candidate formal interface: Models.C27
- Dependencies (design, not established imports): T36
- Constructive profile: Constructive finite unless stream/explicit local LPO or countable supply
- Lemma/proof strategy: Instantiate actual source model; prove Ranks 2,3,3, bits 2,1,0, cost 6; all-traces erasure cost 5 measurements, journal-only insufficient
- Semantic acceptance / difficulty: Ranks 2,3,3, bits 2,1,0, cost 6; all-traces erasure cost 5 measurements, journal-only insufficient
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-C28
- Source: COUNTERMODELS C28 + REFLEXIVE_TRANSITION §7
- Candidate formal interface: C28Operational.C28_*; C28Semantic.C28_*; VIII_C28Graph.C28_H1 (FiniteSupport); PriorityModels semantic projection
- Dependencies (design, not established imports): T26,T30,T37
- Constructive profile: Constructive finite unless stream/explicit local LPO or countable supply
- Lemma/proof strategy: Instantiate actual source model; prove Explicit binary head, independent θ and x, 2^k profiles, old square + leaf, correct calibration ablation, same policy countably with replenishment; catalog 2^k only fixed full packages
- Semantic acceptance / difficulty: Explicit binary head, independent θ and x, 2^k profiles, old square + leaf, correct calibration ablation, same policy countably with replenishment; catalog 2^k only fixed full packages
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-C29
- Source: COUNTERMODELS C29
- Candidate formal interface: AccessRegression.Finite.C29_*; PriorityModels.C29
- Dependencies (design, not established imports): T37
- Constructive profile: Constructive finite unless stream/explicit local LPO or countable supply
- Lemma/proof strategy: Instantiate actual source model; prove A1=e1,A2=e2,W1=0,W2=e1+e2: 2 reads rank1; variant e1: early mandatory one read despite prefix rank0
- Semantic acceptance / difficulty: A1=e1,A2=e2,W1=0,W2=e1+e2: 2 reads rank1; variant e1: early mandatory one read despite prefix rank0
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-C30
- Source: COUNTERMODELS C30
- Candidate formal interface: AccessRegression.Finite.C30_*; PriorityModels.C30
- Dependencies (design, not established imports): T03,T37
- Constructive profile: Constructive finite unless stream/explicit local LPO or countable supply
- Lemma/proof strategy: Instantiate actual source model; prove Only u of (u,v) needed, unique p=u; no u impossible; both codes good permits zero reads; x independent
- Semantic acceptance / difficulty: Only u of (u,v) needed, unique p=u; no u impossible; both codes good permits zero reads; x independent
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-C31
- Source: COUNTERMODELS C31
- Candidate formal interface: C31Graph.C31_*; PriorityModels.C31
- Dependencies (design, not established imports): T38
- Constructive profile: Constructive finite unless stream/explicit local LPO or countable supply
- Lemma/proof strategy: Instantiate actual source model; prove Disjoint edges + square → parallel edges + square → single edge + square; defects +1/−1, composite exact, intermediate not; same H1 but dynamics ablation separately
- Semantic acceptance / difficulty: Disjoint edges + square → parallel edges + square → single edge + square; defects +1/−1, composite exact, intermediate not; same H1 but dynamics ablation separately
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-C32
- Source: COUNTERMODELS C32
- Candidate formal interface: CostModels.C32_*; PriorityModels.C32/cheap_dead
- Dependencies (design, not established imports): T39
- Constructive profile: Constructive finite unless stream/explicit local LPO or countable supply
- Lemma/proof strategy: Instantiate actual source model; prove Cheap x1 no future info, expensive x1 plus θ read; goal one growth min1, two min4; exact Bellman bridge
- Semantic acceptance / difficulty: Cheap x1 no future info, expensive x1 plus θ read; goal one growth min1, two min4; exact Bellman bridge
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.

### VIII-C33
- Source: COUNTERMODELS C33
- Candidate formal interface: CostModels.C33_*; PriorityModels.C33
- Dependencies (design, not established imports): T39
- Constructive profile: Constructive finite unless stream/explicit local LPO or countable supply
- Lemma/proof strategy: Instantiate actual source model; prove Same posterior and global max2, opposite correlation; future (0,2), maxima 2 vs4; exact trajectory bridge
- Semantic acceptance / difficulty: Same posterior and global max2, opposite correlation; future (0,2), maxima 2 vs4; exact trajectory bridge
- State: DRAFT/BRIDGE-OPEN. All unfinished proof and bridge obligations remain OPEN.


## Most difficult cross-cutting proof sequences
1. F2 separation and relative basis, exact history replay, then causal scheduler. Two-stage optimization is joint lower bound/attainment, not per-path clairvoyance.
2. Generic field basis extension/duality, actual graph incidence, exact quotient dynamics, two-defect sequence, packet optimization and composition. Numeric defects only finite-dimensional.
3. Exact information-state history realization, Bellman induction with finite choice of child plans, actual terminal worst-case attainment, ell sufficiency for transitions AND Goal and all collective constraints.
4. C28–30 explicit grammar, distinct structure/evaluation variables, single countable policy with replenishment; physical realism separate. C31–33 integrate actual graph/cost models, not scalar equalities alone.

## Completion gate
All 72 rows must have source-equivalent, independently reviewed signatures, every named premise accounted for, dependency graph refined to lemma level, all CE regressions specified, no placeholders standing in for source theorem. Full proof design not yet ready for mechanization.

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

### Remaining proof-design work (not proofs)
- O-REUSE: complete actual prior-module interface inventory, compare exact source statements and minimize dependencies.
- O-ELAB/LOGIC: isolated Rocq 9.3.0 elaboration (not available in current environment); review all local conditions and exact generalized types before independent acceptance.
- T36: arbitrary publicly revealed map scheduler and general cost; T31: general scalar costs, affine/restricted query and amortization.
- T38: exact belief transfer, certificate translation, finite fixed-point/value transfer, actual edge quotient and atomic implementation boundary. T39: finite exact resource embedding, König bridge, R4 and T31/36/37 specializations.
- Remaining general clauses and fragment models must receive full source-equivalent statements. No promotion to formal/*.v before review and authorization.

## PD-20 — general sequential synthesis
See PROOF_DESIGN_CHECKPOINT_20.md and drafts/SequentialSynthesis.v.in. T31 general cost, posterior, restricted alphabet, affine calibration and amortization; T36 affine restriction, explicit causal reference policy, per-prefix cost, mandatory minimax, tagged circuit and certificate combination candidates. Actual operational/physical bridge, complete amortization, fixed closed threshold, full erasure and type checks remain open. No acceptance change.

## PD-21 — early model bridges
EarlyModels provides C01–C05/C09–C15 actual cell/Good/R, hypergraph, static Bellman and VII language candidates. C06–C08 retain existing exact-profile candidates. See PD-21 for clause-level limits and static defects in Core.T02_common, T03_selector, Choice/Games Section premises. All open.

## PD-22 — premise repair
Core symbol-extensional policies, nontrivial selector/finite-certificate criteria, optional zero-horizon policy; Choice explicit local classical/enum/totality; Games explicit finite profiles, hereditary/exact transport and optional terminal policy, T21 common-bound nested iteration; Repair/Strategic/Layers explicit coverage. See PD-22. Static only; elaboration and equivalence open.

## PD-23 delta (OPEN)
- T04/T13/T14: explicit finite profile; attained cardinal minimum, static weighted budget/optimum, compactness and realization premises. Audit precise minimal premises and typecheck all new interfaces. Hypergraph imports Cost (Cost has no draft dependencies).
- O-ELAB: declaration scan across all 32 draft modules found duplicate VIII_Games.R; hereditary recursion renamed R_belief. Static scan only, not a parser or compiler.
- O-REUSE: see REUSE_AUDIT.md for 11 protected source files, exact symbols and missing adapters. No reuse obligation closed by citation alone.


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
