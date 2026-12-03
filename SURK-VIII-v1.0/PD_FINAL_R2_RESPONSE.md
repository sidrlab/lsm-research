# PD-FINAL-R2 response (SURK-VIII 0.5 design, after the R1 verdict PARTIAL PASS)

**Status: OPEN.** RV-R1-01 and RV-R1-02 are closed, and Priority I is closed except for one item. Priorities II–IV are partly delivered. The open items are listed in §7. Proofs below are design arguments (paper proofs). `Admitted` is never treated as a proof. Wherever a non-derivability claim depends on a model of CIC, it is labelled **cited meta-argument** and is not counted as an established result.

Control data:
- base HEAD 92c5b28;
- frozen author theory 590bb0a9;
- protected corpus e50316ac (801 proofs / 81 modules / 8 libraries / 102 paths);
- R05 review 4e4b321.

The final snapshot and its CI evidence are in §6.

## 1. RV-R1-01 — CostIndependent and the limits of necessity (T39)

**Correction.** R1 cited C33 as the witness that `CostIndependent` is necessary. That was wrong. `PriorityModels.C33` and `CostModels.value33` *satisfy* CostIndependent (`out33` ignores d). What C33 refutes is the compression of the spend set to one scalar maximum: the world–spend correlation must be kept, and the two C33 sets also have different ℓ. The R1 sentence "each conjunct is necessary" is withdrawn and has been corrected in R1_RESPONSE, ASSUMPTION_AUDIT, REVIEW_PACKAGE §T39 and CONTRACTS §4.

**Countermodel** (`CostModels.R2_cost_dependent_breaks_ell`; built from `outD nextD acceptD admD valueD`):
- `out` pays 5 if d=0 and 0 otherwise;
- admissibility depends only on the support, so it is ℓ-invariant;
- Goal is s=true, so it is public;
- IEA = [(false,2)] and IEB = [(false,0);(false,2)] have the same ℓ = (false↦2);
- J₁ gives Some 2 for IEA and Some 5 for IEB.

Hand check for IEB: update = [(false,0+5);(false,2+0)], terminal max = 5. Exact signature:

```
Theorem R2_cost_dependent_breaks_ell :
 ~(forall s w d d' a,outD s w d a=outD s w d' a) /\
 (forall s I I' a,(forall w,ell_nat I w=ell_nat I' w)->(admD s I a<->admD s I' a)) /\
 (forall s I I',goalR s I<->goalR s I') /\
 (forall w,ell_nat IEA w=ell_nat IEB w) /\
 valueD 1 false IEA=Some 2 /\ valueD 1 false IEB=Some 5.
```

**Limits of necessity, clause by clause** (CompressionOK = CostIndependent ∧ adm-invariance ∧ Goal-invariance):

| clause | without it, do the other two suffice? | is it necessary for ℓ-sufficiency of J? |
|---|---|---|
| CostIndependent | no: `R2_cost_dependent_breaks_ell` | **no**: `R2_cost_dependence_not_necessary`. `outN` pays the current spend (it depends on d), so each update doubles the spend; ℓ maps to 2ℓ and J still factors through ℓ |
| admissibility invariance | no: `R05_02_accept_necessary` (R1) | **no**: `R2_admissibility_not_necessary`. A duplicate action is admitted only under goalE, so admissibility is not ℓ-invariant, yet the minimum never changes |
| Goal invariance | no: `CE05_E_value` | **yes**: `CostGame.T39_goal_clause_necessary`. At n=0, J returns `Some terminal` iff Goal holds |

No global necessity claim is made. CompressionOK is a sufficient condition whose three clauses are pairwise independent. Of the three, only the Goal clause is also necessary.

## 2. RV-R1-02 — universe entailment and environments

