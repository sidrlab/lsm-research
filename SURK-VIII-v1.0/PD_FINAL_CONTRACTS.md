# PD-FINAL — premise minimization and unified contract check (Blocks B, D)

Status: **DESIGN AUDIT, OPEN.** The frozen theory 590bb0a9 is unchanged, no
declaration is registered as proved, and no global axiom is added. Each
statement below names either its machine evidence (CI run and signature
table) or its paper proof in this file. Elaboration success is typing
evidence only.

Companion files:
- `PD_FINAL_SEMANTIC_AUDIT.md` (Block A, the 77 identifiers);
- `PD_FINAL_MACHINE_EVIDENCE.md` (Blocks C, E);
- `evidence/BLOCK_B_PREMISES.md` (raw Block B data: method, hand-verified lemma list, E-B1 diff reconciliation).

## 0. Reproduction

| item | command / source |
|---|---|
| binder minimization | `node tools/binder-audit.mjs` (v2) on `drafts/*.v.in`; result 223 → 163 Section binders in 9 templates (BLOCK_B §3) |
| semantic diff of the minimization | `evidence/ci/5731f92/ci-evidence.json` key `diff["ref:cur"]`: 77 semantic changes, all in the 9 edited templates (BLOCK_B §6 E-B1) |
| instance links (K7) | `evidence/draft-import-graph.json` + qualified-constant scan of `evidence/ci/<sha>/signatures.tsv.gz` (procedure in §2.1) |
| new instance declarations | `C31Graph.C31_T38_composition_instance`, `ModelBridges.C17_T21_instance`, `EarlyModels.T11_separations`; elaborated by the CI run on the commit that adds them |

## 1. Block B — formal premises

### 1.1 The eight component classes

Every explicit premise record or Section hypothesis of the templates falls in
exactly one class. A theorem uses a class only through the listed carriers.
No record mixes classes, except `OperationalProfile`, which bundles dynamic
and certificate data because the author's full contract is stated jointly
(FOUNDATIONS T32).

| class | carriers / premise records (template) | author source |
|---|---|---|
| structural | `FiniteStructure`, `LocalStructure` (GraphFactors); `FiniteProfile` (Hypergraph, Type-level); `ChainGraph` (ChainFactor) | T13/T14, T32, T38 |
| algebraic | `Field`, `Space`, `Hom` (Linear); `WeightLaws` (GraphRank); `Cost`, `dec_order` (Cost) | T20, T33, T38, T39 |
| topological | `Compact`, `LocalQ`, `StableQ` (SURK-VII Semantics, via Choice/ModelBridges) | T15, T16, T29 |
| epistemic | `Cell`, `common`, `det_on`, kernels and realized images (Core, EarlyModels); `Frame` public histories (LinearAccess, AccessRegression, C28Operational) | T01–T05, T37 |
| dynamic | `N_exact`, `H_exact`, `G_exact` (Games.Transfer); `commute`, `Eonto` (ChainFactor); `rel_stable`, `local_stable` (GraphChainBridge) | T18, T21, T38 |
| game | `R1/R2`, `outer/inner`, `buchi_win`, `FiniteGameProfile` (Games); `solves` adaptive trees (Synthesis) | T17, T18, T30, T34 |
| resource | `PositivePrice`, `budget`, `schedule_ok`, `install_cost` (LinearAccess, Synthesis, SequentialSynthesis); `CostIndependent`, `CompressionOK` (CostGame) | T31, T36, T37, T39 |
| certificate | `Accept`, `Sound`, `CompleteLinear` (LinearAccess); `translator_exact`, `relative_contract` (GraphFactors); `decA` (Core) | T03 certified, T35, T37 |

### 1.2 What was minimized (machine-checked)

- **Templates edited.** Nine templates, with 223 → 163 Section binders.
- **Threading.** Premises that a statement's truth needs are threaded into exactly that statement.
- **Verification.** Each of the 76 strengthened Admitted signatures was hand-verified to remain true (BLOCK_B §3). The machine diff confirms that only these changed (E-B1 CLOSED, runs 46897590647 / 46898563450 / 46899095567).
- **Not minimized.** GraphFactors and GraphRank (R-B2). Rocq abstracts an `Admitted` declaration over *all* Section variables, so deleting source-unused hypotheses changes 98 signatures and about 60 positional call sites. The current signatures are over-premised, never under-premised.

