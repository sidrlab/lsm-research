# PD-FINAL-R1 — response to the expert verdict "MAJOR REVISION REQUIRED"

Status: **OPEN**. RV-PD-01 and RV-PD-06–09 are resolved in substance. RV-PD-02 is resolved for the Block B signatures examined (§2). RV-PD-03/04/05 remain open, with the work defined in §5. The completion gate (§6) is not met.

Every claim below cites a primary source: a git object at an exact SHA, a draft declaration at the stated commit, or a CI commit-back under `evidence/ci/<sha7>/`. Elaboration evidence proves typing only. No Admitted statement is presented as proved.

## 0. Control data (checked before any change)

| item | value | check |
|---|---|---|
| PD-FINAL control | 486b452dcfeb941f7b8d286e3e6936d750d96f46 | commit exists, ancestor of HEAD |
| last machine-checked templates before R1 | 5f8aa07f7c6f20c542c3594aec526ad28f7c8338 | commit-back `evidence/ci/5f8aa07/` (run 46932828227) |
| PD-47 base | 7a9ad8d9d548ea5a5635cafb916f9a215bed1f36 | resolves |
| diagnostics branch | e9fff2d96e3cdf09fdab227ace14ceb818cacceb | `origin/diagnostics/surk-viii-elaboration` = e9fff2d |
| frozen author theory | 590bb0a94ff5c229951c226dfa107bc867215564 | `git diff 590bb0a9 HEAD` over FOUNDATIONS, COUNTERMODELS, LSM-N01, LSM-N04, REFLEXIVE_TRANSITION: empty |
| protected corpus | e50316ac87f0ae76c7fa4695bbc3b7faacf8e879 | `git diff --quiet e50316ac HEAD -- '*.v' '*_CoqProject'`: identical |
| R05 review | `review-surk-viii-0.5` = 4e4b32169ae5b08819f2e63e9aa4fa860f9dbd9b | 7 documents in `SURK-VIII-v1.0/review-0.5/` |
| artifact 15635565470 | run 46932828227, `surk-viii-pdfinal-elaboration-diagnostics`, sha256:995ab53b…a4416d | API digest = archived zip digest (`evidence/ci/5f8aa07/digests.txt`) |
| artifact 15636045047 | run 46932828237 (Research verification, head 5f8aa07, success), `research-verification`, sha256:80defe24…446ac1 | API; not recorded in the 5f8aa07 commit-back (its `current verify run:` line is empty) — recorded here |

## 1. RV-PD-01 — R05 primary sources and CE05-A–E

### 1.1 Correction

PD_FINAL_SEMANTIC_AUDIT §2.4 claimed that CE05-A–E "have no author text" and that "the R05 review source is absent". **That was wrong.** The source is `origin/review-surk-viii-0.5:SURK-VIII-v1.0/review-0.5/COUNTEREXAMPLES.md` (independent reviewer, 01.12.2026, candidate 590bb0a9, mathematical text d4ea1bf9). CE05-A–E are the reviewer's constructions, not author IDs. Finding A-CE05 and limit L-CE05 are withdrawn, and the audit rows were redone against the primary text.

### 1.2 Clause-by-clause comparison (primary text ↔ formal template at 9573337)

