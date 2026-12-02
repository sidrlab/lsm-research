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


## PD-43 — actual protected namespace and source interface survey (OPEN)

Exact protected SHA e50316ac87f0ae76c7fa4695bbc3b7faacf8e879; eight _CoqProject files read. Canonical CI archive on PD-42 gives all 801 proof / 466 definition records, closed context. Counts by namespace GSF=8, SURK=4, SURKII=5, SURKIII=5, SURKIV=6, SURKV=8, SURKVI=15, SURKVII=30 modules (81 total). Diagnostic .glob files show 16 registered dependencies in draft dep ordering, but direct non-library protected references in source syntax are only 27 distinct symbols of SURKVII (Language 14, Semantics 6, MachineModel 5, C02 1, Streams 1). They are definitions/inductive type, not imported completed proof bodies. Imports of GSF.Observation, SURKII.Interpretations, SURKV.Futures and SURKVII modules resolve; absence of VI/IV imports is a remaining design obligation, not completed reuse. With admitted bodies a dependency on a prior theorem that only appears in a future proof is not observed by Print Assumptions or rocq dep.

| Namespace / exact existing symbol | VIII target and adapter | Required profile / limit |
|---|---|---|
| GSF.Observation.T03_graph; T03_function; factor_necessary | T01/T03/T24, realized-image graph | Kernel equality of I and P; function extraction only explicit unique description (forall R, exists! z -> sig witness); distinct from choosing a common good action. |
| SURK.Reconstruction.unique_reconstruction, witnessed_reconstruction, invariant_value | T01/T02/T03 | injective observation or invariant property; witnessed_image includes Type-valued witness, not arbitrary Prop existence. invariant_value gives unique target on realized observations. |
| SURK.Behavior.stable_sound, equiv_step | T21/T32 trace special case | Moore deterministic total delta and output, relational R stable under every action. Universe polymorphic. Cannot replace nondeterministic exact labelled transitions and belief transport. |
| SURKII.Interpretations.joint_kernel, joint_universal, joint_redundant, stable_refinement, postprocess_loss | T02/T04/T25 | kernel intersection of two functions, direction of refinement explicitly preserved; restrict to realized belief and prove observation-free history separately. |
| SURKIII.Quotient.stable_exact_image, exact_requires_stable, exact_unique_on_onto | T07/T32/T38 binary structural case | fiber_stable under both argument substitutions; uniqueness requires onto, not an arbitrary map V->V. |
| SURKIV.Factor.tuple_kernel, tuple_exact_factor, tuple_factor_unique; binary_exact_factor | T07/T32/T35/T38 structural relation family | Forall2 kernel iff equal mapped lists; exact relational descent constructively via image; uniqueness requires onto; does not supply temporal/epistemic contract. |
| SURKV.Futures.family_future_equivalence, family_joint_queries | T06/T21 | universe-polymorphic dependent family r:I->(W->R i), visible predicate, matching both ways with equal target t. All stable restrictions, no assumption of finiteness in either theorem; not transition dynamics. |
| SURKVI.Abelian.abelian_exact_iff_closed; Coordinates.chart_class, chart_onto; Dimension.fundamental_chord_basis, quotient_dimension | T20/T32/T35/T38/C23/C26/C31 | additive abelian group for first result, ring_theory for chart, actual spans and NoDup E, informative vertex and edge equality for chart_onto/dimension; dimension uses endpoints_in and actual scan. See detailed bridge below. |
| SURKVII.Levels.t01_full, t01_chain, t01_stable, t02_compact, t02_countable | T15/T16/T24/T25/T28/T29/C28 | t01_full is DetQ iff invariant predicate on realized stream, no DecProp premise; t01_chain/stable/compact/countable explicitly require DecProp. Compact a whole, or enumeration of realized streams up to eqs, respectively. Preserve distinctions of semantic and effective realizations. |