- `tools/universe-graph.mjs`: for `=`, `entails` requires two opposite non-strict paths. In R1, one direction alone returned true before the two-way check.
- Regression tests (`tools/universe-graph.test.mjs`, 7/7, also run in CI): ≤, <, =, transitivity, missing reverse path, strict cycle.
- R1 classifications were re-run with the fixed code and are unchanged. All row constraints are ≤ (248) or < (7); none is `=`.
- **Reference vs target environment.** The workflow now elaborates the PD-47 drafts (7a9ad8d) in universes-only mode. Removed constraints are judged in the CUR graph and added ones in the REF graph.
  - The first two attempts failed in the reference step. Cause: the runner user cannot write into the root-owned `signatures/` directory. The outputs now go to the artifact root.
  - First cross-environment result (3610c52, run 47002164952): REF 5397 edges, CUR 5398. Classes: GENERALIZED_STRICT 62, EQUIVALENT_BY_ENTAILMENT 5, hidden strengthening 0. These match the single-graph R1 classes.
  - `graph_diff` on shared levels: 6 CUR edges are not entailed in REF and 4 REF edges are not entailed in CUR. Every one has a draft-module level on its left side (EdgePackets.Packet, ModelBridges Finite23/26, FiniteSupport.Chains). No Stdlib/protected-only edge differs.

## 3. Priority I

### 3.1 R-B2 (Section-captured premises) — closed

- GraphFactors `Section Finite`: deleted `vs_nd es_nd es_all M_nd oriented pair_valid nondead local_stable local_saturated`. They duplicated fields of `FiniteStructure` / `LocalStructure`, and no statement or body referenced them by name.
- `vs_all` stays: it is the finite cover passed to `conn_dec`, i.e. computational data.
- GraphRank: deleted `vertices_nd`. All 12 theorems already bind `(nd:NoDup vertices)`. `connected_dec` takes its own `dec/enum/cover`.
- Call sites: 432 positional arguments removed from 70 `@GF.` applications in ModelBridges, and `component_enum_nd` from the two `GR.rank`/`GR.forest` calls in GF. The model lemmas `vs_nd23 … sat_one26` remain as facts about C23/C26.
- **Machine check** (23bc526, run 47001393180: elaboration PASS; `evidence/r2/premise_deletion_ed1ceaf_23bc526.txt`, script `evidence/r2/premise_deletion_check.py`):
  - 214 signatures changed (GF 155, GR 19, ModelBridges 40);
  - **214/214** are exactly the old type with the deleted binders (in Section order) or positional arguments removed;
  - 0 other changes, 0 declarations added or removed;
  - universe audit hidden strengthening 0.
- **Truth audit of the strengthened statements.** These are now stronger because premises were removed. Each is true without the deleted hypotheses:
  - `conn_dec`: bounded search over a cover; no NoDup needed.
  - `repr_exact`: repr picks the first element of vs connected to the argument; equal connectivity classes give equal first elements.
  - `comp_idempotent`, `quotient_idempotent`, `component_section`, `qmap_*`, `qdec`, `component_dec`: decidable UIP from eqV.
  - `component_enum_*` and `qenum_*`: `nodup` output plus the cover.
  - `T33_component_rank_bridge`, `T32_component_forest_bridge`: component_map is a bijection between base components and its image; representatives are compared by class.
  - `weight_pull_*`: pull the potential back along the quotient.
  - `edge_at`: structural nth.
  - `vi_ring`, `partition_eqdec`, `certificate_availability`: definitional unfolding.
  - `between_commutes`, `betweenB_commutes`, `relative_chain_maps`: coarseness gives quotient Y∘quotient X = quotient Y. Mask equality is componentwise, since `Mask` is an iterated product.
  - `translate_trace_public`: induction.
  - `family_exact_generated`: single-generator paths change one coordinate at a time, so `family_sat [p]` for p∈M gives `family_sat X`.
  - `relative_contract_generated` / `relative_certified_generated`: every conjunct is derived from `full_contract X`, `full_contract Y` and `coarser X Y` alone. The proof sketch in the file uses none of the deleted hypotheses. Residual: a conjunct-by-conjunct written proof (22 conjuncts) is part of E3 (§7).

### 3.2 O-R1-PB — closed (`EdgePackets.T38_packet_basis` now takes `lem`)