| CE | primary formulation (R05 COUNTEREXAMPLES.md) | formal objects | result |
|---|---|---|---|
| A | V*=F₂³, basis b,u,v; A₁=span(u,v), W₁=0; A₂=W₂=span(b); A₃=0, W₃=span(u) if b(θ)=0 else span(v); query price 1. Each trace has offline rank 2; the non-anticipating minimax cost is 3. | `AccessRegression.Finite`: `accessA` (stage 0 → span A1=[u;v], 1 → span A2=[b], else zero) = A₁,A₂,A₃. `targetA` ([]→false = W₁=0; [_]→b·θ = W₂; second code β → (if β then v else u)·θ = W₃, with β forced to b(θ) by `common_code`). Cost = `length(readings f)`. `CE05_A_offline_policy` (2 reads per trace), `ReviewModels.CE05_A_offline` (rank 2), `CE05_A_common_upper` (policy reading u,v then b: 3), `CE05_A_common_lower` (≥3 reads, ≥2 before the first mount), `CE05_A_minimax` (∃P with ≤B on all θ ⇔ 3≤B). Non-anticipation: `Policy := Frame → option Cmd`, where Frame is public. A failed mount is not observable (`step` has no failure branch, and `replay`). | **exact match** |
| B | V*=F₂³; W₁=0, A₁=span(e₁,e₂), A₂=span(e₁+e₃,e₂+e₃), W₂=span(e₃). U_*=span(e₃) infeasible; U_a=span(e₃,e₁), U_b=span(e₃,e₂) minimal feasible; U_a∩U_b=U_* is infeasible, so there is no least operational factor. | `ReviewModels`: b,u,v ≡ e₁,e₂,e₃. `A1B=[b;u]`, `A2B=[b⊕v;u⊕v]`, `Ustar=[v]`, `Ua=[v;b]`, `Ub=[v;u]`. `feasibleB U := W₂⊆U ∧ W₂ ⊆ (A₁∩U)+(A₂∩U)` is the primary reading "mounting on the factor uses A_j∩U". `CE05_B`, `CE05_B_minimal`, `CE05_B_no_least`. Hand check: U_a∩A₁=span(e₁) and U_a∩A₂=span(e₁+e₃), whose sum contains e₃. | **exact match** |
| C | V=⊕_ℕF₂ (finite support); A₁=span(all e_j), W₁=0; A_i=0 for i≥2; W_i=span(e_{i−1}) for i≥2. ∀k∃π_k, but no single π for all k. | `AccessRegression.Countable`: `accessC [] _ = True` (any finite-support query) = A₁; `accessC (_::_) q = (q=[])` = A_i=0. `targetC [] = false` = W₁=0; `targetC h = θ_{|h|−1}`, i.e. stage i=|h|+1 targets coordinate i−2 with 0-based labels, which is e_{i−1} with 1-based labels. `CE05_C_every_finite`, `CE05_C_no_single_policy`, `CE05_C_separation`; static form `ReviewModels.CE05_C_finite/_missed`. | **match up to 0-based relabelling of coordinates** |
| D | Countably many components, each with two pendant branches to one root, glued to one edge, plus one old square factored to an edge. E,V surjective and commuting. dim A=dim C=ℵ₀, but a non-zero old cycle in A∩ker∂ is lost. Use the exact sequence, not cardinal subtraction. | `FiniteSupport.VIII_ReviewD`: edges `L n`,`R n`,`S00..S11`; `emap`/`vmap`; `maps_surj` (surjectivity and incidence compatibility), `CE05_D_commute`. `A`=ker pushE, `Csub`=∂(A). `CE05_D_A_basis` / `CE05_D_C_basis`: bases indexed by ℕ, independence and spanning on finite support. `CE05_D_lost`: `square_cycle` ∈ A∩Z, non-zero. Hand check: ∂(S11−S00) = ∂(S01−S00)+∂(S10−S00), so C's square part is 2-dimensional while A's is 3-dimensional. The difference is exactly the lost cycle. | **exact match** (the stale "OPEN signature" comment in ReviewModels was corrected) |
| E | S={(w,2)}, S'={(w,0),(w,2)}: equal ℓ(w)=2, but Goal "every trajectory spent ≥1" separates them. The terminal Goal must enter the sufficiency condition for ℓ; the full S stays sufficient. | `PriorityModels.CE05_E` (IEA, IEB, goalE, default-0 max) and `CostModels.CE05_E_value` (option-valued `CostGame.ell`, `J₀` = Some 2 vs None). | **exact match** |

The formal templates contain no claim stronger than the primary text. Minimax in A, no-least in B and the separation in C are stated as the reviewer states them.

### 1.3 R05-01–06 (REVISION_AUDIT.md L33–38) against the formal templates

