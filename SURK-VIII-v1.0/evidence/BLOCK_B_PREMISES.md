# PD-FINAL Block B: Section-premise minimization (evidence)

Status: DESIGN EDIT. Typing is confirmed only by the session elaboration CI
(`.github/workflows/surk-viii-pdfinal-elaboration.yml`). Drafts stay drafts;
nothing here is a proof.

## 1. Elaboration semantics (corrected, machine-confirmed)

**Rule.** Rocq abstracts an `Admitted` declaration in a Section over **all**
Section variables in scope, not only over those its statement mentions. Any
Definition that uses such a constant inherits these variables as well.

**Evidence.** CI run 46896317731 on commit 30290ab failed with
`GraphFactors.v, line 106: Error`, at
`@GR.rank ComponentCarrier P component_dec component_enum component_enum_nd …`.
Here `GR.rank` had lost the `vertices_nd` parameter after its source-dead
hypothesis was deleted. `GR.rank`'s body never mentions `vertices_nd`. It got
the parameter only through the Admitted `connected_dec`. In the same way,
ModelBridges L224–625 supplies `vs_nd23 es_nd23 es_all23 stock_nd23
oriented23 pair_valid23 ndyn23 stable_one23 sat_one23` positionally to
`GF.quotient`, `GF.rH`, `GF.full_contract`, …

**Consequences.**

1. A source-"dead" Section hypothesis is **not** harmless. In the elaborated
   module it is an extra premise of every later Admitted constant.
   Before PD-FINAL, every admitted lemma therefore carried all Section
   hypotheses: irrelevant ones (e.g. `Vonto`, `eqS`, `decG`) and duplicates of
   explicit carriers (raw `allS`/`ndS` alongside `FiniteGameProfile`).
   The elaborated claims were weaker than the source text suggests. No claim
   was unsound, but signatures were over-premised.
2. Deleting hypothesis h **strengthens** every later Admitted declaration in
   scope. This is admissible only if each such statement is true without h,
   using its explicit binders and the remaining Section variables. It also
   changes positional arity for consumers.
3. With real proofs (`Qed`), Rocq abstracts only the variables the proof
   uses. The PD-FINAL threading makes the needed premises explicit, so
   signatures no longer depend on whether a body is admitted or proved.
4. An Admitted *data* definition is an axiom. If deleting h made its type
   uninhabitable, the template would gain an inconsistent assumption. All 9
   data holes in the edited sections were checked (§4).

This corrects PD-34's working assumption, recorded in the GraphFactors
comment "Section hypotheses alone can be generalized away by an admitted
proof". For Admitted declarations, the reverse holds.

## 2. Method (reproducible)

```
node SURK-VIII-v1.0/tools/binder-audit.mjs      # source-dead candidates
node SURK-VIII-v1.0/tools/design-inventory.mjs  # declarations / Admitted / binders
```

`binder-audit.mjs` (revised in PD-FINAL) strips nested comments over the whole
file while keeping newlines, and keeps a Section stack (nested Sections are
audited; the scope of a binder runs to the `End` of its innermost Section).
Two defects in earlier tool versions were fixed. (1) `depth !== 1` skipped
nested Sections, which hid nine binders in `Games.Finite/Actual`.
(2) Comments were stripped line by line. Its output is a **candidate list
only** (see §1).

The strengthening obligations were enumerated by a script (kept in the
session log, not in `tools/`). For every deleted binder it lists each later
Admitted declaration in the same Section scope at the pre-edit commit
5cb03d2. Result: 174 declarations, of which 85 are in GraphFactors and 13 in
GraphRank (reverted, §5). The 76 remaining in 9 files were each checked
by hand (§3).

## 3. Applied minimization (9 templates)

| metric (33 templates) | before (5cb03d2) | after |
|---|---|---|
| Section binder lines (design-inventory, comment-stripped) | 223 | 163 |
| declarations / `Admitted.` (design-inventory) | 1491 / 690 | 1491 / 690 |
| machine: constants / CLOSED_REPORTED / OPEN (ci-evidence) | 1818 / 846 / 972 (run 46816776429) | 1818 / 846 / 972 (run 46897590647) |
| machine: self-admitted / dependent-only holes | 690 / 282 | 690 / 282 |
| source-dead non-`Context` binders (binder-audit) | 72 (70 dead, 2 self-only) | 10 (GraphFactors 9, GraphRank 1: reverted) |

### 3.1 Premises threaded explicitly (needed for truth)

