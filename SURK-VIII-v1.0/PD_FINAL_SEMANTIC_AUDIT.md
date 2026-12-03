# PD-FINAL — semantic audit of the 77 identifiers (Block A)

Status: **DESIGN AUDIT, OPEN.** The frozen 0.5 theory (590bb0a9) is unchanged
and byte-identical in this branch. No identifier is accepted or registered as
proved. A same-named Rocq declaration is not evidence of semantic
correspondence. Elaboration success proves typing only, not the truth of an
Admitted claim.

## 0. Inputs and reproduction

| input | value |
|---|---|
| author sources | `FOUNDATIONS.md`, `COUNTERMODELS.md`, `LSM-N01.md`, `LSM-N04.md`, `REFLEXIVE_TRANSITION.md` at 590bb0a9 (`git diff 590bb0a9 HEAD --` on these files is empty) |
| templates | `drafts/*.v.in` (33) at the commit that carries this file |
| machine signatures | `evidence/ci/710e2f4/signatures.tsv.gz` (current package; identical constant set to 5731f92) and, for `T11_separations`, the table of the CI run on the commit that adds it; earlier: `evidence/ci/5731f92/signatures.tsv.gz` (written by the CI `evidence` job, run 46899095567; 1818 constants = 690 ADMITTED + 282 DEPENDENT + 846 CLOSED; universes and comments stripped) |
| ID scaffold | `node tools/id-matrix.mjs --sigs=evidence/ci/710e2f4/signatures.tsv.gz` → `evidence/id-matrix.{json,md}`, `evidence/id-review-package.md` |
| kernel-bypass scan | `evidence/draft-import-graph.json`: no `Axiom`/`Parameter`/`Conjecture`/`admit.`/guard or universe switches; `Hypothesis` occurs only as Section-local binders in GraphFactors (10) and GraphRank (2); the draft import graph is acyclic (topological order recorded) |

`id-review-package.md` is the side-by-side review sheet: for each ID the full
author passage, then every elaborated constant whose short name carries the
ID, with its status, the template statement, and its Section context
(Section keys S1–S54 are listed at the end of the sheet).

## 1. The ten checks

| # | check | how it is decided |
|---|---|---|
| K1 | the author locator exists in the frozen theory | machine (`id-matrix.mjs`): 77/77 |
| K2 | ID-named declarations exist and elaborate | machine: 77/77 have ≥1 constant in the CI signature table, and no source declaration lacks its constant |
| K3 | carriers and quantifier order correspond | manual: author objects ↔ Rocq types; ∀/∃ order; realized image vs ambient type |
| K4 | premises: every hypothesis traces to an author hypothesis or to an explicit constructive refinement; no hidden strengthening of locality, finiteness, decidability, information access or certificate completeness | manual, with Block B data (`evidence/BLOCK_B_PREMISES.md`) |
| K5 | conclusion: the full author conclusion, both directions of every iff | manual |
| K6 | constructive profile explicit (Prop/Type split, choice, decidability, LEM only where stated) | manual |
| K7 | instance link: a special model instantiates the general contract; a countermodel falsifies exactly the claimed stronger statement | manual (Block D) |
| K8 | degenerate cases (empty carrier, k=0, singleton, empty alphabet) handled as the author states | manual |
| K9 | assumption status: only Admitted holes, no axioms | machine: status from the signature table; kernel-bypass scan above |
| K10 | dependencies: reuse is typed against the actual protected source; no final theorem used as a premise; no import cycle | machine + manual (`evidence/reuse-continuity.json`, `evidence/draft-import-graph.json`) |

Codes: **P** pass; **N** pass with a recorded note (an explicit refinement or a
formal choice that differs from the author wording but is justified in the
row); **G** gap (an author clause has no formal counterpart); **D** defect
(the formal statement is false, weaker than the author's, or does not express
it); **—** not applicable. K1, K2 and K9 are P for all 77 IDs (machine) and
are not repeated in the rows. K10 is P unless the row says otherwise.

## 2. Matrix

### 2.1 T01–T20