| finding | requirement | formal state at 9573337 | status |
|---|---|---|---|
| R05-01 | T38: dimension differences only on finite-dimensional chain spaces; otherwise the exact sequence | `T38_defects` carries `finite_dim X0 X1 Y0 Y1`. `T38_iso_iff`, `T38_cokernel_graph` and `comp_iso` have no dimension. `EdgePackets.packet_defect` takes explicit `has_dim` witnesses. CE05-D is formal. | **satisfied** |
| R05-02 | T39: Goal and all terminal/collective conditions enter the sufficiency of ℓ; universal bounds, not branch filtering | `CostGame.CompressionOK` = CostIndependent ∧ admissibility invariance ∧ Goal invariance under `ell_eq`; `admissible` quantifies over all (w,d)∈I. **New:** `CostModels.R05_02_accept_necessary`, a model with cost-independent `out` and Goal depending only on the public state, where `Accept` reads the hidden spend: same ℓ, J₁ = Some 2 vs None. So each conjunct of CompressionOK has a separating instance (C33: CostIndependent; CE05_E_value: Goal; R05_02_accept_necessary: admissibility). **[Corrected in R2, RV-R1-01:]** C33 satisfies CostIndependent and is not a witness for it. The witness is `CostModels.R2_cost_dependent_breaks_ell`. The instances show only that no conjunct can be dropped without replacement. Goal invariance is necessary (`CostGame.T39_goal_clause_necessary`). CostIndependent and admissibility invariance are sufficient but not necessary (`R2_cost_dependence_not_necessary`, `R2_admissibility_not_necessary`). See PD_FINAL_R2_RESPONSE §1. | **satisfied; necessity claim corrected in R2** |
| R05-03 | relativity of synthesis to the metagrammar; exponential bound only for fixed complete packages; a model is not an experiment | doc-level, author-scope; no formal statement claims physical realization (FORMALIZATION_DECISIONS PD-FINAL 1, CONTRACTS limits) | recorded as a limit; author scope |
| R05-04 | reproducibility of the new 0.5 diagnostics | author-side algorithms are not in the repository. The formal-side diagnostics are reproducible (`tools/`, CI commit-backs). | author scope (non-blocking) |
| R05-05 | FOUNDATIONS §12 attribution of cs/0610093 → van Ditmarsch–Kooi | FOUNDATIONS is frozen (590bb0a9) and was **not edited** | **raised for author approval** |
| R05-06 | do not transfer the two-stage optimum to arbitrary horizons, the signature factor to the operational minimum, or C28 to ∀k∃π⇒∃π∀k | `C28_single_infinite` is a model-specific theorem (one policy, every k) and not a general transfer. `CE05_C_separation` refutes the general implication. CE05-A/B formal. `T37_minimal_factor` concerns signature-preserving factors, separated from CE05-B (CONTRACTS Block D). | **satisfied** |

## 2. RV-PD-02 — E3 re-opened: truth of the strengthened Block B signatures

All hand proofs are against the threaded signatures at 9573337.

**ChainFactor (T38).** Notation: Z=ker d, Z'=ker d', A=ker E, B=im d∩ker V, C=d(A), lost=Z∩A.

| lemma | premises | argument |
|---|---|---|
| C_in_B, cycles_map, lift_in_B, lift_surj | commute | E x=0 ⇒ V d x=d'E x=0; d'(E z)=V(d z)=0; for b=dx: V b=d'(Ex). |
| lift_total | Eonto, commute | pick x with Ex=z; then b=dx∈B. |
| loss_kernel, lift_unique_mod, lift_linear_*, exact_middle, cokernel_graph | linearity only | for exact_middle (⇐): b=da with a∈A, so x−a∈Z and E(x−a)=z. |
| T38_iso_iff | Eonto, commute | (⇒) lost=0 by injectivity on Z; b∈B lifts to z∈Z'=E(Z), and unique_mod gives b∈C. (⇐) injectivity from lost=0; Z'⊆E(Z) by lift_total, B=C and exact_middle. **True.** Each premise is necessary (CONTRACTS: X=0,Y₁=K; d=E=id, V=0). |
| T38_defects | + finite_dim | rank–nullity on A gives a=dm+c. Z'/E(Z)≅B/C gives dp=b−c. dim E(Z)=β−dm gives β'=β−dm+dp. **True.** |
| comp_kernel, comp_coker, comp_iso | finite_dim (not for iso) | standard; comp_iso: g₂g₁ bijective ⇔ g₁ injective ∧ g₂ onto ∧ Z₁=I₁⊕ker g₂. **True.** |