Exact source locations reread: GSF Observation.v 4–55; SURK Reconstruction.v 4–50, Behavior.v 1–39; SURKII Interpretations.v 2–45; SURKIII Quotient.v 1–32; SURKIV Factor.v 72–126; SURKV Futures.v 1–63; SURKVI Abelian.v 1–17,68–85, Coordinates.v 1–14,75–84,126–139, Dimension.v 1–20,46–65; SURKVII Levels.v 151–196,274–312. These are selected interfaces, not a claim to have semantically audited all 81 source files. Previous PD-23 mappings remain candidates.

### VI bridge, exact orientation and constructive obligations

Let I=E, src/dst be actual endpoints (or composed with q), scalar carrier F K. Use z=f0, add=fadd, neg=fneg, one=f1, times=fmul, minus(a,b)=fadd a (fneg b). Derive ring_theory from Field axioms (including zero multiplication and additive cancellation); Abelian only needs zero_l/comm/assoc/inverse. Match VI exact difference orientation dst minus src and closed route signs with GraphFactors.gradient and boundary; verify the orientation on a single edge before transporting formulas.

For every VI signed closed route, build the actual finite coefficient vector by signed occurrence count embedded in K. Boundary telescopes; pairing of weight difference with that chain equals signed route sum. Then vanishing on all cycle chains implies vanishing on all VI closed routes, and Abelian.abelian_exact_iff_closed supplies a potential. Converse by finite summation by parts. This direction needs no assertion that every cycle is literally a single closed walk. For basis/dimension, reuse VI spanning forest scan/chord chart, construct each fundamental chain from chord + return route with fixed IDs, prove independent (unit chord coordinates) and spanning (subtract chord contributions; forest cycle zero by leaf elimination). Match scan roots with GF representative connected components including isolated vertices. Restriction to actual quotient representatives required in count; no accidental extra isolated original vertices counted. VI cochains modulo gradients and chains ker boundary are dual, not definitionally identical.

Constructive requirement: explicit ieq or finite indexed edge presentation is missing in general GF signature for VI coordinate adapter/Type-valued signed coefficient function. Use an equivalent indexed presentation, transport coefficients pointwise and prove membership/NoDup/endpoint equivalences, or separate local logical assumption subject to source-equivalence review. Do not introduce global choice or silently infer Type-valued index from Prop-valued coverage. Field universe in actual GF Check is monomorphic Finite.u6, VI ring parameters must be elaborated in the same pinned environment; exact wrapper signatures and actual universes not yet validated. No proof reuse obligation closed by this survey.

## PD-44 delta (OPEN)
PD-44 candidate: general actual quotient, operational and certified trace contract, finite T21/T18, partition-incidence rank obstruction, and VI signed-chain/index/weight adapter added to GraphFactors.v.in. See PD44_GENERAL_CONTRACT.md. Fresh exact diagnostics required; E1 for PD-43 only, E2/E3/O-REUSE/O-GRAPH and complete clause audit OPEN. Legacy eqE-free types and remaining full T33/T35 clauses not closed. STOP before mechanization.

## PD-45 delta (OPEN)
PD-44 canonical CI PASS, diagnostic FAIL (31/33, GraphFactors:376 binder inference; ModelBridges cascade). Candidate binder fix and explicit family/relative full-contract, T35 extension/maximal/greatest/prefix and strictly ordered additive T33 interfaces; independent partition-flow and exchange arguments, representation and weak-cost limits in [PD45_GENERAL_CONTRACT.md](PD45_GENERAL_CONTRACT.md). New diagnostic and full semantic/reuse audits remain OPEN. No registered proofs or mechanization.

## PD-46 delta (OPEN)
PD-45 actual diagnostic and canonical artifacts independently downloaded and hashed; 33/33 templates, 1735 queried constants, 660 admitted, 231 dependent-only, 844 closed-reported; 801/81/8 protected corpus PASS. Scope label stale (exact 33 source blobs match). Candidate C23/C26 generic GF instantiations, mask isomorphism and semantic bridges; empty-mask raw progress discrepancy explicitly resolved on H domain, relative certified protocol transport. See [PD46_MODEL_BRIDGES.md](PD46_MODEL_BRIDGES.md). New diagnostics and complete E2/E3/O-REUSE/O-GRAPH/clause audit OPEN; no mechanization.