| ID | formal constants | K3 | K4 | K5 | K6 | K7 | K8 | findings |
|---|---|---|---|---|---|---|---|---|
| T01 | Core.T01_graph/decoder/factive | P | P | P | P | — | P | `determined` is literally ∀w v∈B, o w=o v→t w=t v. `T01_graph` quantifies over `realized B o` (realized image, not all of O), as the author states. Extracting a decoder needs `describe` (definite description into Type), which matches "a section or other extraction is required". Factivity: `B w → (∀v∈Cell(o w), P v) → P w`. |
| T02 | Core.T02_kernel/cells/determined/common | P | P | P | P | — | P | All four author consequences (kernel, cells, definability, G*) are stated separately for an arbitrary deterministic `h`. The cell index is mapped z ↦ (z, h z). |
| T03 | Core.T03_selector/necessary/finite/choice/graph/certified/certificate_selector | P | N | P | P | — | P | Necessity, the selector form, explicit choice (`pick` + `ext`), the graph form and the certified variant are present. **Note A-T03:** `T03_finite` takes `eqO` (decidable equality of observations) on top of the author's list (finite B, enumerable U, decidable Good). A symbol-extensional policy must read only `proj1_sig z`, so deciding `common G (Cell B o z) u` over the finite `ws` requires deciding `o w = z`. No eqO-free proof is known; constructive necessity is not proved (open, low priority). `T03_certificate_selector` avoids eqO because `decA` decides acceptance on cells directly. The author's "selector of G*" includes the certified pair version as a replacement, and both directions are present. |
| T04 | Core.T04_mono/new; Hypergraph.T04_hypergraph/no_singletons | P | P | P | P | — | P | `T04_mono` drops the author's ∅≠D (a true strengthening: the claim holds without it). `T04_new` takes `em`, exactly the author's "witness requires decidability or a classical profile"; its ⇐ direction does not use em. The finite part is cell-level `good_cell D ↔ no minbad E⊆D`; the partition statement is its ∀-cells instance. The singleton bound is under `individually`. The chromatic corollary is T13. |
| T05 | Core.T05 | P | N | P | P | — | P | The step premise `local` quantifies over every `transition`. This is no loss of generality: the Section variable `transition` can be instantiated with the relation of the given certified steps. The comparability-under-dynamics contract is out of scope, as the author states. |
| T06 | Core.T06 | P | P | P | P | — | P | `same (joint_image B)(joint_image D) ↔ ∀H, same (cond_image B H)(cond_image D H)` is literally the author's criterion. The family case is an instance with R := product. |
| T07 | Core.T07 | P | P | P | P | — | P | maps/onto/obs/exact are literally the author's hypotheses. Reverse transport of policies is deliberately absent, matching the author. |
| T08 | Core.T08_semantic/not_effective/search | N | P | P | P | P | P | The halting model is expressed on VII streams: a policy ℕ→{0,1} ≅ a stream `b` with `names haltset b`. The identification is a one-line adapter but is not stated. `T08_semantic` takes `DecProp` (the classical profile, as stated). `T08_search` gives a least accepted index from existence plus a Boolean `accept`. This is the constructive content of "search terminates"; the effective cell code is a separate premise, matching the author. |
| T09 | Core.T09/T09_strength | P | P | P | P | — | — | Uses the actual VII `StableQ`/`LocalQ`/`full`/`has_one`/`stream_LPO` (FORMAL reuse). The ⇔ form is exactly VII `c02_original_iff_lpo`, which is cited in REUSE_AUDIT but used only as the planned proof (DOC_ONLY). |
| T10 | Core.T10_nodup/bound/wf | P | P | P | P | P | P | Finite Q, irreflexive and transitive strict order ⇒ no repetition and ≤|Q|−1 steps. The well-founded rank version is present. The bounded-real counterexample is C08 (separate ID). |
| T11 | ModelBridges.T11 (+ EarlyModels.C04_fixed/C05_fixed) | **D** | — | **D** | P | **D** | — | **Defect A-T11 (fixed in this stage).** `ModelBridges.T11` is a conjunction of closed facts (`0<1`, determinacy of id/const on bool) with no transition or quality model connecting the gain to the change of observation, so it does not express either separation. The author's content is exactly C04 + C05, which `EarlyModels.C04_fixed`/`C05_fixed` encode on actual transitions with a fixed `Contract`. Fix: new `EarlyModels.T11_separations` states their conjunction; `ModelBridges.T11` is annotated as a legacy arithmetic fragment. The author's own limit ("two manual separations, not three-order independence") is preserved. |
| T12 | Core.T12_sound/complete_finite/optional_finite | P | P | P | P | — | P | `R` is literally R_0=H, R_{k+1}=H ∧ ∃u eligible ∧ ∀ successors ∈ R_k, with Next nonemptiness inside `eligible` (author: a nonempty family is part of the contract). Soundness needs no finiteness. Completeness takes finite carriers and decidability (the author's "finite choice"). `default:U` is needed for total history policies; the optional-policy version removes it and covers the empty action alphabet. |
| T13 | Hypergraph.T13_partition/cover/minimum/old | P | P | P | P | — | P | (i)≡(iii) definitionally: `colour_policy` is a table d with each colour cell ⊆ A_{d(cell)}. (i)↔(ii) is `T13_partition`; χ=τ is `T13_cover`; attained minima are `T13_minimum` (needs `individually`, otherwise both sides are undefined, as the author implies). The old-partition maximum is `T13_old`. |
| T14 | Hypergraph.T14_arity/private/strength/sharp/countable_failure/compact/test_cover/weighted_budget/weighted_minimum/realize/realize_edges | P | N | P | N | — | P | Every author paragraph (arity, private witnesses, the P02 refinement m≤min(…), sharpness at G(i)=U∖{i}, countable failure, compactness, test cover, weighted set cover, inverse realization) has a statement. `T14_compact` takes `classical_local` (LEM); the author's finite-intersection argument is classical, so this is explicit. `T14_realize` takes `eqW`+`nd` only; extension to a maximal independent set uses decidable inclusion (Block B §3.2). |
| T15 | Choice.T15_D/F/C/S/chain/compact/countable/finite_image | P | N | P | N | — | P | All four ⇔ and the corollaries (chain, compact F=C, countable S=D, finite image) are present. **Note A-T15:** every statement takes `D0:DecProp` (global informative decidability). The author declares the section classical ("this section is classical, introduces no global axioms") and D0 is a local premise, so this is consistent. It is over-premised for F (finite choice of a table needs no D0) and for the chain directions; minimization is recorded as R-A1. |
| T16 | Choice.T16_always/indicators/countable_S | P | P | P | P | G | P | The three sufficient conditions are present. **Gap A-T16:** the author's illustration (action 1 "infinitely many ones" lies in D∖S, VII-C03) is not restated as a VIII declaration. It is a protected VII result (DOC_ONLY reuse), and no VIII claim depends on it. |
| T17 | Games.T17_decreasing/stabilizes/stable_at_bound/no_infinite/depth | P | P | N | P | — | P | Decreasing chain, stabilization ≤ hcount, and an empty fixed part under the actual transition semantics (`actual_lift`, `actual_strict`: the "consistent actual semantics" the author requires). `T17_depth` states the optimal-depth property (a witness action guaranteeing d−1 on all successors, and no action guaranteeing d), not the author's "maximize the worst child depth" rule. The rule follows by finite maximization under `FiniteProgressProfile`. Depth outside H is undefined in both. **Fixed (editorial):** the local premise `dh` duplicated the Section variable `decH`, and the machine type at 710e2f4 carried the decidability of H twice. `dh` is removed; the statement is equivalent. |
| T18 | Games.T18/inner_fixed/outer_fixed/bounded | P | P | P | P | — | P | W=νZ.μY.(Pre_progress Z ∪ Pre_safe Y) as `W`/`inner`; `T18` is the ⇔ with `buchi_win` under `FiniteGameProfile` and progress⊆safe. `T18_bounded` is the author's "strict finite rank ⇒ W=∅". |
| T19 | Games.T19_down | P | P | P | P | N | P | Heredity under the author's simulation and sub-closure hypotheses. The collective-H counterexample is C11. The privacy counterexample H={D:|D|≥2} is a one-line remark with no ID or declaration (gap of an illustration only). |
| T20 | Dual.T20_pull_injective/descent/all_descend/dual_iso/extensions | P | N | P | N | — | P | (a)–(c) and the two-sided criterion are present; descents differing by ker φ^* is `T20_extensions`. Premises after Block B: `Pc` (closedness of P, needed to separate y∈Q∖g(P)), `finite_dim`, `LocalEM` (basis choice / scalar decidability; the author: "decidability of scalar equality separately"). Block B removed `maps : P→Q` and `Qc`, which makes the T20 statements strictly stronger than the author's context (BLOCK_B_PREMISES §3.2). **Gap A-T20:** the sufficient condition L∩ker φ^*={0} for a chosen L⊆H_G' has no declaration. |

### 2.2 T21–T39

Depth: **F** = full author passage compared clause by clause; **S** = statement-level comparison against the author's displayed formulas, with the long proof text (T36, T37) not re-read clause by clause in this pass.

| ID | formal constants | depth | K3 | K4 | K5 | K6 | K7 | K8 | findings |
|---|---|---|---|---|---|---|---|---|---|
| T21 | Games.T21_horizon/T21_buchi_iter | F | P | P | N | P | P | P | `T21_horizon` takes onto states, a bijection g (onto + injective), H=q⁻¹H′, G*-exactness (i) and image-exact Next (ii, `N_exact`). Its conclusion is R1 k s ↔ R2 k (q s) for all k, literally the author's. `T21_buchi_iter` commutes the outer/inner iterations at every (m,n), which is the author's "finite iterations commute with the inverse image". **Gap A-T21:** the win-region transfer W1 s ↔ W2 (q s) is not a declaration. It follows from `T21_buchi_iter` + `T18_outer_fixed` on both sides at the common bound max(hcount₁,hcount₂), so it is an instance derivation, not a missing hypothesis (PD-44 §1 already records it as a target). The author's caveat "not general N01, not a conjunction" is respected: no declaration claims N01. |
| T22 | Strategic.T22/T22_count | F | P | P | P | P | — | P | Finite W,U,Z with NoDup, nonempty U, Z and D, as the author states. `nodes 0 = 0`, `nodes (S j) = 1+|Z|·nodes j`, so |P_k| = |U|^{1+…+|Z|^{k−1}} with one empty tree at k=0. `area` encodes reachable dead ends (author: "a reachable dead end excludes the world"). **Gap A-T22:** corollaries 1–2 (T13/T14 applied to strategies) have no declaration. Instance route: Hypergraph Section with U := the finite subtype of `trees k`, G w t := `area k t w`; `FiniteProfile.fp_allU` requires the action carrier to be exactly the listed trees, so the subtype adapter is needed. Corollary 4 is C12. |
| T23 | Repair.T23_exact/T23_recurrence | F | N | P | P | P | N | P | The Bellman recursion over nonconstant tests (`branch`), with the max over realized labels and min-of-empty = None (+∞), with strictly positive prices and extensional Goal. `Goal` is an arbitrary decidable predicate on finite world lists. The author's stopping rule D∈R_k is the instance Goal := R_k-membership; this instance is not stated (N). The heredity remark is not needed, as the author says. C13 is a separate ID. |
| T24 | Choice.T24/T24_D_kernel/T24_finite | F | N | N | P | P | — | P | The right-hand side quantifies only over U with decidable equality. Under the theorem's own `classical:DecProp` every U has decidable equality, so this is equivalent to the author's ∀U. The ⇐ direction uses U=bool, as the author does. The finite-Ω part is `T24_finite` (kernel refinement); D-kernel for arbitrary Ω is `T24_D_kernel`. The strict-lift corollary is definitional from `profile_lt`. |
| T25 | Choice.T25_closed/T25_no_D_gain/T25_finite_family | F | P | P | P | P | — | — | Deterministic internal programs with extensional initialisation produce tests constant on a-cells, so D does not grow (both inclusions). With finite A-formulas `profile_le` holds both ways, which covers F, C, S and D at once (`profile_le := ∀ level, included`). Growth for non-finitely-expressible tests is T29/C18. |
| T26 | Layers.T26_trans/T26_bound | F | P | P | N | P | P | P | Transitivity of ≺_K and k ≤ 4|P| − r(m₀) for any strict chain. The LayerGood substitution into T03/T13/T14 is an instantiation of their arbitrary `G` (no declaration needed). **Gap A-T26:** the stronger finite-Ω bound |Ω| − #initial cells has no declaration. C14/C15 are separate IDs. |
| T27 | ModelBridges.T27/T27_epistemic_expansion (= Models.C16) | F | P | P | P | P | P | — | The three iffs on the C16 carrier for all (a,b,c) ∈ 2³, so all 8 combinations are realized by universal quantification. Q=a is the author's own definition of the functional score. The constant-initial-observation expansion is stated. The N01 positive model is C17. |
| T28 | Choice.T28_order/F_translate/F_atoms/strict/C | F | P | N | P | N | — | — | K(A)≤K(B) ⇔ F_A⊆F_B ⇔ finite B-expressibility of atoms; strictness; the C-inclusion criterion and the inclusion of S, D. The constructive route (explicit translation family) is `T28_F_translate` with no DecProp. The classical "first true code" is `T28_F_atoms` with DecProp. `T28_C` adds `CountChoice` to pick local translations per atom; this is explicit, the author is classical here. VII-C05 (S needs more than coordinatewise) and the bounded benchmark (C19) are separate. |
| T29 | Choice.T29_local/T29_compact/T29_family/T29_family_atoms | F | P | N | P | N | G | — | Local constancy of terminating finite-query programs; compactness ⇒ finite prefix; the countable family preserves C/S/D, and F on compact X. **Gap A-T29:** the noncompact counterexample (parity of the first 1 grows F without C/S/D) is only a comment (Choice.v.in:187). This is reviewer CE05 in REVIEW_RESPONSE.md of the frozen theory, which is distinct from the project IDs CE05-A–E (§2.4). |
| T30 | Synthesis.T30/T30_mono/T30_strict_one | F | P | P | P | P | — | P | `solves` quantifies over adaptive trees (`allowed S t ∧ depth t ≤ b`), so the criterion covers adaptive trees as the author stresses. `T30` holds without the model's n≥4 (stronger). Monotonicity is for all Boolean f; at b=1 the strict criterion is v≠0 ∧ v∉S. |
| T31 | Synthesis.T31_stage/ablation/budget_nat; SequentialSynthesis.T31_budget_general/restricted/posterior_singleton/affine/evaluation_minimum/amortization_nat | F | P | P | P | P | — | P | The exact budget iff k ≤ slots ∧ k(na+c) ≤ b under 2ⁿ−n−k > 2ⁿ⁻¹, 0<k, 0<a (nat and ordered-cost versions). The stage bound gives |M| ≤ 2^b (the ⌈log₂|M|⌉ lower bound) and n calibrations suffice. The other clauses (ablation, restricted queries ⇔ injectivity, posterior singleton, affine dim V, amortization) are each stated. The adversarial sequential choice is inside `schedule_ok`/`units` (S-level check of that definition only). |
| T32 | GraphFactors.T32 (legacy full_factor), T32_full_local, T32_component_forest_bridge | F | N | N | N | N | P | P | `T32_full_local`: `full_contract X ↔ rL X = |X|` for disjoint allowed X under `LocalStructure` + `OperationalProfile` + `eqE`. eqE is the constructive form of the author's "immutable edge identifiers" (PD-47 §3; Fin-indexing ⇔ eqE). Because of Section abstraction, the type also carries every GraphFactors Section hypothesis, including 9 source-dead ones (R-B2: over-premised, never under-premised). Instance link: T32 is T35 on disjoint M via `disjoint_rank` (rH X = |X|). The certified variant is `T35_full_certified` restricted to disjoint M (no separate T32 declaration; N). Full-contract coverage of collective H and changed public codes: PD-44 §1 limits, still OPEN. |
| T33 | GraphRank.T33_exchange/extension/maximal/prefix/greatest/greedy/greedy_unique/signed/ordered_positive/ordered_unique/ordered_signed; GraphFactors.T33_component_rank_bridge | F | P | N | P | P | P | P | Matroid exchange, extension of every forest to rank, all maximal sizes = rank, prefixes are forests (reachability by one-step merges), the greatest element iff the non-loop edges form a forest (literally the author's criterion). The nat greedy needs no positivity (zero weights cannot hurt a sum); uniqueness needs positive pairwise-distinct weights; the signed version stops before nonpositive weights; the ordered-monoid versions use `WeightLaws` (T33 weight contract; the PD-45 max-monoid countermodel shows strict translation cannot be weakened). `descending` is a presorted input (sorting is standard). The carrier link rank ↔ rL is `T33_component_rank_bridge`. The semantic compatibility of each prefix is T35_full_prefix. |
| T34 | Games.T34/T34_fixed/T34_rank/T34_goal_stop | F | N | P | N | P | N | P | A = μX.Goal ∪ Pre(X) (`T34_fixed`), attractor ↔ winning (`T34`), layer i ↔ reach within i−1 steps (`T34_rank`), Goal ⇒ win via the None policy. Resource, counter and certificate components must be encoded in `State`/`step_allowed` (author: "the full information node plus the counter j"); the encoding is not instantiated here. **Gap A-T34:** "optimal price = minimal initial b with a winning node under monotone resource semantics" has no Games declaration. The cost-game counterpart is CostGame.T39_initial_threshold (T39 profile). |
| T35 | GraphFactors.T35 (legacy), T35_full_local/certified/prefix/maximal/extension/greatest/greatest_is_M0, T35_prefix/maximal/greatest/greatest_is_M0/independent/perspective | F | N | N | P | N | P | P | Main iff rH=rL for the full and certified contracts (certified needs `translator_exact`, the author's translators). (1) `T35_full_prefix`: a spanning-forest list Y with length rH X, each prefix full, and `relative_contract` between successive prefixes (the author's "each preserves the contract on the current representation"; endpoint-only translation is insufficient, PD-47 §4). (2) `T35_full_maximal`/`extension`: rH = rL M. (3) `greatest` iff rH M0 = rL M0, and it equals M0. The redundant-triangle corollary is C26. eqE and Section-abstraction notes as for T32. |
| T36 | Synthesis.T36_necessary/rank_lower/extension; SequentialSynthesis.T36_prefix_lower/prefix_exact/price_exact/mandatory_minimax/mount_bridge | S | P | P | N | P | P | — | Rank lower bound (learned targets ⇒ rank ≤ queries), basis extension by rank difference, history-rank ≤ history-count on every prefix, the reference policy attaining it, the exact price and the minimax budget iff. These match the cumulative bound a·rank(stack L_i⏐V)+Σc_i (LSM-N04 summary). C27 is the instance (separate ID). |
| T37 | LinearAccess.T37_* (14) | F (main statements, profile items 1–4) | P | P | P | P | P | P | **Index map** (REFLEXIVE_TRANSITION:§7 vs LinearAccess.v.in:90–105): `row_at k v i` = W_{i+1}, `M A k v (S i)` = M_{i+1}, `W k v i` = U_i, `q_at f i` = answers held at the (i+1)-th mount. So `prefix_feasible` ≡ ∀i≤k W_i⊆M_i, `prefix_tight` ≡ W_i⊆U_{i−1}+A_i, and `exact_prefixes` ≡ q_i=r_i. **Profile items:** (1) θ=θ₀+v with known offsets: `offset`, `signature` = L_sθ₀ ⊕ L_s v. (2) Any a∈span A(s) costs one α (`query_step`) and does not change s. (3) Mounting requires y=L_sθ exactly (`install_step`), with s′=Φ(s,y). `Sound` = trusted checker; `CompleteLinear` = acceptance from authentic answers whose rows span L_s ("answers linearly determining y"). (4) `install_cost`, `PositivePrice`. **Information access:** `Policy : Frame → option Cmd` and `Frame` holds only state, answers, snapshots, commands and spent. A wrong mount has no step, so the run is stuck, not informative; refusal cannot leak θ, as the author requires. The premise distribution is minimal per statement: `T37_rank_lower` uses no `CompleteLinear`, `T37_accumulate` only `WellFormed`. `T37_budget` = ρ + max_θ(α·r_k + Σc) under `prefix_tight`, which matches B*(k,ρ) "тогда". `T37_ablation` is `T37_feasible` at A⁻⊆A with the same Φ/Accept (an iff, stronger than the author's obstruction remark and implied by it). Two-stage, factor and physical statements were compared at statement level only. **R-A2 closed:** no hidden strengthening of information access or certificate completeness found. |
| T38 | ChainFactor.T38_iso_iff/defects/dimensions_exist/cokernel_graph/comp_kernel/comp_coker/comp_iso; EdgePackets.T38_packet_exists/basis/optimum; ExactDynamics.T38_relation/relation_unique/semantic_factor/function_factor/trace/policy_trace/horizon/value; GraphChainBridge.T38_joint_exact/joint_finite | F | P | P | N | N | P | P | iso ⇔ lost=0 ∧ B=C, with only `Eonto` + `commute` (Vonto dropped by Block B: strictly stronger, hand-verified). `T38_defects`: dm=a−c, dp=b−c, β′+dm=β+dp, iso ⇔ dm=dp=0, i.e. β′−β = d₊−d₋. **Note A-T38:** `dm=a−c` and `dp=b−c` use truncated nat subtraction. They are faithful: A=ker E, C=d(A), lost=Z∩A=ker(d⏐A), so rank–nullity gives a=dm+c; and C⊆B (`C_in_B`) with Z′/E(Z) ≅ B/C (`T38_cokernel_graph`) gives b=dp+c. The additive forms dm+c=a, dp+c=b would be reviewer-proof (R-A3, editorial; not a defect). Sequential composition: dim ker(g₂g₁) = dim ker g₁ + dim(I₁∩ker g₂); coker additivity with I₁+ker g₂; composite iso ⇔ g₁ inj ∧ g₂ onto ∧ direct sum (C31 is the instance). Packet: existence ⇔ C(available)=B under `aligned`; greedy optimum under ascending price; R-B1 (field decidability). The dynamic half (relation descent, unique factor, semantic and functional factor, traces, horizons, Bellman value) and the joint contract ⇔ rel_stable ∧ local_stable ∧ Z∩A=0 ∧ B=C. `T38_dimensions_exist` takes global `(∀P, P∨¬P)` as a premise (not an axiom), only for basis existence. |
| T39 | CostGame.T39_* (13) | F | P | N | P | P | P | P | Exact value (`T39_exact`, attained, None ⇔ no bound), history policies, the information state as (world, hidden spent) pairs (`T39_history`), compression invariance `ell_eq` under `CostIndependent`/`CompressionOK`, the max-plus update, prefix budget reserve + spent ≤ b, initial threshold, observed-cost residual J=d+residual, and the conditional unbounded case under `FiniteBranchCompact`. C33 is exactly the countermodel to dropping the world–cost link (`CostIndependent`), with C32 for action-limited values. |

### 2.3 C01–C33

Legacy `Models.Cnn` fragments (and `PriorityModels.Cnn` for C28–C33/CE05-E) coexist with the actual models. Where the fragment does not express the countermodel, the actual model is the audited target and the fragment is traceability only (finding A-LEG, §3).

| ID | audited target | K3–K8 | findings |
|---|---|---|---|
| C01 | EarlyModels.C01_cells | P | Pointwise improvement, no common action under constant observation, recovery by the distinguishing test (via `cell_choice`). |
| C02 | EarlyModels.C02_actual_hypergraph | P | minbad triple, every pair compatible, 1 colour impossible, 2 suffice (on the actual Hypergraph definitions). |
| C03 | EarlyModels.C03_kernel | P | ∀h: the kernel is unchanged and t is not determined; a genuine extra test determines it. Models.C03 is a fragment. |
| C04 | EarlyModels.C04_fixed | P | Actual step, fixed `Contract`, quality 0→1, determinacy lost. Models.C04 is arithmetic only (A-LEG). |
| C05 | EarlyModels.C05_fixed | P | No good step under constant Q, determinacy gained. Models.C05 is a fragment. |
| C06 | ModelBridges.C06 | P | = T08 halting selector (classical existence, no computable). |
| C07 | ModelBridges.C07 | P | = T09 with stream_LPO explicit. |
| C08 | Models.C08 | P | qₙ<qₙ₊₁ ∧ qₙ<1 for all n: infinite bounded strict chain. |
| C09 | EarlyModels.C09_exact/actual_updates | P | Exact depths 2/1/0, Keep vs Forget, exact posterior updates. Models.C09 is a fragment. |
| C10 | EarlyModels.C10_unsound | P | Accept-all checker accepts a false guarantee; changing Q 0→1 on a self-loop is not good. Author index D04. Models.C10 is a fragment (A-LEG). |
| C11 | EarlyModels.C11_exact/singletons/next_worlds | P | Collective H; the unique minimal bad set has size r+1 with |U|=1; H hereditary; exact successor worlds. |
| C12 | EarlyModels.C12_horizon | P | Every pair wins at horizon 2, the triple does not (2 codes). |
| C13 | EarlyModels.C13_actual_value; Models.C13 | P | Adaptive optimum 2 (Bellman value); any fixed library of <3 tests leaves a pair. |
| C14 | EarlyModels.C14_profiles_exact/growth/actual_horizon/actual_selector | P | 2^j realized profiles, strict growth of K_j, horizon n−|p| (chain of n−j steps), guaranteed selector under full access to the read prefix (COUNTERMODELS:41). The author's caveat (a conditional possibility model, not a universal one) is respected: no general claim. |
| C15 | EarlyModels.C15_unreachable | P | K₀⊊K₁, no admissible transition, pointwise but not common code. |
| C16 | Models.C16 (= T27) | P | — |
| C17 | ModelBridges.C17/_labels/_weight/_phase/_leaf_distinction_impossible | N | 1-dimensional cycle spaces, push iso, nonzero class, R and t preserved, weight factorization, the phase dynamics in T21 premise form, leaves indistinguishable after merging. The T21 conclusion (depth preservation) is an instance of `T21_horizon` with `C17_phase` as premises; it is not restated (Block D). |
| C18 | ModelBridges.C18 | P | p ∈ S∖C (StableQ ∧ ¬LocalQ under LPO), finite after the new test, same kernel (D unchanged). |
| C19 | ModelBridges.C19 | P | Bounded benchmark: F empty on both, S/D differ. |
| C20 | Models.C20 | N | 1 old query insufficient, 2 suffice, the new instrument suffices with 1. "D, F/C/S unchanged" holds trivially on the finite Ω (not stated). |
| C21 | Models.C21 (+ T31 instances) | N | 11 candidates, ≥10 left for k=2 (`candidates (θ::units)` = 10). The 8-leaf bound is the `T31_stage` instance (11 > 2³). The guaranteed price 5 at a=c=1 is C22. The k=2 exact price 10 has no declaration; it is the instance k(na+c)=2·5 of `T31_budget_nat` (author: "confirmed by the general proof of T31"). |
| C22 | Models.C22 | P | Budget 4 infeasible, 5 feasible (k=1); k=2 at budget 5 infeasible. |
| C23 | ModelBridges.Actual23/Finite23 (C23_actual … C23_generic_ordered_optima) | N | Full contract ⇔ |X|≤3; 4 distinct maximal kernels; the full finite semantics, game, Büchi, metadata and trace transfer; generic-mask bridge; ordered-weight optima via the same `WeightLaws` as T33 (T33↔C23). Block D §4.2. |
| C24 | LateModels.C24_actual | P | H(D)=|D|≥2: the informative measurement makes R1 fail. Models.C24 is a fragment. |
| C25 | LateModels.C25_dynamic | P | Constant-symbol dynamic test: value None for n<2, r+u for n≥2. |
| C26 | ModelBridges.Actual26/Finite26 | P | Overlapping triangle, rH=rL=2 with 3 generators; the stock is full and greatest; instance of T35 (not a T32 counterexample). |
| C27 | LateModels.C27_reference/fresh_stage/all_trace_erasure/readable_code; Models.C27 | P | History ranks (2,3,3) = counts, prefix price 6, and `∀b slots, budget ↔ 3≤slots ∧ 6≤b` (so 6 feasible, 5 infeasible; LateModels:148–160). Code readability and erasure are explicit contracts; independent relearning (≥5) is in Models.C27. |
| C28 | C28Operational.*, C28Semantic.*, FiniteSupport.C28_H1; PriorityModels.C28_* (legacy) | N | Operational channel: catalog 2^k, read lower bound k, ablation (cut after first), dependent saving, mount correctness, budget, replenished supply, odd prefix; semantic lower bound and ablation; strict profile growth; H₁ of the actual leaf graph. Duplicate short names `C28_ablation`/`C28_strict` exist in PriorityModels and C28Operational (A-LEG). |
| C29 | AccessRegression.Finite.C29_* | P | Early-only vs sum policies; mandatory early measurement. |
| C30 | AccessRegression.Finite.C30_exact/alternative | P | Correct code ⇔ p=u; a structural alternative without u. |
| C31 | C31Graph.C31_* | P | First step d₊=1, second step d₋=1, composite exact; instance of T38_comp_*. |
| C32 | CostModels.C32_* | P | Cheapest first assembly yields value None for the second rise; values 1 and 4; equal and growing profiles. |
| C33 | CostModels.C33_reached/values | P | Same posterior and same max old cost, different futures: old spend must stay tied to the world (guard of T39 `CostIndependent`). |

### 2.4 CE05-A–E (source: R05 review, outside the frozen theory)

**Finding A-CE05: WITHDRAWN in PD-FINAL-R1.** The earlier statement that CE05-A–E "have no author text" and that "the R05 review source is absent" was wrong. The primary source is `origin/review-surk-viii-0.5` (4e4b32169ae5b08819f2e63e9aa4fa860f9dbd9b) `SURK-VIII-v1.0/review-0.5/COUNTEREXAMPLES.md`, by the independent reviewer (01.12.2026, candidate 590bb0a9). CE05-A–E are reviewer constructions. They get no C34+ IDs, and none refutes T37–T39 within 0.5. REVIEW_RESPONSE.md:69 ("CE05", T29 noncompact) is a different, older object. Each row below was compared clause by clause against the primary text; details are in PD_FINAL_R1_RESPONSE.md §1.2.

| ID | target | finding (vs primary text) |
|---|---|---|
| CE05-A | AccessRegression.Finite.CE05_A_*; ReviewModels.CE05_A_* | A₁=span(u,v), W₁=0; A₂=W₂=span(b); A₃=0, W₃=u/v by b(θ); price 1. Offline rank 2 and non-anticipating minimax 3 (upper, lower, minimax). **Exact match.** |
| CE05-B | ReviewModels.CE05_B/_minimal/_no_least | W₂=e₃, A₁=span(e₁,e₂), A₂=span(e₁+e₃,e₂+e₃); feasibility W₂⊆(A₁∩U)+(A₂∩U); U_a, U_b minimal, U_a∩U_b=U_* infeasible, no least. **Exact match.** |
| CE05-C | AccessRegression.Countable.CE05_C_*; ReviewModels.CE05_C_* | A₁=all finite-support queries, W₁=0, A_i=0 and W_i=span(e_{i−1}) for i≥2. **Match up to 0-based coordinate labels.** |
| CE05-D | FiniteSupport.VIII_ReviewD.CE05_D_* | Two-branch components plus a square factored to an edge; E,V surjective and commuting; ℕ-indexed bases of A and C; non-zero lost square cycle. **Exact match.** |
| CE05-E | CostModels.CE05_E_value; PriorityModels.CE05_E | S={(w,2)}, S'={(w,0),(w,2)}; equal ℓ, Goal "spent ≥1" separates; J₀ Some 2 vs None. **Exact match.** |

## 3. Summary of Block A

### 3.1 Coverage

All 77 identifiers are audited: §2.1 T01–T20, §2.2 T21–T39, §2.3 C01–C33, §2.4 CE05-A–E. Every row was compared against the full author passage in `evidence/id-review-package.md` and the template statement. Two rows were compared at statement level only for parts of long proofs: T36 (whole row) and T37 (two-stage, factor and physical parts). Both are marked in their rows.

### 3.2 Defect register

| code | kind | status | evidence / fix |
|---|---|---|---|
| A-T11 | **D** (formal statement does not express the author's claim) | **FIXED in this commit** | `EarlyModels.T11_separations` (EarlyModels.v.in, after `C05_fixed`) = C04_fixed ∧ C05_fixed on actual transitions with one fixed contract. `ModelBridges.T11` is annotated as a legacy fragment, and PROOF_PLAN §VIII-T11 points to the new target. Elaboration: the CI run on this commit (signature table `evidence/ci/<sha>/`). |
| A-CE05 | traceability | **WITHDRAWN (R1)** | The premise was false: the primary source is the R05 review branch (4e4b321, COUNTEREXAMPLES.md). All five rows were compared with it (§2.4). |
| A-LEG | traceability | DOCUMENTED | Legacy fragments `Models.C03–C05, C09, C10, C24`, `ModelBridges.T11` and the duplicate short names in `PriorityModels.C28_*` coexist with the actual models. Audited targets are fixed per row in §2.3. |
| T17_depth | redundant duplicate premise (editorial) | FIXED | `dh` removed (Games.v.in), equivalent statement; see §2.1 |
| GraphFactors note | false design comment about Section abstraction | FIXED | the comment above `FiniteStructure` is corrected (BLOCK_B §1) |
| tool | defect of the audit tool | FIXED | `id-matrix.mjs stmt()` cut theorem statements at the first `:=` (inside `let`). Theorem-like statements now end at the terminating `.`, and the package is regenerated. Affected display only: T14_sharp, T33_signed, T33_ordered_signed, T36_mount_bridge, T36_prefix_exact, T36_price_exact. |

No other D was found. No row has a K4 hidden strengthening of locality, finiteness, decidability, information access or certificate completeness beyond the explicit and justified refinements recorded as N.

### 3.3 Gaps (G): author statements with no formal declaration

None of these is a premise of another declaration. Each is either an instance derivation from present declarations (route given) or an illustration/remark.

| code | author statement | route / status |
|---|---|---|
| A-T16 | VII-C03 illustration (D∖S) | protected VII result, DOC_ONLY reuse; no VIII dependency |
| A-T20 | sufficient condition L∩ker φ*={0} | **R2: declared** `Dual.T20_restricted_reflection`, a two-sided criterion; constructive, premise-free (PD_FINAL_R2_RESPONSE §5) |
| A-T21 | win-region transfer W1 s ↔ W2(q s) | **R2: declared** `Games.T21_win_transfer` (eae7f4d, CI PASS) |
| A-T22 | corollaries 1–2 (T13/T14 for strategies) | **R2: declared** `Strategic.T22_minbad_arity` (bound \|P_k\|) and `Strategic.T22_strategy_cover` (χ(H_k) = minimum cover by trees), stated on R/area directly |
| A-T26 | finite-Ω bound \|Ω\| − #cells | **R2: declared** `Layers.T26_cells` (k + c₀ ≤ \|Ω\|, full benchmark; necessity of `full` by a 3-point countermodel in the comment) |
| A-T29 | noncompact counterexample (reviewer CE05 of REVIEW_RESPONSE) | **R2: declared** `Choice.T29_noncompact` (eae7f4d, CI PASS) |
| A-T34 | optimal price = minimal initial b under monotone resources | **R2: declared** `Games.T34_optimal_price` (eae7f4d, CI PASS) |
| C17 | depth preservation via T21 | present: `ModelBridges.C17_T21_instance` (Block D); gap row was stale |
| C21 | k=2 exact price 10 | **R2: declared** `Models.C21_price_k2` (eae7f4d, CI PASS) |

### 3.4 Notes (N): explicit refinements, justified

| code | item |
|---|---|
| A-T03 | `T03_finite` needs `eqO`; constructive necessity without eqO is open (low priority) |
| A-T15 / R-A1 | the `D0:DecProp` premise is over-premised for F and the chain directions; minimization is deferred to Block B (no statement weakened) |
| T05, T08, T14_compact, T17_depth, T12 | transition instantiation; halting↔stream adapter; LEM explicit; optimal-depth property; `default:U` (optional version exists). See §2.1 |
| T20, T38 | Block B strengthenings (Vonto dropped, onto E + commute threaded), hand-verified in `evidence/BLOCK_B_PREMISES.md` §3 |
| T24, T28 | eqdec on U is harmless under the classical premise; `T28_C` uses explicit `CountChoice` |
| T32, T35 | `eqE` = constructive edge identifiers; Section abstraction carries source-dead hypotheses (R-B2, over-premised only) |
| A-T38 / R-A3 | truncated subtraction is faithful (rank–nullity); additive form preferred (editorial) |
| R-A2 | CLOSED: T37 premise records match profile items 1–4 (§2.2) |

### 3.5 Residual limits of Block A

1. **L-CE05: ELIMINATED (R1).** CE05-A–E are checked against the R05 primary text (§2.4; PD_FINAL_R1_RESPONSE §1).
2. **L-LONG (E3 re-opened in R1).** T36, and the T37 two-stage/factor/physical parts, are checked at statement level. R1 re-derived the ChainFactor/T38 statements and found and fixed the EdgePackets constructive defect (PD_FINAL_R1_RESPONSE §2). T36/T37 reconstruction remains open. Their author proofs are not re-derived here; this is review work, not a typing question.
3. **L-ADM.** Every audited declaration is `Admitted` or depends on one (K9). Correspondence of statements is established; the truth of the open claims is not.
4. **L-GRAPH.** PD-44 limits remain: collective H and changed public codes for the full contract (T32/T35) are OPEN (Block D).