**EdgePackets (new defect, fixed).** `T38_packet_exists` (⇐) was premise-free. Take K¹, available=[e], col e=1, d=(a·), Vmap=0. Then `aligned` holds and C(available)=span[a]=B for every a. An exact S ⊆ [e] is [] (forcing a=0) or [e] (forcing a≠0, since otherwise 1∈ker d and 1=0). So the unconditional statement implies ∀ Field, ∀a, a=0 ∨ a≠0. In the PER realizability model of CIC, the reals satisfy the Field record with Leibniz equality interpreted as real equality, and zero-decidability fails there (LPO). Hence the statement is **not derivable without axioms**. Fix (9573337): `T38_packet_exists_necessary` (premise-free ⇒), and `T38_packet_exists` with a theorem-local `lem : ∀P, P∨¬P`, following the `T38_dimensions_exist` convention. No global axiom; no call sites. `T38_packet_basis`: the analogous reduction yields only ∀a, a≠0 ∨ 1−a≠0, which holds in apartness fields. No refutation is claimed; obligation **O-R1-PB** (constructive status) stays open. `packet_defect` and `T38_packet_optimum` are classically true. The optimum's own `indep_dec` is Type-level and supplies the decisions.

**Dual (T20).** As threaded, the statements are true in set semantics. pull_injective (⇒) separates y∉g(P) by `dual_separation` with R=all Y and S=g(P), which is closed by Pc; descent (⇐) is well defined on g(P) by Pc and then extended. **Realizability caveat (R-B1, open):** `Space` has no operation V→F K. The conclusions ∃f:V Z→F K (dual_separation, descent, all_descend, dual_iso) build a function from Prop-level coordinate existence, which needs unique choice. A Prop-valued, theorem-local `FunChoice Z` premise suffices. Non-derivability from CIC+LocalEM is **not** proved here, so the signatures were not weakened. Obligation **O-R1-UC** is open.

**Hypergraph, Games, GraphFactors/GraphRank, L-LONG (T36/T37 long proofs):** not re-derived in this round. They stay under E3 (OPEN).

## 3. RV-PD-06–09 — universe-normalization flaw and its replacement

**Flaw (confirmed with primary data).** `ci-evidence.mjs` classified 67 of 144 changed declarations as "universe-only" after deleting `@{…}` instances **and** the `(* {binders} | constraints *)` context printed by `Check` under `Set Printing Universes`. 578 of 1857 draft declarations are universe-polymorphic; Cost, ChainFactor and others set `Set Universe Polymorphism`. Their universe context is part of the signature. Example (`ExactDynamics.bell`, ref vs cur): the constraint `Audit.208 <= List.Lists.u0` is present before and absent after.

**Replacement (`tools/universe-audit.mjs`; CI since 9d4f5ce).** A declaration is *equivalent modulo universe renaming* iff:
- (P) its polymorphism status is unchanged;
- (I) its instance arity is unchanged, with a positional bijection, because instance order is part of a polymorphic interface;
- (T) the types are equal after renaming bound levels, while every other level matches literally, including instances passed to referenced constants;
- (C) the constraint sets are equal after renaming, or each removed or added constraint is entailed in the global graph.

The global graph is printed by `Print Universes` after `Require` of all 33 drafts (`signatures/universes.txt`, archived as `universes.txt.gz`). Entailment is path-based: ≤ uses weight-0 edges, < requires a strict edge, Set is the bottom.

**Result** (run 46957039161, commit-back `evidence/ci/9d4f5ce/`; graph 5398/5398 edges after the parser fix of 9573337, re-run on the archived graph):