| lemma | explicit premise | reason |
|---|---|---|
| ChainFactor `C_in_B`, `cycles_map`, `lift_in_B`, `lift_surj` | `commute` | the boundary of a lift lies in ker Vmap only via d′∘E = Vmap∘d |
| ChainFactor `lift_total`, `T38_iso_iff`, `T38_defects` | `Eonto`, `commute` | a preimage under E is needed; coker E⏐ker∂ ≅ B/C (LSM-N01 §T38) |
| ChainFactor `T38_dimensions_exist` | `commute` | `quot_dim Y1 Z' old_image` needs `quot_basis`, which needs old_image ⊆ Z′; false without commute |
| Dual `T20_pull_injective` | `Pc` (+ `finite_dim Y`) | ⇒: separating y∈Q∖g(P) needs g(P) to be a subspace |
| Dual `T20_descent` | `Pc` (+ `finite_dim Y`) | well-definedness on g(P); finite-dimensional extension |
| Dual `T20_all_descend`, `T20_dual_iso` | `Pc` (+ `finite_dim X`, `finite_dim Y`) | separation in X; descent in Y |
| EdgePackets `packet_defect` (keeps `allowed S`), `T38_packet_exists` | `aligned` | `C S ⊆ B` |

### 3.2 Premise-free under strengthening (verified)

* ChainFactor: `loss_kernel` (definitional). `lift_unique_mod`,
  `lift_linear_add`, `lift_linear_scale` follow from Hom linearity.
  `exact_middle` ⇐: z=Ex, dx=b=da with a∈A gives x−a∈Z and E(x−a)=z.
  `T38_cokernel_graph` follows from lift uniqueness modulo C.
* Dual: `T20_extensions` (transitivity). `dual_separation` takes everything
  explicitly. `maps : P→Q` and `Qc` are not needed anywhere: separating
  against R = `all Y` gives a globally linear functional, which is
  `linear_on Q` for every Q. The T20 statements are therefore strictly
  stronger than the author context and imply it.
* EdgePackets: `packet_image` (linearity). For `T38_packet_optimum`,
  `aligned` follows from its own premise `eqsub(C available)B`, and NoDup of
  the greedy accumulator follows from independence (relation (1,−1)).
  `T38_packet_basis` has finite spanning list `C S = B`.
* ExactDynamics: in `T38_relation` ⇒, take R′ ys := ∃xs, map f xs = ys ∧ R xs.
  `T38_relation_unique`, `T38_semantic_factor` and `T38_function_factor`
  carry `cover`/`sectionq`. `T38_trace`/`T38_policy_trace` lift from the
  given s (stability) with no nondeadness. `T38_horizon` carries
  `enabled_nonempty`. `T38_value` is pointwise over the same `acts`.
* Games: `pre_mono`, `pre_ext`, `T17_decreasing` and `T34_rank` hold by
  induction. `T34_goal_stop` uses the `None` policy: the path is [s] and
  avoidance contradicts Goal(f 0). T17/T18/T34 main theorems take
  `FiniteProgressProfile` / `FiniteGameProfile` / `ReachProfile`.
  `T18`/`T18_bounded` take `included_progress`. `T17_no_infinite` and
  `T18_bounded` restate the Actual hypotheses verbatim.
* Hypergraph: `T04_no_singletons` uses `individually`, which gives a common
  action on a singleton. Every T04/T13/T14 theorem takes `FiniteProfile`.
  `T14_compact` restates closed_complements / finite_subcover /
  classical_local. `T14_realize` needs only eqW + nd: extending to a maximal
  independent set needs decidable incl, and independence is downward
  closed. `T14_realize_edges` carries valid_edges/anti.
* Layers: `rank_bound` (length of a filter over a 4·|ps| list).
  `rank_strict`/`T26_bound` take covers/unique.
* Repair: `split_smaller` (explicit NoDup B). The T23 theorems carry
  covers/positive_price/ext.
* Strategic: `no_dead_prefix` (by the definition of `wins`). `T22_count`,
  `update_exact` and `T22` carry their finiteness explicitly. decH/decG are
  not needed for the Prop-level T22.

### 3.3 Deleted binders (9 templates)

ChainFactor Vonto (Eonto/commute moved to statements). Dual Pc, Qc, maps, fdX,
fdY (Pc and finite dims moved to statements). EdgePackets fX, fY, fZ,
available_nd (aligned moved). ExactDynamics surj, onto, enabled_nonempty,
acts_all. Games allS, ndS, allU, eqS, eqU, progress_safe, decSafe,
decProgress, decN, decGoal, decAllowed, realized, lift, strict_step, allW,
decContains, decReal, rank_bounded, safe_mono, progress_strict. Hypergraph
ndW, ndU, nonW, nonU, allU, eqW, eqU, closedG, compact, em, ndB, edges_valid,
antichain. Layers ndP, enumP. Repair allTests, positive, Goal_ext. Strategic
ndW, ndU, ndZ, allW, allU, allZ, nonU, nonZ, decH, decG.

## 4. Data holes in edited sections (realizability)

`ExactDynamics.mask_dec` and `Hypergraph.profile_eq_dec` are structural
decidable equalities. `GraphFactors.conn_dec`, `partition_eqdec` and
`GraphRank.connected_dec` take dec/enum/cover explicitly.
`GraphFactors.component_dec` and `qdec` follow from eqV + UIP_dec on
`{v | f v = v}`. `edge_at` is a bounded index into `es`. `edge_index` takes
`FiniteStructure`. `game_profile1/2` take `OperationalProfile`. None depends
on a deleted binder for inhabitation.