### 1.3 Focus items

**(a) Constructive distinguishability of edge identifiers.**
- *Statement.* `T32_full_local` / `T35_full_*` take `eqE : ∀ e f, {e=f}+{e≠f}`.
- *Minimality.* `rL` counts merged components through `conn_dec`, so it is not computable without deciding edge identity. Classically every type has decidable equality, so eqE is an explicit constructive refinement, not a strengthening.
- *Equivalence with the author's notion.* For a finite edge list `es` with `NoDup es` and `∀e, In e es`, eqE is equivalent to indexing by `Fin.t |es|`. (⇒) `index_of` via eqE. (⇐) Fin equality is decidable, and the index map is injective by NoDup.
- *Consequence.* The author's "immutable edge identifiers" are exactly this premise (PD-44 §3). It is not added silently: it is a visible binder in every rank statement.

**(b) Prop/Type witness split.**
- *Type-level witnesses* where computation is claimed:
  - `FiniteProfile` (enumerations ndW/ndU/allU and decidable equalities are data);
  - T03 selectors (`pick` + `ext`, sig-typed);
  - `T28_C` (`CountChoice` explicit, because local translations are chosen per atom).
- *Prop-level* where only existence is claimed: `T08`/C06 (classical existence of a halting selector, with no computable selector).
- *Cross-check.* No Prop→Type elimination occurs in a statement. The kernel-bypass scan (`evidence/draft-import-graph.json`) finds no axiom, so a mis-split would surface as an elaboration error, not as a hidden assumption.

**(c) Finite indexed graphs.**
- *Records.* `FiniteStructure` (lists, NoDup, coverage, endpoints) carries all finiteness. `LocalStructure` adds the author's locality: stable and saturated at each component.
- *Shared base.* GraphRank works over the same lists (`vertices_nd`).
- *Finiteness in T38.* No finiteness premise enters the T38 isomorphism criterion (`T38_iso_iff` holds in arbitrary dimension). Finiteness enters only the dimension formulas (`T38_defects`, `finite_dim`), which is the author's R05-01 split.

**(d) GraphRank carrier.**
- *Carrier.* `GR.rank` is the size of a maximal forest over the component enumeration.
- *Bridge.* `GraphFactors.T33_component_rank_bridge` identifies it with `rL`. This is the only link between the two carriers, and it is stated, not assumed.

**(e) T33 weight contract.**
- *Contract.* `WeightLaws` (GraphRank:114) requires an ordered commutative monoid with strict translation invariance.
- *Necessity of strict translation.* The PD-45 max-monoid countermodel violates strict translation, and greedy uniqueness then fails. So `T33_ordered_unique` cannot drop it.
- *Variants.* The nat version needs no positivity, because zero weights cannot hurt a sum. The signed version stops at nonpositive weights.

**(f) T33 ↔ C23.**
- `ModelBridges.C23_generic_ordered_optima` takes the *same* `@VIII_GraphRank.WeightLaws` record (ModelBridges:690). C23 therefore instantiates the general weight contract formally, not by analogy.
- C23 refutes exactly the uniqueness of the compatible factor (4 distinct maximal kernels). It does not refute greedy optimality.

**(g) Minimality of T32 / T35 / T38.**
- **T32 = T35 on disjoint stocks.** With disjoint X, `disjoint_rank` gives rH X = |X|. So `T32_full_local` (full ⇔ rL X = |X|) is the T35 criterion (full ⇔ rH = rL) at that stock. There are no separate T32 premises beyond T35's.
- **T38_iso_iff takes exactly `Eonto` and `commute`, and each is necessary.** (Vonto was removed in Block B.) Paper proof by two countermodels over any field K:
  1. *Drop Eonto.* Take X1=X0=0, Y1=K, Y0=0, and d=d′=E=Vmap=0. Commute holds trivially. Then Z=0 and Z′=K, so old_image=E(Z)=0≠Z′ and cycle_iso fails. But lost=0 and B=C=0, so the right-hand side holds.
  2. *Drop commute.* Take X1=X0=Y1=Y0=K, d=d′=E=id and Vmap=0. Then d′(E1)=1≠0=Vmap(d1). Here Z=Z′=0 and cycle_iso holds. lost=0, but B=im d∩ker Vmap=K and C=d(ker E)=0, so B≠C and the right-hand side fails.

  Hence neither premise can be removed, and the signature is premise-minimal.