Instance: E=bool, X=K², Y=Z=K¹, col true=(a,0), col false=(1−a,0), d=π₁, Vmap=0, S=available=[true;false].
- A S = K×0 (it contains (1,0)), so d is injective on A S.
- C S = span[a;1−a] = K = B, so `exact_packet S` holds for every a.
- A basis of B taken from {a,1−a} is [a] or [1−a]; the pair is dependent. A spanning singleton is invertible.
- Hence the premise-free statement implies ∀a:F K, a≠0 ∨ 1−a≠0 for every Field. Here `≠` is denial: the `Field` record has no apartness, and its `fmi` inverts exactly the a with ¬a=0.

**Cited meta-argument:** in the effective topos, ∇ℚ satisfies the Field record: all operations are tracked and equality is ¬¬-stable. Its elements share all realizers, so a realizer of the disjunction picks one side uniformly, which fails at a=0 or at a=1 (Hyland 1982 uniformity; soundness of CIC in realizability models: Hyland–Pitts 1989, Streicher 1991).

Classically the statement is true: extract a basis; then A T = A S because d is injective on A S. The binder `(lem:forall P:Prop,P\/~P)` follows the convention of `T38_packet_exists`.

### 3.3 Independent re-check of the T38_packet_exists reduction

Instance K¹, available=[e], col e=1, d=(a·), Vmap=0.
- `aligned` holds because Vmap=0.
- C available = span[a] = image d = B for every a.
- `allowed` sublists are [] and [e]. [] is exact iff a=0. [e] is exact iff ∀x, ax=0→x=0; taking x=1 forces ¬a=0.
- So ⇐ implies ∀a, a=0 ∨ ¬a=0. **Confirmed.**

The R1 non-derivability argument (reals in a PER model) is valid. It is now restated through the simpler ∇ℚ instance above, and remains a **cited meta-argument**. The premise-free necessity part `T38_packet_exists_necessary` stays premise-free.

### 3.4 O-R1-UC — closed with a minimal premise (`Dual`)

The conclusions ∃f:V Z→F K cannot be obtained from `LocalEM` + `finite_dim`. **Cited meta-argument:** CIC with Prop read as ¬¬-closed truth values in the effective topos satisfies LocalEM. Maps from the uniform space ∇ℚ (over K=ℚ) into ℚ are constant, so `dual_separation` with R=all, S=only0, x=1 fails.

New binder `coordinate_system Z`: a basis L with linear dual functionals cf, cfᵢ(Lⱼ)=δᵢⱼ, Prop-level existence. **Minimality (paper proof):** under LocalEM and finite_dim Z, the schema "dual_separation for all R,S,x" holds iff `coordinate_system Z`.
- (⇒) separate Lᵢ from the span of the other basis vectors, for each i, by finite induction.
- (⇐) every x equals Σ cfᵢ(x)Lᵢ; solve the finite linear system for f = Σ cᵢcfᵢ (EM).

Unique choice implies coordinate_system but not conversely. Concrete carriers such as C17's E17→F K discharge it with evaluation functionals, so instances need no choice principle.

Where the binder is placed:
- `dual_separation`: Z;
- `T20_pull_injective`, `T20_descent`: Y (separation or extension in Y);
- `T20_all_descend`, `T20_dual_iso`: X and Y. The (⇒) direction of all_descend separates in X.

Classical content is unchanged: the binder holds in set semantics.

**Machine check** (910876d, runs 47004007139 / 47004007154, both success; `evidence/r2/binder_swap_3610c52_910876d.txt`): in all 5 changed signatures, the old type with `Dual.UniqueChoiceOn (V K Z) (F K)` replaced by `@Dual.coordinate_system K Z` equals the new type exactly (5/5). There are no other signature changes, apart from the added declarations of eae7f4d.

### 3.5 R-A1 (T15 classical context) — closed

- `T15_F` and `T15_finite_image`: the informative `D0:DecProp` is replaced by Prop-level EM. This is a strict generalization, since DecProp → EM.
  - (⇒) of T15_F is premise-free.
  - (⇐) builds the table over the 2ⁿ words by finite induction, using EM on "the word is realized" and the default `code 0` otherwise.
  - finite_image: a separating depth exists by classical ¬∀→∃¬; then finite table induction.
