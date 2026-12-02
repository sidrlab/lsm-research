# PD-FINAL Block B — Section-premise minimization (evidence)

Status: DESIGN EDIT, UNVERIFIED until the draft-elaboration CI reruns on the
edited templates. Drafts stay drafts; nothing here is a proof.

## Method (reproducible)

```
node SURK-VIII-v1.0/tools/binder-audit.mjs      # dead / self-only / binder-only
node SURK-VIII-v1.0/tools/design-inventory.mjs  # declarations / Admitted / binders
```

`binder-audit.mjs` (revised in PD-FINAL) strips nested comments over the whole
file while keeping newlines, keeps a Section stack (nested Sections are
audited; the scope of a binder runs from the binder to the `End` of its
innermost Section), and classifies each Section binder:

* **dead**: its name never occurs later in scope. In an `Admitted` draft,
  Rocq abstracts a Section hypothesis only when the statement mentions it.
  A dead hypothesis therefore drops out of every exported signature. It
  either duplicates a premise carried explicitly elsewhere (harmless) or is
  a premise the statement needs but silently lost (a **dropped-premise
  defect**: the admitted signature claims more than the theory proves).
* **self-only / binder-only**: used only in its own or another binder's type.
  All remaining flags are implicit type `Context` binders consumed through
  other binders' types, so they are not removable.

Two defects in earlier tool versions were fixed. (1) `depth !== 1` skipped
nested Sections, which hid nine dead binders in `Games.Finite/Actual`.
(2) Comments were stripped line by line, so words inside multi-line comments
counted as uses.

## Totals

| metric (33 templates) | before (HEAD 5cb03d2) | after |
|---|---|---|
| Section binder lines (design-inventory) | 224 | 154 |
| declarations | 1496 | 1496 |
| explicit `Admitted` | 652 | 652 |
| non-`Context` flags (binder-audit) | 72 (70 dead, 2 self-only) | 0 |

No declaration was added or removed. The only signature changes are the
explicit threadings listed below. No other draft applies any re-signed lemma
(checked by `grep` over `drafts/*.v.in`: there are only comment references in
GraphChainBridge L98–99 and Layers L25).

## Decisions

### A. Dropped-premise defects: premise threaded into the statement

| file / lemma | premise now explicit | why the statement is false or unprovable without it |
|---|---|---|
| ChainFactor `C_in_B` | `commute` | x∈ker E ⇒ Vmap(d x)=d′(E x)=d′0=0 needs d′∘E = Vmap∘d |
| ChainFactor `cycles_map` | `commute` | d′(E z)=Vmap(d z)=0 for z∈ker d |
| ChainFactor `lift_in_B`, `lift_surj` | `commute` | the lift's boundary lies in ker Vmap only via the square |
| ChainFactor `lift_total` | `Eonto`, `commute` | a preimage x of z needs E onto; d x ∈ B needs commute |
| ChainFactor `T38_iso_iff`, `T38_defects` | `Eonto`, `commute` | exact sequence coker E⏐ker∂ ≅ B/C (LSM-N01 §T38) uses both |
| Dual `T20_pull_injective` | `Pc` (+ `finite_dim Y` in the statement) | ⇒: separating y∈Q∖g(P) needs g(P) to be a subspace (Pc) and finite dim Y |
| Dual `T20_descent` | `Pc` (+ `finite_dim Y`) | well-definedness on g(P) (x−x′∈P) and extension of a finite-dimensional functional |
| Dual `T20_all_descend`, `T20_dual_iso` | `Pc` (+ `finite_dim X`, `finite_dim Y`) | ⇒: separate x−x′≠0 in P from 0 (fd X); ⇐: descent (fd Y) |
| EdgePackets `packet_defect` | `aligned` | `exact_packet S ↔ h=l ∧ l=b` needs C S ⊆ B |
| EdgePackets `T38_packet_exists` | `aligned` | ⇒: C S = B with S ⊆ available gives C available ⊇ B only; ⊆ needs alignment |

Minimality notes:

* `Vonto` (ChainFactor) is not needed by any statement and was deleted.
* `maps : P→Q` and `Qc` (Dual) are **not** needed. `dual_separation` with
  R = `all Y` (closed for free) gives a *globally* linear functional, and a
  globally linear functional is `linear_on Q` for every Q. Descent extensions
  are global as well. The threaded T20 is therefore strictly stronger than
  the author context "g : P → Q, P, Q closed" and implies it. This is a
  minimization finding, not an author defect.