- **T38_defects.** This takes the finite-dimensionality premises (R05-01) plus Eonto/commute. The same two countermodels show that both are needed:
  1. In case 1 (no Eonto), a=b=c=0 but dp = dim Z′/E(Z) = 1 ≠ b−c.
  2. In case 2 (no commute), b=1 and c=0 but dp = dim Z′/E(Z) = 0 ≠ b−c.

  With both premises, dm+c=a is rank–nullity for d restricted to A=ker E, since C=d(A) and lost=ker(d⏐A). dp+c=b follows from C⊆B (`C_in_B`, which uses commute) and Z′/E(Z) ≅ B/C (`lift_total` uses Eonto, `T38_cokernel_graph`).

**(h) Relative certificate translation.**
- *Requirement.* `T35_full_certified` requires `translator_exact`, and `T35_full_prefix` requires `relative_contract` between *successive* prefixes.
- *Why endpoint translation is not enough* (PD-47 §4): a certificate translated only at the end of a chain may be valid while an intermediate representation admits no certificate. The author's T35(1) requires that each step "preserves the contract on the current representation".

**(i) Sequential factor composition.**
- `T38_comp_kernel` / `T38_comp_coker` / `T38_comp_iso` (ChainFactor, Section Composition) give, for any g₁, g₂:
  - dim ker(g₂g₁) = dim ker g₁ + dim(I₁∩ker g₂);
  - coker additivity with I₁+ker g₂;
  - composite iso ⇔ g₁ injective ∧ g₂ onto ∧ Z₁ = I₁ ⊕ ker g₂.
- These hold in arbitrary dimension for the iso statement, and with finite_dim for the dimension statements.
- C31 is now a formal instance (§2.2).

**(j) Atomic versus intermediate-viability composition.**
- *Two contracts.* An *atomic* packet (EdgePackets `T38_packet_*`, ExactDynamics) is judged on its composite map only. *Intermediate viability* (`T35_full_prefix`) requires every prefix to be full.
- *Separating example (C31).* The composite of the two C31 steps is exact (ker 0, coker 0). But step 1 alone has d₊=1 (`C31_first_defect`), so it is not a full prefix.
- *Consequences.* Atomic exactness does not imply intermediate viability. Conversely, intermediate viability with exact steps implies atomic exactness, by `T38_comp_iso` (each step iso ⇒ composite iso).
- The author's distinction (COUNTERMODELS C31: "точный пакет с промежуточным дефектом") is reproduced formally by `C31_T38_composition_instance`.

## 2. Block D — unified mathematical contracts

### 2.1 Method

For every special model in scope, three questions were asked:
1. Is it stated *on the carriers of* the general contract (K7 formal), or only on its own carriers with a paper correspondence (K7 paper)?
2. Do the equivalence criteria of the general contract hold in both directions on the model?
3. Does the model, or the general statement, hide a strengthening of locality, finiteness, decidability, information access or certificate completeness?

For (1), a model counts as **formal** iff its elaborated type mentions a constant of the general module, or its template imports that module and applies its declarations. This is checked against `evidence/draft-import-graph.json` and the qualified constants in `evidence/ci/710e2f4/signatures.tsv.gz`.

### 2.2 Instance table

