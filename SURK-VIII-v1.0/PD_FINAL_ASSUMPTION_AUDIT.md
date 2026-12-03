# PD-FINAL-R1 — assumption and universe audit (RV-PD-04, RV-PD-06–09)

Snapshot: templates at 9573337. Machine data: run 46957039161 at 9d4f5ce (commit-back `evidence/ci/9d4f5ce/`), the latest archived snapshot. The 9573337 diff touches only EdgePackets (§2.2) and comments. Typing evidence only; Admitted statements are not proofs.

## 1. Global assumptions

- `Axiom` / `Parameter` / `Conjecture` declarations in the 33 templates: **0** (grep at 9573337).
- `Print Assumptions` is collected for every declaration in every run (`assumptions-<i>.out`). At 9d4f5ce: 710 self-holes (Admitted) / 288 dependent only / 859 CLOSED_REPORTED, with `missing_evidence` 0.
- Classical principles appear only as **visible theorem-local binders**:
  - `∀P:Prop, P∨¬P` or `LocalEM` in ChainFactor (1), Core (1), Dual (6), EdgePackets (1, new in R1), Hypergraph (1), Linear (2).
  - 55 Type-level decision binders `{…}+{~…}`.
- The protected corpus uses `Set Universe Polymorphism` in 47 files. It is unchanged (blob-identical to e50316ac).

## 2. Premises — sufficiency and necessity

### 2.1 Witnessed necessity (each premise dropped → countermodel)

| statement | premise | countermodel |
|---|---|---|
| ChainFactor.T38_iso_iff | `Eonto` | X=0, Y₁=K, d'=0: lost=0 and B=C=0, but Z'=K≠E(Z)=0 |
| ChainFactor.T38_iso_iff | `commute` | d=E=d'=id on K, Vmap=0: Z=Z'=0, so cycle_iso holds; but B=K≠C=0 |
| CostGame.T39_ell_value (`CompressionOK`) | CostIndependent | **R2 correction:** `CostModels.R2_cost_dependent_breaks_ell` (C33 satisfies CostIndependent; it refutes scalar-max compression of the spend set). The clause is sufficient, not necessary (`R2_cost_dependence_not_necessary`). |
| same | Goal invariance | CE05-E (`CostModels.CE05_E_value`) |
| same | admissibility invariance | **R1:** `CostModels.R05_02_accept_necessary` |

### 2.2 Constructive strength (R-A1 / R-A3 / R-B1)

| statement | finding | resolution |
|---|---|---|
| EdgePackets.T38_packet_exists (⇐) | implies ∀Field ∀a, a=0∨a≠0 (instance K¹, col e=1, d=(a·), Vmap=0); fails in the PER realizability model of CIC (LPO for reals) | **fixed**: local `lem` binder on ⇔; new premise-free `T38_packet_exists_necessary` |
| EdgePackets.T38_packet_basis | extraction decides dependence; reduction only to ∀a, a≠0∨1−a≠0 (true in apartness fields) | unchanged; obligation O-R1-PB |
| Dual.dual_separation, T20_descent (⇐), T20_pull_injective (⇒), T20_all_descend, T20_dual_iso | ∃f:V Z→F K from Prop-level coordinates; `Space` has no V→F operation, so unique choice is needed; `LocalEM` is Prop-level | unchanged (non-derivability not proved); obligation O-R1-UC: theorem-local `FunChoice Z` (Prop-valued unique choice V Z→F K) or Type-level coordinates |
| Linear.sub_dim_exists, extend_sub_basis; ChainFactor.T38_dimensions_exist | already carry local EM | as designed |
| Field (Linear.v.in) | no zero-test or apartness; `f01 : f0≠f1`, `fmi` for a≠f0 | element distinguishability is never assumed silently; every use needs a binder (R-A3) |

### 2.3 Section capture (R-B2)

`Admitted` abstracts over all Section variables in scope. Deleting source-unused hypotheses therefore changes the type, and this broke GraphFactors L106 in 30290ab. Open: 85 GraphFactors and 13 GraphRank premises plus the ModelBridges calls. The method is theorem-local binders or local Sections, with every change checked by the universe-aware diff (§3).

## 3. Universes

### 3.1 Why stripping is invalid

Universe-polymorphic constants print `name@{u₁…uₙ} : T (* {binders} | constraints *)`. The instance order is part of the interface, and the constraints restrict admissible instantiations. The old test deleted both. Monomorphic constants refer to global levels whose constraints are not printed with the type at all.

### 3.2 Criterion (`tools/universe-audit.mjs`)

A declaration is equivalent modulo universe renaming iff all four hold:
- (P) its polymorphism status is unchanged;
- (I) its arity is unchanged, using the positional bijection;
- (T) its type texts are equal after renaming bound levels, with all other levels literal;
- (C) its constraint sets are equal, or each removed or added constraint is entailed by the other side's constraints plus the global graph.

Classes: EQUIVALENT_MODULO_POSITIONAL_RENAMING, EQUIVALENT_BY_ENTAILMENT, GENERALIZED_STRICT (only removals, some not entailed), STRENGTHENED / INCOMPARABLE, TYPE_CHANGED, INSTANCE_ARITY_CHANGED, POLY_STATUS_CHANGED, MONO_GLOBAL_LEVELS.

### 3.3 Global graph

`Print Universes` runs after `Require` of all 33 drafts (diagnostics script, since 9d4f5ce). The graph has 5398 edges, and the parser handles all of them, including long names on their own line followed by unindented continuation lines.

### 3.4 Results: ref (7a9ad8d, run 46816776429) → cur (9d4f5ce)

- Changed: 144. TYPE_CHANGED 76; INSTANCE_ARITY_CHANGED 1 (Hypergraph.T14_compact: duplicated thread removed); EQUIVALENT_BY_ENTAILMENT 5; GENERALIZED_STRICT 62; STRENGTHENED/INCOMPARABLE 0.
- Added constraints that are not entailed: 0 in all 144 rows. No hidden strengthening.
- Census at cur: 1857 declarations. 578 are polymorphic, 357 of them with constraints. 1279 are monomorphic, and none mentions a draft-global level.

### 3.5 Limits

- Entailment uses the current global graph. A path through a draft-global level is not re-validated in the reference environment.
- For TYPE_CHANGED rows the constraint diff assumes a preserved binder prefix.
- Constraints that arise only when a later client instantiates a constant are outside a signature audit.
- Cumulativity or variance of polymorphic inductives is not compared. No draft inductive is declared cumulative (grep: 0).
