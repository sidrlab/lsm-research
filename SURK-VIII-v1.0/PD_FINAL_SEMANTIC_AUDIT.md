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
| machine signatures | `evidence/ci/5731f92/signatures.tsv.gz` (written by the CI `evidence` job, run 46899095567; 1818 constants = 690 ADMITTED + 282 DEPENDENT + 846 CLOSED; universes and comments stripped) |
| ID scaffold | `node tools/id-matrix.mjs --sigs=evidence/ci/5731f92/signatures.tsv.gz` → `evidence/id-matrix.{json,md}`, `evidence/id-review-package.md` |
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
| T17 | Games.T17_decreasing/stabilizes/stable_at_bound/no_infinite/depth | P | P | N | P | — | P | Decreasing chain, stabilization ≤ hcount, and an empty fixed part under the actual transition semantics (`actual_lift`, `actual_strict`: the "consistent actual semantics" the author requires). `T17_depth` states the optimal-depth property (a witness action guaranteeing d−1 on all successors, and no action guaranteeing d), not the author's "maximize the worst child depth" rule. The rule follows by finite maximization under `FiniteProgressProfile`. Depth outside H is undefined in both. |
| T18 | Games.T18/inner_fixed/outer_fixed/bounded | P | P | P | P | — | P | W=νZ.μY.(Pre_progress Z ∪ Pre_safe Y) as `W`/`inner`; `T18` is the ⇔ with `buchi_win` under `FiniteGameProfile` and progress⊆safe. `T18_bounded` is the author's "strict finite rank ⇒ W=∅". |
| T19 | Games.T19_down | P | P | P | P | N | P | Heredity under the author's simulation and sub-closure hypotheses. The collective-H counterexample is C11. The privacy counterexample H={D:|D|≥2} is a one-line remark with no ID or declaration (gap of an illustration only). |
| T20 | Dual.T20_pull_injective/descent/all_descend/dual_iso/extensions | P | N | P | N | — | P | (a)–(c) and the two-sided criterion are present; descents differing by ker φ^* is `T20_extensions`. Premises after Block B: `Pc` (closedness of P, needed to separate y∈Q∖g(P)), `finite_dim`, `LocalEM` (basis choice / scalar decidability; the author: "decidability of scalar equality separately"). Block B removed `maps : P→Q` and `Qc`, which makes the T20 statements strictly stronger than the author's context (BLOCK_B_PREMISES §3.2). **Gap A-T20:** the sufficient condition L∩ker φ^*={0} for a chosen L⊆H_G' has no declaration. |