| old label | new class | n |
|---|---|---|
| semantic (77) | TYPE_CHANGED | 76 |
| semantic | INSTANCE_ARITY_CHANGED (Hypergraph.T14_compact 4→3: a duplicated compactness thread with its own `I:Type` was removed) | 1 |
| universe_only (67) | EQUIVALENT_BY_ENTAILMENT (bell, bell', Repair.J/branch/repair) | 5 |
| universe_only | **GENERALIZED_STRICT**: removed `u ≤ List.ReDun.u0` (117), `u ≤ List.Lists.u0` (109), `u ≤ length.u0` (4), none entailed | 62 |

Hidden strengthening (a constraint added and not entailed): **0**, including all 77 type-changed rows. The 62 strict generalizations follow from Block B deleting NoDup/`In`-carrying Section hypotheses. They admit strictly more universe instantiations and never fewer. In the census, 1279 monomorphic declarations mention no draft-global level, so no hidden global constraint can sit in their signatures.

**Limits stated:**
- Entailment uses the *current* global graph. Paths through draft-global levels are not separately re-checked in the reference environment.
- For TYPE_CHANGED rows, the constraint diff uses the positional bijection, which is meaningful only where the binder prefix is preserved.
- Universe consistency of *future instantiations* is a property of the instantiation, not of the signature.

**Other RV-PD-06–09 items:**
- Raw Check output, including the universe context, is now archived (column 4 of `signatures.tsv.gz` since 9d4f5ce). Column 3 is labelled as a display form only.
- `Print Assumptions`: per-declaration outputs are inside each run's artifact. Counts at 9d4f5ce: self 710 / dependent 288 / CLOSED_REPORTED 859; `missing_evidence` 0.
- Blob reconciliation: 33/33. sha256sums: good 3934 / bad 0 (digest f94f419d…ae1d).
- Not regenerated in this round: id-matrix, decl↔ID map, draft-import graph. **One-snapshot regeneration is open.**

## 4. Machine record of this round

| commit | elaboration run | verify run | result |
|---|---|---|---|
| 9d4f5ce | 46957039161 (draft-elaboration 19:53–19:55, evidence 19:55–19:57) | 46957039193 | 33/33 PASS; 1857 constants; failures [] ; commit-back 1a7c844 `evidence/ci/9d4f5ce/` (cur-diag artifact 15647022521, cur-ver 15646754547) |
| 9573337 | 46958135479, verify 46958135571 | 33/33; 1858 constants (+`T38_packet_exists_necessary`); holes 711/288/859; sha256 good 3936 (d058eef7…); failures []; universe audit unchanged (5/62/76/1; 0 hidden; graph 5398/0 unparsed); elaborated type of `T38_packet_exists` carries the `∀P, P∨¬P` binder | fa77263 | diag 15648031021; corpus 15646769765 |

The evidence-pipeline "blockage" reported in PD_FINAL_MACHINE_EVIDENCE §8.0 resolved itself. 5f8aa07 → 486b452, 5a6c442 → c0864b7 and 9d4f5ce → 1a7c844 all committed back.

## 5. Open work (precise)

1. **RV-PD-03.** For every substantive borrowing from GSF / SURK-I–VII, write a contract: protected signature, VIII objects, maps/premises, preservation of meaning, constructive status, and a formal dependency or obligation. Classify each as implemented / designed adapter / presumed / conceptual. Input: `evidence/reuse-continuity.json` (7 FORMAL / 8 DESIGN / 3 SHADOWED / 38 DOC_ONLY / 28 undocumented / 7 dead imports). O-REUSE is **not closed**.
2. **RV-PD-04.** R-B2: 85 GraphFactors and 13 GraphRank Section-captured premises, plus ModelBridges calls. Method: move each to theorem-local binders or local Sections; check each change by machine with the universe-aware diff; review every call site. Also R-A1/R-A3 (zero-test and distinguishability; the EdgePackets instance above is the first resolved case), and R-B1 (O-R1-UC; FunChoice vs Type-level coordinates).
3. **RV-PD-05.** O-D1 (LinearAccess ↔ AccessRegression.Public, C28 instance), O-D2 (C17 → Dual.T20/ChainFactor via Space instances), O-D3 (CE05-D → T38_iso_iff on the finite-support chains of `VIII_ReviewD`), L-GRAPH, and the gaps A-T16/T20/T21/T22/T26/T29/T34.
4. **RV-PD-02 remainder.** Hypergraph, Games, GraphFactors/GraphRank truth audit; L-LONG (T36/T37 reconstruction); O-R1-PB.
5. **RV-PD-06–09 remainder.** Regenerate id-matrix / decl↔ID / import graph on one snapshot; independent checksum and archive completeness report.

## 6. Gate

| gate item | state |
|---|---|
| RV-PD-01 | resolved |
| RV-PD-02 | partial (ChainFactor, EdgePackets, Dual done; rest open) |
| RV-PD-03/04/05 | open |
| RV-PD-06–09 | universe flaw resolved; one-snapshot regeneration open |
| 33/33 elaborate | yes at 9d4f5ce and 9573337 |
| corpus preserved; frozen theory unchanged | yes |
| E1/E2/E3/O-REUSE/O-GRAPH closed on evidence | **no** (E3 re-opened, O-REUSE open) |

**Status: OPEN.**