- **Some classical premise is necessary.** Take W={b:bool | P_b} with ¬(P_true∧P_false), constant observation, U=bool, code i = (i=0), Good w u := u=proj₁w. The premise holds with n=0, and Sel F yields ¬P_true ∨ ¬P_false. So the premise-free form implies De Morgan, i.e. WLEM, which is not intuitionistically derivable.
- `D0` remains where a Type-level selector over W or ℕ is built: D, C, S, chain (C→S needs h:ℕ→Table without countable choice), compact, countable.

### 3.6 R-A3 (T38 dimension equalities) — closed, no change needed

`T38_defects` is constructively provable from the supplied witnesses:
- **Dimension uniqueness:** an independent list in the span of a shorter list gives False. The goal is negative, so ¬¬-decidability of the finitely many matrix entries suffices to run elimination.
- **dm + c = a:** `lost` basis plus preimages of the C basis form a basis of A, using injectivity of d on a complement.
- dp = b − c: from Z′/old_image ≅ B/C.
- β′+dm = β+dp: rank–nullity of E|Z.

Truncated subtraction is faithful because c ≤ a (C = d(A)) and c ≤ b (`C_in_B`, which needs commute). The ambient `finite_dim` premises are over-premised given the has_dim witnesses; they are kept as the R05-01 profile. The cardinal fallacy of CE05-D cannot even be stated, because `has_dim` requires a finite basis list.

### 3.7 Edge-ID decidability; Prop/Type and extraction

- `edge_index` (a Type-level index with section/retraction) yields decidable equality on E by comparing indices. Conversely, `eqE` plus `FiniteStructure` yields `edge_index` by search. So `eqE` is exactly the Type-level edge enumeration.
- It is **not derivable** from the Prop record: E=∇2 with es=[x;y] satisfies NoDup and coverage, yet has no decidable equality (cited meta-argument, uniformity).
- `eqE` is therefore kept explicit in the T35 theorems and in edge_index/coeff_unindex. It is free in the canonical profile E = Fin n (PD47_SEMANTIC_AUDIT).
- **Extraction:** only Type-level definitions compute. Prop records (FiniteStructure, LocalStructure, has_dim, finite_dim, coordinate_system) carry no data. The admitted Type-level definitions `conn_dec`, `connected_dec`, `component_dec`, `qdec`, `profile_eq_dec`, `edge_at`, `edge_index`, `eq4`, `node_dec` block extraction until proved. Each is decidable from explicit data (eqV, eqE, finite covers), and none needs a Prop→Type elimination.

## 4. Priority II — O-REUSE content contracts (IV–VII, GSF)