## PD-47 delta (OPEN)

[PD47 semantic audit](PD47_SEMANTIC_AUDIT.md): independently checked exact PD-46 archives; 33/33 drafts, 1796 source constants, 677 self-listed admitted, 275 dependent-only, 844 closed-reported; protected 801/81/8 PASS. All 33 archived source blobs match both input refs. Candidate actual component carrier/GraphRank bridge, isolated weight sections, generic ordered C23 optimum, relative composition/public word and prefix-local certified transport. 77-ID index with targeted reviews, not a completed clause audit. E2/E3/O-REUSE/O-GRAPH remain OPEN; fresh exact diagnostics required. No mechanization.

## PD-FINAL — reuse continuity correction (Block C)

Generated from `evidence/reuse-continuity.json` (`node tools/reuse-continuity.mjs`; protected `e50316ac87f0ae76c7fa4695bbc3b7faacf8e879`, symbol sources from `evidence/reuse-protected-symbols.json` / `tools/reuse-verify.mjs`). Classes: **FORMAL** = the protected symbol is used in comment-stripped template code and is therefore type-checked against the actual protected library by the CI elaboration; **SHADOWED** = a same-named local VIII declaration or binder hides the protected symbol, so the occurrence is *not* a use; **DESIGN** = mentioned only in template comments (proof plan), no formal dependency; **DOC_ONLY** = cited in ledger documents only.

**Correction of the earlier tables (PD-23, PD-39, PD-43).** Those rows name candidate adapters, and their wording ("reuse", "adapter") must not be read as formal continuity. Of 56 cited protected symbols, 7 are FORMAL, 8 are DESIGN, 3 are SHADOWED, 38 are DOC_ONLY. Only the FORMAL rows give machine-checked continuity, and that continuity is typing of the use (the protected statement is consumed with its exact signature), not a proof of any VIII claim. DESIGN and DOC_ONLY rows are continuity *of mathematical method* only. For them the VIII declaration is stated independently, and its relation to the protected theorem is the adapter recorded in the earlier rows (an obligation, not evidence).