| model | general contract | K7 | evidence / derivation |
|---|---|---|---|
| C17 | T21 (Games.Transfer) | **formal (new)** | `ModelBridges.C17_T21_instance`: R1/R2 at q=phase_map17, g=id, H=True, G=enabled, N=∃z.step. Its premises are conjuncts of `C17_phase`. |
| C17 | T20 (Dual) / T38 | paper | `C17` gives z17 ≅ K (1-dim), push iso on cycles, and nonzero class. `C17_weight` gives a weight pairing that factors through push. As a T38 instance: E=push17 is onto on cycles and lost=0 (injectivity conjunct), so cycle_iso holds. Formal link: obligation O-D2 (needs a `Space` instance of the E17→K functions, which is the C31 pattern below). |
| C23, C26 | T32/T35 (GraphFactors full contract), T33 (`WeightLaws`) | formal | `Actual23.profile23`, `Actual26.profile26` and `Finite2x.genXXX` / `op_general2x` / `C2x_generic_semantic_bridge` have GraphFactors constants in their elaborated types. `C23_generic_ordered_optima` uses `GR.WeightLaws`. |
| C27 | T36 (SequentialSynthesis) | formal | `C27_reference` is stated with `Q.wins`, `Q.hrank`, `Q.prefix_price` and `Q.budget` (LateModels:148–160). |
| C28 | T37 (LinearAccess) | paper | The operational grammar is in its own carriers (C28Operational: coordinate reads of tree contacts). Correspondence: n = number of nodes, rows s_i = e_{v_i}, A(s_i) = span of installed and current contacts, so W_i=e_{v_i}∈A_i⊆M_i (`prefix_feasible`) and r_k=k. install_cost = b+w+d+e gives budget ρ+k(α+b+w+d+e) = `T37_budget`. CutAfterFirst removes e_{v_2} from M⁻_2 = obstruction of `T37_ablation`. Formal link: obligation O-D1. |
| C29 | T37 two-stage | paper (numerical check done) | The model is an instance of `AccessRegression.Public`. Two-stage formula dim T + dim π_B T − dim π_B(T∩A), with A=span e₁, B=span e₂, W=0. Sum case T=span(e₁+e₂): 1+1−0=2 total, 1 early. Lost-bit case T=span e₁: 1+1−1=1 total, 1 early. Both equal `C29_sum_upper/lower` (2 reads, ≥1 before the first mount) and `C29_early_only` (1 read, at_mount=[1;1]). |
| C30 | T03 on a fixed contract (REFLEXIVE_TRANSITION §7, Γ_s) | formal (by definition) | `AccessRegression.common_code f p := ∀w consistent, target = p` is ⋂_{θ∈B}Γ_s(θ) on the exact posterior. `C30_exact`: the correct code ⇔ p=u. `C30_alternative` covers the property-of-structure case. |
| C31 | T38 sequential composition | **formal (new)** | `C31Graph.C31_T38_composition_instance`: Space instances K, K² (Leibniz equality, no funext); g₁ t=(t,0), g₂(t,u)=t; chart compatibility with the actual inclusion and push; defect dimensions (0,1)/(1,0); `direct_sum_mid g1c g2c`; g₁ injective, g₂ onto. With `T38_comp_iso` this yields `C31_composite_exact`. |
| C32, C33, CE05-E | T39 (CostGame J, update, ell) | formal | CostModels imports CostGame; the values are stated with `CG.J` and `CG.update`. C33 refutes compressing the spend set to a scalar max (the world–spend correlation must be kept). **R2 correction:** C33 satisfies CostIndependent, so it does not refute dropping it; that witness is `R2_cost_dependent_breaks_ell`. |
| CE05-A, CE05-C | T37 / AccessRegression.Public | formal (Public) | `Finite.CE05_A_*` and `Countable.CE05_C_*` are stated through `@run/@succeeds/@guaranteed` of `AccessRegression.Public`. |
| CE05-B | T37 minimal factor (RP05-02) | paper | ReviewModels: two incomparable rank-2 feasible factors, so there is no least one. `T37_minimal_factor` claims minimality of the annihilator of U_* among *signature-preserving* factors. This is not contradicted, because CE05-B concerns operational feasibility, a different order (RP05-02 RESEARCH-OPEN). |
| CE05-D | T38 iso criterion | paper | FiniteSupport: countable bases of A and C with a nonzero lost square cycle. By `T38_iso_iff` (no finiteness premise), lost≠0 implies not cycle_iso, which is consistent. Formal link: obligation O-D3 (the C31 pattern on finite-support chains). |

### 2.3 Both directions of the equivalence criteria

| criterion | ⇒ | ⇐ | where |
|---|---|---|---|
| T20 descent ⇔ onto cycles ∧ injective on P | stated | stated | `T20_dual_iso` (under LocalEM, finite_dim: explicit, author-classical) |
| T21 R1 k s ⇔ R2 k (q s) | stated | stated | `T21_horizon`; C17 instance |
| T32 full ⇔ rL X = \|X\| | stated | stated | `T32_full_local`; C23 `C23_actual` (full ⇔ \|X\|≤3) is the model iff |
| T35 full ⇔ rH = rL (full and certified) | stated | stated | `T35_full_local`, `T35_full_certified`; C26 instance (rH=rL=2) |
| T33 greatest forest ⇔ non-loops form a forest | stated | stated | `T33_greatest` |
| T37 feasible ⇔ prefix W_i⊆M_i; exact ⇔ tight; budget ⇔ ρ+max ≤ b | stated | stated | `T37_feasible`, `T37_exact_prefix`, `T37_budget` |
| T38 iso ⇔ lost=0 ∧ B=C; comp iso ⇔ inj ∧ onto ∧ ⊕ | stated | stated | `T38_iso_iff`, `T38_comp_iso`; C31 instance |
| T39 value ⇔ attained / None ⇔ no bound | stated | stated | `T39_exact`, `T39_attains`, `T39_infinity` |
| C26–C33 model iffs | — | — | each model statement is a closed conjunction of computed facts; the iff-shaped ones (`C30_exact`, `C23_actual`, `C27_reference` budget) state both directions |