| VIII use | protected statement (exact) | carriers / maps / adapters | premises | meaning | constructive | route |
|---|---|---|---|---|---|---|
| ExactDynamics.T38_relation (IV: structural factorization) | `SURKIV.Factor.tuple_exact_factor (R : list X -> Prop) : (forall xs ys, Forall2 (kernel q) xs ys -> (R xs <-> R ys)) <-> exists S : list Q -> Prop, forall xs, R xs <-> S (map q xs)` (Section Relations, `{X Q}(q:X->Q)`) | X:=S, Q:=T, q:=f; adapter `SURKIV.Factor.tuple_kernel : Forall2 (kernel q) xs ys <-> map q xs = map q ys` rewrites `saturated` | none | identical after the rewrite | Qed, no axioms | **formal instantiation**. `T38_relation_unique` (needs `cover`) is not in IV and is a short independent proof |
| GraphFactors.family_exact_generated | the same IV theorem with q := quotient X, after `family_sat X` | IV gives the (⇐) of conjunct 1; generation from single generators is VIII-specific | `allowed X`, ∀p∈M family_sat [p] | IV covers only fixed-q exactness | constructive | partial reuse plus an independent path lemma |
| Core.T06 (V: future observations) | `SURKV.Futures.family_joint_queries B D : (matches B D /\ matches D B) <-> forall H, (forall v w, agrees v w -> H w -> H v) -> same (image t (upd B H)) (image t (upd D H))` (`{W T I}{R:I->Type}(t)(r)(visible)`) | I:=unit, R _:=R, r _:=r, visible:=True. `matches` both ways ↔ equal joint images. H:Pred R ↦ H∘r (always agrees-invariant); invariant H ↦ (x ↦ ∃w, r w=x ∧ H w). `image t (upd B (H∘r))` = cond_image B H. Epistemic.same and Core.same are both ∀w, B w↔D w | none | identical | Qed | instantiation is possible; **independent proof preferred** (3 lines, per the file comment), because the adapters are longer than the proof |
| GraphFactors vi_* (VI: cycle classes) | `SURKVI.Forest.scan`, `beta vs E := length (chords (scan vs E))`, `cycle_dimension_count vs E : NoDup vs -> endpoints_in vs E -> beta vs E = length E + length (roots (scan vs E)) - length vs`, `same_component : root (scan vertices E) x = root (scan vertices E) y <-> linked E x y`, `scan_counts` (Context `{I V}(veq)(src dst)`) | I:=E, V:=V, veq:=eqV, src/dst := f∘fst/snd∘ends (f = quotient X or id); vertices := `nodup eqV (map (quotient X) vs)`. Adapter: `linked es x y ↔ connected (map ends es) x y` (induction) | NoDup vertices (by `nodup`); endpoints_in (from vs_all) | β = cycle rank; `vi_beta_change` = cycle_dimension_count on both graphs + GF.vertex_count + GF.component_count (truncation is safe since E + roots ≥ vs) | Qed; scan is computable | **formal transfer** through the stated adapter |
| GraphFactors vi_chart / weight classes (VI: duality) | `SURKVI.Coordinates.chart_class E s F G : spans src dst E s -> (congruent E F G <-> forall e, In e (chords s) -> chart (trees s) F e = chart (trees s) G e)`; `chart_onto … NoDup E -> …` (Context ring `alg : ring_theory zero one plus times minus opp eq`) | K:=F K, ring from `vi_ring` (vi_minus = fadd·fneg); s := vi_scan. Bridge needed: GF.weight_eq f ↔ vi_congruent f (`retained_weight_iso`) | spans (scan_spans); NoDup es (fs_edges_nodup) for chart_onto | weight classes ≅ functions on chords | chart is computed in Type, no choice | **formal transfer**. Also discharges Dual's `coordinate_system` on graph carriers (§3.4) |
| Choice T15/T16/T29 (VII: expressiveness) | `Obs`, `Pred`, `pref`, `prefix_word`, `eqs`, `FiniteQ/LocalQ/StableQ/DetQ`, `ClosedQ`, `Compact` used verbatim; `SURKVII.Levels.t01_chain`, `t02_compact : DecProp -> Compact a whole -> forall P, LocalQ a P <-> FiniteQ a P`, `t02_countable`, `t02_finite_image : DecProp -> (exists xs, …) -> forall P, DetQ a P -> FiniteQ a P` | definitional identity of carriers. VII results are about Prop-valued P; VIII selectors are U-valued functions | VII needs DecProp | T16_indicators is a direct use (each robust-action predicate is at level l) | VII Qed under DecProp | **independent formalization preferred** for T15_*. Lifting from bool-valued indicators to U-valued selectors needs eq-dec on U or DecProp, while T15_F and T15_finite_image now need only EM (§3.5). The VII proofs (`compact_local_table`, `least_nat`) are the proof templates |
| Core.T01_graph (GSF) | `GSF.Observation.T03_graph : respects_kernel <-> forall y, exists! z, graph y z` (`{X Y Z}(I:X->Y)(P:X->Z)`, `image := {y | exists x, I x = y}`) | X := sig B, I := o∘proj1_sig, P := t∘proj1_sig. image ↔ `realized B o` by repackaging (∃x:sig B, o x=y) ↔ (∃w, B w ∧ o w=y); no proof irrelevance | none | respects_kernel ↔ determined; graph ↔ factor_graph | Qed | **formal instantiation** with two sigma adapters |

Not borrowed, with reasons:
- `SURKIV`/`SURKV` comment-only imports elsewhere remain DOC_ONLY.
- A-T16 (VII-C03) is a protected, already-formal result. No VIII statement depends on it, so restating it would duplicate it.