| protected symbol | source (e50316ac) | class | sites |
|---|---|---|---|
| `SURKVI.Coordinates.congruent` | SURK-VI-v1.0/formal/Coordinates.v:45 | FORMAL | GraphFactors:365 |
| `SURKVI.Coordinates.ring_theory` | SURK-VI-v1.0/formal/Coordinates.v:9 | FORMAL | GraphFactors:357 (Stdlib) |
| `SURKVI.Forest.scan` | SURK-VI-v1.0/formal/Forest.v:38 | FORMAL | GraphFactors:372, Core:95 (comment), Core:119 (comment), EarlyModels:208 (comment), LinearAccess:367 (comment), LinearAccess:371 (comment), SequentialSynthesis:166 (comment) |
| `SURKVI.Forest.beta` | SURK-VI-v1.0/formal/Forest.v:138 | FORMAL | GraphFactors:309, GraphFactors:374, AccessRegression:92 (binder) (shadow), ChainFactor:75 (comment) |
| `SURKVI.Forest.chords` | SURK-VI-v1.0/formal/Forest.v:26 | FORMAL | GraphFactors:431 |
| `SURKVI.Forest.trees` | SURK-VI-v1.0/formal/Forest.v:26 | FORMAL | GraphFactors:436, GraphFactors:464, Strategic:32 (shadow), Strategic:34 (shadow), Strategic:46 (shadow), Strategic:51 (shadow), Strategic:59 (shadow), Strategic:1 (comment), Strategic:65 (comment), Strategic:66 (comment) |
| `SURKVI.Walks.route` | SURK-VI-v1.0/formal/Walks.v:9 | FORMAL | GraphFactors:417, GraphFactors:435, GraphFactors:228 (comment), GraphFactors:338 (comment), GraphFactors:421 (comment), GraphFactors:457 (comment), GraphFactors:476 (comment) |
| `GSF.Observation.T03_graph` | SURK-III-v1.0/formal/rocq/Observation.v:11 | SHADOWED | Core:91 (shadow), Core:49 (comment) |
| `SURKII.Interpretations.ker` | SURK-III-v1.0/formal/surk2/Interpretations.v:2 | SHADOWED | Linear:59 (shadow), Linear:102 (shadow), Linear:131 (shadow), Linear:138 (shadow), Dual:58 (comment), EdgePackets:47 (comment) |
| `SURKVI.Dimension.quotient_dimension` | SURK-VI-v1.0/formal/Dimension.v:55 | SHADOWED | Linear:133 (shadow) |
| `SURKIV.Factor.tuple_exact_factor` | SURK-IV-v1.0/formal/Factor.v:83 | DESIGN | ExactDynamics:18 (comment), GraphFactors:292 (comment) |
| `SURKV.Futures.family_joint_queries` | SURK-V-v1.0/formal/Futures.v:43 | DESIGN | Core:170 (comment) |
| `SURKVI.Abelian.abelian_exact_iff_closed` | SURK-VI-v1.0/formal/Abelian.v:68 | DESIGN | GraphFactors:477 (comment) |
| `SURKVI.Forest.scan_spans` | SURK-VI-v1.0/formal/Forest.v:55 | DESIGN | GraphFactors:443 (comment) |
| `SURKVI.Forest.same_component` | SURK-VI-v1.0/formal/Forest.v:84 | DESIGN | GraphFactors:378 (comment) |
| `SURKVI.Forest.scan_counts` | SURK-VI-v1.0/formal/Forest.v:117 | DESIGN | GraphFactors:313 (comment), GraphFactors:378 (comment) |
| `SURKVI.Forest.cycle_dimension_count` | SURK-VI-v1.0/formal/Forest.v:140 | DESIGN | GraphFactors:313 (comment), GraphFactors:378 (comment) |
| `SURKVI.ForestWalk.spans_return_route` | SURK-VI-v1.0/formal/ForestWalk.v:39 | DESIGN | GraphFactors:443 (comment) |
| `GSF.Observation.T03_function` | SURK-III-v1.0/formal/rocq/Observation.v:42 | DOC_ONLY | — |
| `GSF.Observation.factor_necessary` | SURK-III-v1.0/formal/rocq/Observation.v:34 | DOC_ONLY | — |
| `SURKII.Interpretations.joint_kernel` | SURK-III-v1.0/formal/surk2/Interpretations.v:18 | DOC_ONLY | — |
| `SURKII.Interpretations.joint_redundant` | SURK-III-v1.0/formal/surk2/Interpretations.v:37 | DOC_ONLY | — |
| `SURKII.Interpretations.refines` | SURK-III-v1.0/formal/surk2/Interpretations.v:3 | DOC_ONLY | — |
| `SURKII.Interpretations.stable_refinement` | SURK-III-v1.0/formal/surk2/Interpretations.v:34 | DOC_ONLY | — |
| `SURKII.Interpretations.postprocess_loss` | SURK-III-v1.0/formal/surk2/Interpretations.v:16 | DOC_ONLY | — |
| `SURKII.Interpretations.joint_universal` | SURK-III-v1.0/formal/surk2/Interpretations.v:25 | DOC_ONLY | — |
| `SURKIII.Quotient.stable_exact_image` | SURK-III-v1.0/formal/surk3/Quotient.v:14 | DOC_ONLY | — |
| `SURKIII.Quotient.exact_requires_stable` | SURK-III-v1.0/formal/surk3/Quotient.v:8 | DOC_ONLY | — |
| `SURKIII.Quotient.exact_unique_on_onto` | SURK-III-v1.0/formal/surk3/Quotient.v:21 | DOC_ONLY | — |
| `SURKIV.Factor.tuple_kernel` | SURK-IV-v1.0/formal/Factor.v:74 | DOC_ONLY | — |
| `SURKIV.Factor.tuple_factor_unique` | SURK-IV-v1.0/formal/Factor.v:118 | DOC_ONLY | — |
| `SURKIV.Factor.binary_exact_factor` | SURK-IV-v1.0/formal/Factor.v:98 | DOC_ONLY | — |
| `SURKV.Futures.family_future_equivalence` | SURK-V-v1.0/formal/Futures.v:22 | DOC_ONLY | — |
| `SURKV.Certificates.minimum_cost_selection` | SURK-V-v1.0/formal/Certificates.v:131 | DOC_ONLY | — |
| `SURKV.Certificates.finite_minimal_cover` | SURK-V-v1.0/formal/Certificates.v:63 | DOC_ONLY | — |
| `SURK.Reconstruction.unique_reconstruction` | SURK-III-v1.0/formal/surk/Reconstruction.v:11 | DOC_ONLY | — |
| `SURK.Reconstruction.witnessed_reconstruction` | SURK-III-v1.0/formal/surk/Reconstruction.v:24 | DOC_ONLY | — |
| `SURK.Reconstruction.invariant_value` | SURK-III-v1.0/formal/surk/Reconstruction.v:31 | DOC_ONLY | — |
| `SURK.Behavior.stable_sound` | SURK-III-v1.0/formal/surk/Behavior.v:29 | DOC_ONLY | — |
| `SURK.Behavior.equiv_step` | SURK-III-v1.0/formal/surk/Behavior.v:27 | DOC_ONLY | — |
| `SURKVI.Dimension.fundamental_chord_basis` | SURK-VI-v1.0/formal/Dimension.v:46 | DOC_ONLY | — |
| `SURKVI.Restriction.restriction_kernel_dimension` | SURK-VI-v1.0/formal/Restriction.v:270 | DOC_ONLY | — |
| `SURKVI.Coordinates.chart_class` | SURK-VI-v1.0/formal/Coordinates.v:75 | DOC_ONLY | — |
| `SURKVI.Coordinates.chart_onto` | SURK-VI-v1.0/formal/Coordinates.v:130 | DOC_ONLY | — |
| `SURKVII.C02.c02_event_with_lpo` | SURK-VII-v1.0/formal/C02.v:38 | DOC_ONLY | — |
| `SURKVII.C02.c02_original_iff_lpo` | SURK-VII-v1.0/formal/C02.v:42 | DOC_ONLY | — |
| `SURKVII.Jump.jump_strict_independent` | SURK-VII-v1.0/formal/Jump.v:244 | DOC_ONLY | — |
| `SURKVII.Machine.haltset_not_decidable` | SURK-VII-v1.0/formal/Machine.v:80 | DOC_ONLY | — |
| `SURKVII.Resources.parity_tree_spec` | SURK-VII-v1.0/formal/Resources.v:47 | DOC_ONLY | — |
| `SURKVII.Resources.parity_lower` | SURK-VII-v1.0/formal/Resources.v:57 | DOC_ONLY | — |
| `SURKVII.Resources.c08_finite_queries` | SURK-VII-v1.0/formal/Resources.v:211 | DOC_ONLY | — |
| `SURKVII.Levels.t01_full` | SURK-VII-v1.0/formal/Levels.v:157 | DOC_ONLY | — |
| `SURKVII.Levels.t01_chain` | SURK-VII-v1.0/formal/Levels.v:184 | DOC_ONLY | — |
| `SURKVII.Levels.t01_stable` | SURK-VII-v1.0/formal/Levels.v:151 | DOC_ONLY | — |
| `SURKVII.Levels.t02_compact` | SURK-VII-v1.0/formal/Levels.v:274 | DOC_ONLY | — |
| `SURKVII.Levels.t02_countable` | SURK-VII-v1.0/formal/Levels.v:293 | DOC_ONLY | — |