### 2.4 Hidden-strengthening hunt

| dimension | finding |
|---|---|
| locality | `LocalStructure` = the author's local stability and saturation (T32). T21 transfer uses no locality. No other statement assumes locality. |
| finiteness | Graph statements: `FiniteStructure` (author: finite indexed graphs). T38 iso: none. T38 dimensions: `finite_dim` (R05-01). T39 unbounded case: `FiniteBranchCompact`, only in `T39_unbounded_conditional` (author: conditional). C28 countable version: explicit supply (`C28_supply_explicit`, `C28_replenished`). No finiteness enters a statement the author makes for infinite carriers. |
| decidability | eqE (§1.3a); `D0:DecProp` in T15/T24/T28 (author-classical section; R-A1 records over-premising for F); `decA` in T03 certified; field decidability for the T38 packet (R-B1, predates PD-FINAL). |
| information access | T37: public `Frame`, a stuck run on a wrong mount (no leak); audited in Block A §2.2. AccessRegression: `replay` lemma (same public frame ⇒ same run), common_code on the exact posterior, no failed-mount observation. CostGame: `ell` over public history with hidden spend paired to the world (`T39_history`). C28Operational: an untrusted raw signal is not authenticated (`trusted`, CutAfterFirst). None found. |
| certificate completeness | `CompleteLinear` = acceptance from answers spanning L_s (author item 3). `translator_exact` (T35 certified) = author translators. `Sound` = trusted checker. None stronger than the author's. |

**Result of the hunt: no hidden strengthening found.** All premises beyond
the author wording are explicit constructive refinements, listed in Block A
as N.

## 3. Obligations and residual limits (Blocks B, D)

| code | content | status |
|---|---|---|
| O-D1 | Formal embedding of a `LinearAccess` profile into `AccessRegression.Public` (Query=row, answer=dot, access by state, target=signature), plus the C28 profile as a `LinearAccess` instance (Fin-indexed node coordinates) | OPEN. The paper correspondence is in §2.2 and the numbers are checked. This is a missing formal link, not a defect of any statement. |
| O-D2 | C17 → Dual.T20 / ChainFactor via `Space` instances on E17→K, Q17→K | OPEN (C31 pattern) |
| O-D3 | CE05-D → `T38_iso_iff` via finite-support Space instances | OPEN (C31 pattern) |
| R-A1 | `D0` over-premised for F/chain in T15 | OPEN (minimization only) |
| R-B1 | field decidability for T38 packet existence | OPEN, predates PD-FINAL |
| R-B2 | GraphFactors / GraphRank Section hypotheses not minimized | OPEN (over-premised only) |
| L-GRAPH | Full contract for collective H and changed public codes (PD-44 §1) | OPEN |
| E-B2 | PROOF_PLAN cards for T20/T38 quote the threaded signatures | done in this commit (PROOF_PLAN §VIII-T20, §VIII-T38) |


## 4. PD-FINAL-R1 amendments

- CE05 rows (§2) are now checked against the R05 primary text; see PD_FINAL_R1_RESPONSE §1.2. CE05-B is unchanged: `T37_minimal_factor` (signature-preserving factors) is not contradicted by the operational no-least result.
- T39: every conjunct of `CompressionOK` has a separating instance (`R2_cost_dependent_breaks_ell`, CE05_E_value, `R05_02_accept_necessary`). This shows non-droppability, not necessity. Necessity holds only for Goal invariance (R2 §1).
- EdgePackets: `T38_packet_exists` takes a local `lem` binder, and its necessity direction is premise-free (`T38_packet_exists_necessary`).
- O-D1–O-D3, L-GRAPH and the A-T gaps remain open (RV-PD-05).