## 5. Priority III — bridges and missing consequences

- **O-D1 (LinearAccess ↔ AccessRegression.Public).** Public is the cost- and certificate-free, bit-granular projection of LinearAccess.
  - Maps: World := {v | valid n v}, Query := row, answer q v := dot q v. `access sigs q := In q (A (state_of sigs))`, where state_of folds `phi` over *completed blocks*. `target` := next bit of `signature (state_of sigs) v`.
  - Under `Sound` ∧ `CompleteLinear`, the LinearAccess guard Accept is equivalent to Public's semantic guard `common_code`. Over F₂, a linear functional is determined by readings iff it lies in their span (decidable).
  - Mismatches that block a literal instance:
    - (i) granularity: Public mounts one bit, LinearAccess a block; `completed k` must count blocks;
    - (ii) the certificate and cost layer is absent in Public;
    - (iii) `at_mount` bookkeeping.
  - Status: contract fixed, **not an instantiation** (OPEN).
- **C28 as an instance of LinearAccess**, per fixed horizon k:
  - Independent profile: n = 2ᵏ−1 coordinates (nodes of depth < k); rows s = [e_node], offset = [false]; access s = map e (installed ∪ {node}); phi = child by the read bit; Accept = C28 accept (`accept_sound`).
  - Dependent profile θ_[0]=θ_root: eliminate the coordinate, so row([false]) = row([]). The linear dependency explains `C28_dependent` (k−1 reads if θ_root=false) as the T37 rank bound.
  - CutAfterFirst: access restricted to the root row.
  - No instance for ∃π∀k (R05-06, CE05-C).
  - Status: carrier and premise compatibility checked on paper; Rocq instance OPEN.
- **O-D2 (C17 ↔ Dual.T20 / ChainFactor).**
  - X := E17→F K, Y := Q17→F K, g := push17 (Hom), P := z17, Q := quotient cycles.
  - `Pc`: kernels are closed. LocalEM: local. `coordinate_system X/Y`: evaluation functionals, so no choice is needed (this is why §3.4 uses the minimal premise). finite_dim: 6 and 5 edges.
  - C17 cycles are 1-dimensional and push is an iso on cycles, so onto_cycles ∧ inject_on hold. `T20_dual_iso` then gives "every cycle functional descends, and pullback is injective". This is the "all cycle classes" claim of `C17_weight`.
  - Status: compatible; instance declaration OPEN.
- **O-D3 (CE05-D ↔ T38_iso_iff).**
  - Space admits infinite-dimensional carriers (⊕ℕK as a type). Eonto and commute hold for the graph quotient.
  - ker(E|Z) = Z∩A = `lost` ≠ 0, so `T38_iso_iff` yields ¬cycle_iso, consistent with CE05-D.
  - `T38_defects` cannot be instantiated: there is no has_dim witness of an infinite A. So the R05-01 fallacy is excluded by typing.
  - Status: compatible; instance OPEN (it needs the concrete CE05-D graph).
- **L-GRAPH.**
  - (a) Collective H is generator-local for saturation (paper proof): pushB X D = pushB X D′ is the equivalence closure of single-generator image equalities. Go D → D∪D′ → D′, adding or removing one element at a time along single-pair paths. Conversely, X-saturation implies [p]-saturation because [p] is finer. So H is saturated for X iff it is saturated for every [p], p∈X.
  - (b) Public-code change: `relative_certified_prefix_lift` needs translator exactness at every prefix. Counterexample to "endpoints suffice": acceptT is an arbitrary family in X; take acceptT Y_mid := False with exact translators at the endpoints.
  - (c) Still open: H that is not image-saturated (beyond the graph contract); T32/T35 under changed codes.
- **Missing consequences:**