**Shadowing (consequence).** `Core.T03_graph` (Core:91) hides `GSF.Observation.T03_graph`, `Linear.ker` (Linear:59) hides `SURKII.Interpretations.ker`, and `Linear.quotient_dimension` (Linear:133) hides `SURKVI.Dimension.quotient_dimension`. The VIII names are independent definitions. Any statement of the form "VIII T03_graph is GSF T03_graph" needs an explicit bridge lemma; none is claimed in the templates.

**Dead imports (7).** These are imports from which no symbol is used (Export-transitive closure included). They contribute no continuity and are retained only so that elaboration matches the design snapshot:
- Choice → SURKVII.C02 (Import; 7 declarations available, 0 used)
- Core → GSF.Observation (Import; 8 declarations available, 0 used)
- Core → SURKII.Interpretations (Import; 12 declarations available, 0 used)
- Core → SURKV.Futures (Import; 6 declarations available, 0 used)
- GraphFactors → SURKVI.ForestWalk (Require; 10 declarations available, 0 used)
- GraphFactors → SURKVI.Dimension (Require; 10 declarations available, 0 used)
- GraphFactors → SURKVI.Abelian (Require; 9 declarations available, 0 used)

**Undocumented formal uses (28).** These protected symbols are used in template code (hence type-checked) but are absent from every reuse table above. They are recorded here as the exact continuity evidence. All are *definitions*, i.e. carriers and predicates imported from SURK-VII/VI; no protected *theorem* is consumed as a premise outside the FORMAL rows.