## 5. Not minimized (localized residual): GraphFactors, GraphRank

**R2 update — CLOSED (23bc526, run 47001393180):** the listed hypotheses
were deleted (vs_all kept: finite cover for conn_dec). 432 positional
arguments were removed at 70 ModelBridges sites, and `component_enum_nd` at the
two GR call sites. 214/214 changed signatures are exact premise deletions
(`evidence/r2/premise_deletion_ed1ceaf_23bc526.txt`); the truth audit of
the strengthened statements is in PD_FINAL_R2_RESPONSE §3.1. The R1 text
below is kept as history.

The raw Section hypotheses of GraphFactors.Finite (`vs_nd es_nd es_all M_nd
oriented pair_valid nondead local_stable local_saturated`) and
GraphRank.Graph (`vertices_nd`) duplicate the `FiniteStructure` /
`LocalStructure` records and the explicit `nd` binders. Because of §1 they
are nevertheless load-bearing:

* ModelBridges passes them positionally at about 60 sites (L224–625), and
  GraphFactors passes `component_enum_nd` to `GR.rank` / `GR.forest`
  (L105–108).
* Deleting them strengthens 85 + 13 admitted declarations.

They are restored verbatim from 5cb03d2. Minimization requires per-lemma
`Proof using … . Admitted.` scoping (or explicit binders), together with a
ModelBridges call-site rewrite and re-verification of the 98 declarations.
This is listed as residual **R-B2**. It is not a soundness issue, since the
current signatures are over-premised, never under-premised.

## 6. Obligations

* **E-B1 — CLOSED** (run 46897590647, commit 176e3de): 33/33
  ELABORATED_WITH_HOLES, ALL CONTRACT CHECKS PASSED, 0 constants added or
  removed. Universe-normalized semantic diff (ci-evidence on runs 46898563450
  / 46899095567, identical; full data `evidence/ci/5731f92/ci-evidence.json`
  key `diff["ref:cur"]`): 144 raw changes = **77 semantic** + 67
  universe-renumbering only. Semantic changes per module: ChainFactor 14,
  Dual 6, EdgePackets 5, ExactDynamics 8, Games 15, Hypergraph 19, Layers 3,
  Repair 3, Strategic 4 — exactly the 9 edited templates; **0** in
  GraphFactors, GraphRank, ModelBridges or any other template. Status join
  with `evidence/ci/5731f92/signatures.tsv.gz`: 76 ADMITTED + 1 DEPENDENT
  (`Hypergraph.profile_count`, a transparent Definition whose type lost unused
  binders: not a claim, no truth obligation). The 76 ADMITTED are exactly the
  76 hand-verified declarations of §2/§3 (names checked by script; the
  Hypergraph helpers `bad_minimum`/`subsets_complete` keep `FiniteProfile`,
  a Type-level record carrying the deleted ndW/ndU/nonW/nonU/allU/eqW/eqU, so
  their informative content is unchanged; `profile_eq_dec` is decidable
  equality on `list bool`, premise-free). Machine BEFORE/AFTER confirm §1. Example: `C_in_B` BEFORE
  `onto E -> onto Vmap -> commute -> inc C B`, AFTER `commute -> inc C B`.
  `T38_cokernel_graph` AFTER keeps an unused `Hom X0 Y0` (absorbed Vmap)
  and loses all three hypotheses.
* Count reconciliation: the source has exactly 690 `Admitted.` = 690
  machine self-admitted holes. The earlier 652 came from a design-inventory
  parse defect with inline `Admitted.` (fixed). PD-47's 677/1796 described
  an earlier snapshot. The reference run on 7a9ad8d itself gives 1818/846/972.
* **E-B2 — DONE (PD-FINAL Block D commit)**: PROOF_PLAN §VIII-T20 and §VIII-T38
  quote the threaded signatures; premise necessity for T38 in
  PD_FINAL_CONTRACTS §1.3(g).
* **R-B1** (residual): T38_packet_basis / T38_packet_exists ⇐ and
  Linear.sub_dim_exists over a general field need LocalEM or a
  field-decidability instance. This predates PD-FINAL.
  **PD-FINAL-R1:** T38_packet_exists ⇐ is resolved. The unconditional form
  implies zero-decidability of every Field (instance K¹, col e=1, d=(a·)),
  so it now takes a local `lem` binder, and the premise-free necessity is
  `T38_packet_exists_necessary` (9573337). Still open: T38_packet_basis
  (O-R1-PB) and the Dual ∃-functional statements (O-R1-UC);
  see PD_FINAL_ASSUMPTION_AUDIT §2.2.
* **R-B2** — CLOSED in R2 (§5 update). O-R1-PB / O-R1-UC — CLOSED in R2
  (local `lem`; `coordinate_system`); see PD_FINAL_R2_RESPONSE §3.2–3.4.