| gap | declaration | status |
|---|---|---|
| A-T21 | `Games.T21_win_transfer`: finite profiles on both sides plus the T21_buchi_iter exactness give W1 s ↔ W2(q s). The proof stabilizes both sides at L = max\|ssᵢ\|; it needs neither onto states nor injective actions. Hence `T21_horizon` is over-premised (it carries onto_states and inject_actions, the author's bijection profile; harmless). The elaborated type also carries the Transfer Section variables `G1 G2`, which R1/R2 use. They are unconstrained parameters, not hypotheses. Stabilization uses the decisions in FiniteGameProfile | added; CI PASS (eae7f4d) |
| A-T34 | `Games.T34_optimal_price`: with ReachProfile, eqX and monotone budget, ∃b₀ such that (win34 s ↔ b₀ ≤ budget s) at node x | added |
| A-T29 | `Choice.T29_noncompact`: on streams with a 1, "first 1 at even position" is LocalQ, ¬FiniteQ, and the world set is ¬Compact | added |
| C21 | `Models.C21_price_k2`: exact k=2 price 10 = 2(4·1+1); an instance of T31_budget_nat (n=4, side condition 10>8) | added |
| C17 | `ModelBridges.C17_T21_instance` already exists (Block D). Premises = C17_phase conjuncts 1/3/5, with g = id on unit | present (audit text was stale) |
| A-T16 | DOC_ONLY; justified in §4 | unchanged |
| A-T20 | `Dual.T20_restricted_reflection`: for a family L of functionals containing 0 and closed under pointwise difference, (L∩ker φ* = 0 on Q) ↔ (φ* reflects equality on L). The author states (→); (←) holds too, so the condition is exact. Constructive; no closedness, linearity, maps P→Q or LocalEM. Pointwise closure is used because mod-Q closure would need the maps:P→Q premise removed in Block B | added |
| A-T22 | `Strategic.T22_minbad_arity`: a minimal bad initial group has size ≤ \|us\|^nodes k = \|P_k\| (private-witness injection into trees k; needs eqW only). `Strategic.T22_strategy_cover`: under individual viability, least colouring = least tree cover of B (χ(H_k)); needs decH/decG, so that R k is decidable for finite descent. Stated on R/area directly, no import edge. The max(1, #maximal areas) refinement is not declared | added |
| A-T26 | `Layers.T26_cells`: full benchmark, finite Ω gives k + c₀ ≤ \|Ω\| for every strict ltK chain. Over a finite image all four levels coincide with DetQ, ltK is strict partition refinement, and cells increase. `full` is necessary: Ω={0,1,2}, P={{0},{1}}, m0={0,1}\|{2} ≺ m1={0}\|{1,2} ≺ m2 discrete gives k + c₀ = 4 > 3. Placed before `decKnow` in the Section, so no Type-level decision premise is added. The classical binder is plausibly eliminable (decidable goal), but this is not claimed | added |

## 6. Machine evidence (snapshot)

| commit | content | runs (diag / verify) | result |
|---|---|---|---|
| ed1ceaf | RV-R1-01 models, RV-R1-02 tool fix | 46999686658 / 46999686784 | elaboration PASS (1881 constants); ref step failed (permissions) |
| 23bc526 | R-B2 | 47001393180 / 47001393066 | elaboration PASS; 214/214 premise deletions exact |
| 3610c52 | O-R1-PB, O-R1-UC (first form), R-A1, ref fix | 47002164952 / 47002164973 | PASS incl. REF graph (5397 edges); hidden 0 |
| eae7f4d | A-T21, A-T34, A-T29, C21 | 47003124876 / 47003124914 | PASS; 1886 constants; hidden 0 |
| 910876d | coordinate_system; RV-R1-01 doc corrections; regenerated import graph / id-matrix / inventory | 47004007139 / 47004007154 | PASS; binder swap 5/5 exact (`evidence/r2/binder_swap_3610c52_910876d.txt`) |
| **916e29a** | A-T20, A-T22, A-T26 | **47005128374 / 47005128491** | **PASS; final draft snapshot** |

### 6a. Final snapshot (draft content of 916e29a; commit-back 0298fa3)

- **Elaboration:**
  - 1892 constants: ADMITTED 726 / DEPENDENT 294 / CLOSED 872;
  - failures [];
  - 910876d→916e29a: 6 added, 0 removed, 0 changed.
- **Universe audit** (`evidence/ci/916e29a/universe-audit.json`):
  - classes TYPE_CHANGED 292, EQUIV_POS 47, EQUIV_ENT 5, GEN_STRICT 62, INSTANCE_ARITY 1;
  - hidden strengthening 0;
  - census poly 586 / mono 1306, constraints 365, mono with draft levels 0;
  - REF graph 5397 edges.
  - GEN_STRICT is type-text based. It did not grow with the R-A1 generalization (DecProp→EM), which shows up as TYPE_CHANGED.
- **Section-variable parameters:** the new declarations carry unconstrained Section-variable parameters (`G1 G2` in T21_win_transfer; `mechanism step J preserved` in T26_cells). These are parameters, not hypotheses.
- **Regenerated from this snapshot:**
  - `evidence/id-matrix.{json,md}` and `evidence/id-review-package.md`: 77/77 located, 77 with named declarations, C2 fail none. The stale T11 C2 FAIL of the 710e2f4 matrix is gone;
  - `diagnostics/inventory/*`;
  - `evidence/draft-import-graph.json`: acyclic. It adds the C31Graph→ChainFactor edge, which had been missing since 5f8aa07. Kernel-bypass tokens are only `Hypothesis` vs_all / vertices_all; no Axiom/Parameter/admit.
- **Protected corpus:** no file outside SURK-VIII changed in R2 except the workflow, the diagnostic script and HANDOFF. No protected `.v` file changed since e50316ac; frozen theory files are unchanged since 590bb0a9; the verify run passed.
- **Digests:** `evidence/ci/916e29a/digests.txt` (artifact API sha256 for cur-diag 15672230880 and cur-ver 15672126050, plus the reference artifacts).

## 7. Open obligations (exact)

1. O-D1, C28-in-LinearAccess, O-D2, O-D3: Rocq instance declarations. The contracts are fixed in §5.
2. A-T20, A-T22, A-T26: declared and elaborated (916e29a). Written proofs are part of E3.
3. L-GRAPH (c); T32/T35 under changed codes.
4. E3:
   - written conjunct-level proofs for `relative_contract_generated` / `relative_certified_generated`;
   - T36/T37 reconstruction (L-LONG). Signature check done: T36 has no access loss, so CE05-A is outside its profile. T37_budget requires prefix_tight, which fails for CE05-A, consistent with R05-06;
   - Hypergraph truth check (paper):
     - T14_private, T14_arity: the private witness of w is a tree/action good on E∖{w}; it is injective.
     - T14_strength: the private witnesses of v≠w are good at w and distinct, so \|E\|−1 ≤ good_count w. Profiles of distinct E-members differ at the private witness, which gives NoDup and the profile_count bound.
     - T14_sharp, T14_countable_failure: direct.
     - T14_compact: true. `inhabitedU` is over-premised: if U is empty, take L=[].
     - T14_realize: with an empty edge both sides are false.
     - T14_realize_edges: minimal dependent ⇔ an edge, using the antichain and NoDup edges.
     No defect found.
   - GraphRank truth check (paper; 12 theorems + rank_add), no defect found:
     - T33_exchange / maximal / extension / prefix: graphic-matroid augmentation and hereditary property.
     - T33_greatest: (⇒) every non-loop [e] is a forest, so it lies in the greatest A, and a sublist of a forest is a forest. (⇐) a forest has no loops.
     - T33_greedy / greedy_unique (ℕ) and T33_ordered_positive / ordered_unique: Gale optimality, i.e. the i-th largest weight of any forest is ≤ the i-th greedy weight. Sum via `wl_mono`. Equal sum with strictly positive weights gives maximality and termwise equality (`wl_strict_translate`, antisymmetry); injective weights give equal sets.
     - T33_signed / ordered_signed: totality gives ¬(0<w) ⇒ w≤0, so deleting nonpositive edges does not lower the sum. Then the positive case applies to the filtered (still descending, NoDup) stock.
     - `rank_add` is over-premised in `nd`: `reps` counts classes even with duplicate vertices, and `length vertices` cancels.
5. One-snapshot regeneration of id-matrix, decl↔ID inventory and import graph.
6. Author decisions: R05-05 (FOUNDATIONS frozen); acceptance of the local binders `lem` (T38_packet_basis) and `coordinate_system` (Dual).