| symbol | kind | reached via | source | sites |
|---|---|---|---|---|
| `SURKVII.Language.stream` | Definition | SURKVII.Jump | SURK-VII-v1.0/formal/Language.v:6 | ModelBridges:27, ModelBridges:28, ModelBridges:138, ModelBridges:139 |
| `SURKVII.Language.Obs` | Definition | SURKVII.Jump | SURK-VII-v1.0/formal/Language.v:7 | ModelBridges:138, ModelBridges:139 |
| `SURKVII.Language.Pred` | Definition | SURKVII.Semantics | SURK-VII-v1.0/formal/Language.v:8 | Layers:11, Layers:28 |
| `SURKVII.Language.eqs` | Definition | SURKVII.Jump | SURK-VII-v1.0/formal/Language.v:10 | ModelBridges:145 |
| `SURKVII.Language.DecProp` | Definition | SURKVII.Jump | SURK-VII-v1.0/formal/Language.v:20 | ModelBridges:26, ModelBridges:139, ModelBridges:142 |
| `SURKVII.Language.pref` | Definition | SURKVII.Extension | SURK-VII-v1.0/formal/Language.v:11 | Choice:20, Choice:33, Choice:36, Choice:176 |
| `SURKVII.Language.whole` | Definition | SURKVII.Extension | SURK-VII-v1.0/formal/Language.v:14 | Choice:53, Choice:181, Choice:218 |
| `SURKVII.Language.atomP` | Definition | SURKVII.Extension | SURK-VII-v1.0/formal/Language.v:16 | Choice:127, Choice:133, Choice:139, Choice:192, Choice:207 |
| `SURKVII.Language.prefix_word` | Definition | SURKVII.Extension | SURK-VII-v1.0/formal/Language.v:19 | Choice:16 |
| `SURKVII.Language.CountChoice` | Definition | SURKVII.Extension | SURK-VII-v1.0/formal/Language.v:21 | Choice:138, Choice:213 |
| `SURKVII.Language.form` | Inductive | SURKVII.Extension | SURK-VII-v1.0/formal/Language.v:24 | Choice:86, Choice:119 |
| `SURKVII.Language.ev` | Fixpoint | SURKVII.Extension | SURK-VII-v1.0/formal/Language.v:28 | Choice:89, Choice:120 |
| `SURKVII.Language.tagged` | Definition | SURKVII.Extension | SURK-VII-v1.0/formal/Language.v:45 | Choice:156, Choice:157, Choice:193, Choice:217, Choice:219 |
| `SURKVII.Semantics.FiniteQ` | Definition | SURKVII.Jump | SURK-VII-v1.0/formal/Semantics.v:6 | ModelBridges:144, ModelBridges:148 |
| `SURKVII.Semantics.LocalQ` | Definition | SURKVII.Jump | SURK-VII-v1.0/formal/Semantics.v:8 | ModelBridges:30, ModelBridges:143 |
| `SURKVII.Semantics.StableQ` | Definition | SURKVII.Jump | SURK-VII-v1.0/formal/Semantics.v:12 | ModelBridges:30, ModelBridges:143, ModelBridges:149 |
| `SURKVII.Semantics.DetQ` | Definition | SURKVII.Jump | SURK-VII-v1.0/formal/Semantics.v:13 | ModelBridges:150 |
| `SURKVII.Semantics.ClosedQ` | Definition | SURKVII.Extension | SURK-VII-v1.0/formal/Semantics.v:20 | Choice:40 |
| `SURKVII.Semantics.Compact` | Definition | SURKVII.Extension | SURK-VII-v1.0/formal/Semantics.v:26 | Choice:53, Choice:181, Choice:218 |
| `SURKVII.Language.full` | Definition | SURKVII.Jump | SURK-VII-v1.0/formal/Language.v:9 | ModelBridges:30, ModelBridges:143, ModelBridges:145, ModelBridges:148, ModelBridges:149, ModelBridges:150 |
| `SURKVII.Streams.has_one` | Definition | direct | SURK-VII-v1.0/formal/Streams.v:6 | ModelBridges:30, ModelBridges:140, ModelBridges:143, ModelBridges:144, ModelBridges:148, ModelBridges:149, ModelBridges:150 |
| `SURKVII.C02.stream_LPO` | Definition | direct | SURK-VII-v1.0/formal/C02.v:6 | ModelBridges:30, ModelBridges:142, ModelBridges:147 |
| `SURKVII.MachineModel.empty_oracle` | Definition | SURKVII.Jump | SURK-VII-v1.0/formal/MachineModel.v:134 | ModelBridges:28 |
| `SURKVII.MachineModel.computes` | Definition | SURKVII.Jump | SURK-VII-v1.0/formal/MachineModel.v:135 | ModelBridges:28 |
| `SURKVII.MachineModel.bitnum` | Definition | SURKVII.Jump | SURK-VII-v1.0/formal/MachineModel.v:137 | ModelBridges:28 |
| `SURKVII.MachineModel.names` | Definition | SURKVII.Jump | SURK-VII-v1.0/formal/MachineModel.v:138 | ModelBridges:27, ModelBridges:28 |
| `SURKVII.MachineModel.haltset` | Definition | SURKVII.Jump | SURK-VII-v1.0/formal/MachineModel.v:144 | ModelBridges:27, ModelBridges:28 |
| `SURKVI.Coordinates.chart` | Definition | direct | SURK-VI-v1.0/formal/Coordinates.v:44 | GraphFactors:463 |