* EdgePackets `T38_packet_optimum` does not take `aligned`, because its own
  premise `eqsub(C available) B` puts every available image in B ⊆ ker Vmap.
* `available_nd` was deleted. `NoDup` of the greedy accumulator follows from
  independence, since a repeated vector gives the nontrivial relation
  (1, −1) when 1 ≠ 0. `T38_packet_exists` ⇐ picks columns whose images form
  a basis of B, and those columns are pairwise distinct.
* `fX/fY/fZ` were deleted. `packet_defect` receives `has_dim` witnesses
  explicitly. `T38_packet_basis` gets finiteness from the finite spanning
  list `C S = B`.
  **Residual (constructive):** extracting a basis from a spanning list over a
  general field needs a dependence witness from `¬independent`. This is the
  known Linear `sub_dim_exists` LocalEM limitation (it is executable over
  F2). It is unchanged by this edit and stays a residual limit of the
  general-field template.

### B. Duplicates of an explicit carrier: deleted (no signature change)

| file / section | deleted binders | explicit carrier |
|---|---|---|
| Games `Finite` | allS, ndS, allU, decSafe, decProgress, decN | `FiniteGameProfile` / `FiniteProgressProfile` fields |
| Games `Finite` | decGoal, decAllowed | `ReachProfile` (rg_goal, rg_allowed) |
| Games `Finite` | progress_safe | T18 / T18_bounded `included_progress` |
| Games `Finite` | eqS, eqU | none needed: no statement uses state/action equality |
| Games `Finite/Actual` | realized, lift, strict_step, allW, decContains, decReal | T17_no_infinite args inhabited_actual, actual_lift, actual_strict, coverW, contains_dec, real_dec (verbatim) |
| Games `Finite/Actual` | rank_bounded, safe_mono, progress_strict | T18_bounded args bounded_rank, mono_rank, strict_rank |
| GraphFactors `Finite` | vs_nd, es_nd, es_all, M_nd, oriented, pair_valid | `FiniteStructure` (fs_vertices_nodup … fs_pair_valid) |
| GraphFactors `Finite` | nondead, local_stable, local_saturated | `LocalStructure` (ls_nondead, ls_stable, ls_saturated) |
| GraphRank `Graph` | vertices_nd | `(nd:NoDup vertices)` on rank_add / T33_* |
| Hypergraph `Finite` | ndW, ndU, nonW, nonU, allU, eqW, eqU | `FiniteProfile` (fp_*) |
| Hypergraph `Compact` | closedG, compact, em | T14_compact args closed_complements, finite_subcover, classical_local |
| Hypergraph `Realize` | ndB, edges_valid, antichain | T14_realize / T14_realize_edges args nd, valid_edges, anti |
| Layers `Model` | ndP, enumP | rank_strict / T26_bound args covers, unique |
| Repair `Model` | allTests, positive, Goal_ext | T23_exact / T23_recurrence args covers, positive_price, ext |
| Strategic `Local` | ndW, ndU, ndZ, allW, allU, allZ, nonU, nonZ | T22 / T22_count / update_exact explicit args |
| Strategic `Local` | decH, decG | none needed: T22 is a Prop-level equivalence |
| ExactDynamics `Relations` | surj | T38_relation_unique `cover` (T38_relation needs none) |
| ExactDynamics `Dynamic` | onto | T38_semantic_factor `cover`, T38_function_factor `sectionq`; T38_trace / T38_horizon are pointwise in the given s |
| ExactDynamics `Dynamic` | enabled_nonempty | T38_horizon explicit argument; T38_trace lifts from the given s and needs no nondeadness |
| ExactDynamics `ValueTransfer` | acts_all | bell and bell′ enumerate the same `acts`, so the statement is pointwise |

## Open obligations created or confirmed

* **E-B1**: rerun the draft-elaboration CI on the edited templates (no local
  Rocq). Expected result: 33/33 ELABORATED_WITH_HOLES, with signatures
  changing only for the Section A lemmas.
* **E-B2**: the PROOF_PLAN / VALIDATION cards for T20 and T38 must quote the
  threaded signatures.
* **R-B1** (residual): T38_packet_basis and Linear.sub_dim_exists over a
  general field need LocalEM or a field-decidability instance.