**Limits.** (i) Detection is name-level in source. A cross-check against every qualified constant occurring in the elaborated types of `evidence/ci/710e2f4/signatures.tsv.gz` (1818 constants) finds exactly one protected constant not in the lists above: `SURKVI.Forest.forest_state`, in the type of `GraphFactors.vi_scan`. It enters only as the result type of the FORMAL symbol `Forest.scan`, so it is a type-level consequence of a listed use, not an additional source use. Protected constants occurring only in proof-irrelevant positions (bodies of Admitted declarations) cannot appear in types; the source scan covers them. (ii) Classification is per template source at this commit; the canonical archive is `evidence/ci/<sha>/`. (iii) The FORMAL uses concentrate in GraphFactors (VI chart/forest/route). This is the only machine-checked graph continuity, and it bears on O-GRAPH, not on O-REUSE as a whole.


## PD-FINAL-R1 status

O-REUSE is **OPEN**. The Block C inventory and classification (7 FORMAL / 8 DESIGN / 3 SHADOWED / 38 DOC_ONLY / 28 undocumented / 7 dead imports) stand as inventory, but they do not meet the original criterion: a content contract for each substantive borrowing, giving the protected signature, the VIII objects, maps/premises, preservation of meaning, constructive status, and a formal dependency or explicit obligation. RV-PD-03 (PD_FINAL_R1_RESPONSE §5.1) will produce those contracts and classify each borrowing as implemented / designed adapter / presumed / conceptual only.
