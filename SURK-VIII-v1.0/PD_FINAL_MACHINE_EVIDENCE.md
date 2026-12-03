# PD-FINAL — machine diagnostics and reuse continuity (Blocks E, C)

Status: **DIAGNOSTIC EVIDENCE, OPEN STAGE.**
- Every run listed is a GitHub Actions run of this repository on the session branch, or one of the three reference runs.
- Elaboration of `drafts/*.v.in` with holes is typing evidence only. No draft is registered or counted as a verified proof.
- The canonical 801/81/8 corpus is checked separately, by `verification/verify.mjs` in the same runs.

## 1. Environment and workflow

| item | value |
|---|---|
| toolchain | Rocq 9.3.0, rocq-stdlib 9.2.0, OCaml 5.4.1 (checked per run: `rocq_9_3_0`, `stdlib_9_2_0`, `ocaml_5_4_1` = true in every `ci-evidence.json`) |
| elaboration script | `diagnostics/surk-viii-elaboration.sh`, copied from `diagnostics/surk-viii-elaboration@e9fff2d` (recorded in every archive `scope`: `script_origin=…@e9fff2d9…`). The diagnostic branch is **not merged**; the formal branch content was merged into the session branch once (5cb03d2) and neither source branch is pushed to. |
| workflow | `.github/workflows/surk-viii-pdfinal-elaboration.yml`, with two jobs. `draft-elaboration` elaborates the 33 templates of the pushed commit outside every `_CoqProject`, in `rocq dep -sort` order; it also compiles the 81 baseline modules and reconciles blobs. `evidence` runs `tools/ci-evidence.mjs` against the reference artifacts and commits `evidence/ci/<sha7>/` back with `[skip ci]`. |
| canonical check | `.github/workflows/verify.yml` → `verification/verify.mjs` ("Research verification") |

## 2. Reference runs (control SHA 7a9ad8d)

Artifact digests are from `evidence/ci/710e2f4/digests.txt`. Each API digest equals the downloaded zip digest.

| role | run | artifact | sha256 | result |
|---|---|---|---|---|
| ref-diag (diagnostic elaboration) | 46816776429 | 15572319403 | 566fa506…a4fc9d | 33/33, 1818 constants |
| ref-ver-formal (canonical verify, formal branch) | 46816721094 | 15573769996 | 6463bd32…6522cb | 801 proofs + 466 definitions = 1267/1267 closed, 81 modules, 8 libraries |
| ref-ver-diag (canonical verify, diagnostic branch) | 46816776473 | 15572428900 | bcd78a13…a6e46e | same counts |

## 3. Session runs

| commit | elaboration run | verify run | result |
|---|---|---|---|
| 30290ab | 46896317731 | — | **FAIL** at GraphFactors L106. Block B had deleted source-unused Section hypotheses, which changes Admitted signatures. Reverted in 176e3de (BLOCK_B §1, R-B2). |
| 176e3de | 46897590647 | 46897590544 | PASS 33/33; E-B1 closed |
| 41c3d2d | 46898563450 | 46898563462 | PASS; semantic diff 144 = 77 semantic + 67 universe-only |
| 5731f92 | 46899095567 | 46899095539 | PASS; commit-back `evidence/ci/5731f92/` |
| 710e2f4 | 46900332260 | 46900332352 | PASS; commit-back `evidence/ci/710e2f4/` |
| b9a067d | 46929227143 | 46929227408 | `draft-elaboration` PASS (33/33); verify PASS. The `evidence` job was **cancelled at its 20-minute limit** inside the artifact download (an unbounded zip stream), so there is no commit-back. The workflow now bounds and retries each download (180 s × 4) with a 45-minute job limit. |
| 49c582f | 46930422985 | 46930423018 | `draft-elaboration` PASS, so the template set including the new `EarlyModels.T11_separations` elaborates; verify PASS. `evidence` hit the same download hang. |
| 5e31d9a | 46932643756 | 46932643788 | **FAIL** at C31Graph:134: record syntax `{| app:=… |}` does not propagate Hom's implicit spaces. Fixed in 5f8aa07 with an explicit `@Build_Hom`. Verify PASS. |
| 5f8aa07 | 46932828227 | 46932828237 | `draft-elaboration` **PASS** 33/33, including `C31_T38_composition_instance`, `C17_T21_instance`, `T11_separations` and the T17_depth change. The evidence job **completed later** and committed back as 486b452 (`evidence/ci/5f8aa07/`). Diagnostic artifact 15635565470 (sha256:995ab53b…); verify artifact 15636045047 (sha256:80defe24…; not in the commit-back, recorded in PD_FINAL_R1_RESPONSE §0). |
| 5a6c442 | 46934062881 | 46934062820 | PASS 33/33; commit-back c0864b7: 1846 constants, holes 708/286/852, sha256 good 3909, cur-diag artifact 15635618879 |
| 9d4f5ce (R1) | 46957039161 | 46957039193 | PASS 33/33; commit-back 1a7c844: 1857 constants, holes 710/288/859, sha256 good 3934 (f94f419d…), failures []; first run with the global universe graph and `universe-audit.json`; cur-diag artifact 15647022521, cur-ver 15646754547 |
| 9573337 (R1) | 46958135479 | 46958135571 | PASS 33/33; 1858 constants; holes 711/288/859; sha256 good 3936; commit-back fa77263; EdgePackets constructive fix verified in the elaborated type |

## 4. Contracts checked per run (`tools/ci-evidence.mjs`)

Each item fails the `evidence` job if violated:

1. toolchain versions as in §1;
2. baseline = 81 COMPILED;
3. drafts = 33 ELABORATED_WITH_HOLES;
4. inventory size = sum of statuses;
5. no constant without type and assumption output (`missing_evidence = 0`);
6. archived source blob = git blob for all 33 templates (`blob_match 33`, `blob_mismatch []`);
7. all `SHA256SUMS` lines verify (run 710e2f4: good 3853, bad 0);
8. protected corpus contract: 801/81/8, all closed, in ref-formal, ref-diag and the current verify run.

**Values at 710e2f4** (run 46900332260, `evidence/ci/710e2f4/ci-evidence.json`, `failures: []`):
- 1818 constants;
- context: CLOSED_REPORTED 846, OPEN_OR_OTHER 972;
- holes: self 690, dependent-only 282, closed 846;
- dependency classes: DRAFT 33, REGISTERED_COMPILED 23.

The 690 self-holes equal the 690 `Admitted.` occurrences in the template sources (BLOCK_B §6). The canonical `results.json` reports 466 definitions + 801 proofs = 1267/1267 closed in all three verify archives.

*Limit:* the three `results.json` file digests differ (7b5005…, cc56cd…, f2e9dd…). Only count and status identity is claimed, not byte identity of the results files.

## 5. Preservation (local, reproducible)

| check | command | result at this commit |
|---|---|---|
| frozen author theory | `git diff --stat 590bb0a9 HEAD -- SURK-VIII-v1.0/{FOUNDATIONS,COUNTERMODELS,LSM-N01,LSM-N04,REFLEXIVE_TRANSITION,REVIEW_RESPONSE}.md` | empty |
| protected corpus sources | `git diff --stat e50316ac HEAD -- <the 8 directories containing a _CoqProject at e50316ac>` | empty (8 directories, 81 `.v` files) |
| no axioms / kernel bypass in drafts | `evidence/draft-import-graph.json` | no `Axiom`/`Parameter`/`Conjecture`/`admit.`/unsafe flags; Section-local `Hypothesis` only (GraphFactors 10, GraphRank 2); acyclic import graph |
| no draft registered | no `drafts/` path in any `_CoqProject` or in `verification/` inventories | holds (the elaboration script builds drafts outside all `_CoqProject` files) |

## 5a. PD-FINAL-R3 snapshot

Draft content `09b1fc6`, evidence commit-back `ab7992d` (`evidence/ci/09b1fc6/`, run 47034121160 diag / 47034120979 verify, both PASS). 33/33 templates ELABORATED_WITH_HOLES; 2096 constants (added 278, removed 0; 805 admitted / 349 dependent-only / 942 closed-reported); blob mismatch 0; protected 81 modules 1267/1267 PASS; universe audit hidden 0 (TYPE_CHANGED 315, POLY_STATUS_CHANGED 18, renaming-equivalent 49, entailed 5, strict generalizations 62, instance-arity 1); id-matrix 77/77 (C2 none); design inventory regenerated for the six changed files. New import edges: ModelBridges→ChainFactor,Dual; FiniteSupport→ChainFactor; AccessRegression→LinearAccess; C28Operational→LinearAccess. One-snapshot regeneration of id-matrix / inventory: done. Frozen author theory and protected corpus: unchanged (preservation step PASS in the same run).

## 6. Closure of the machine obligations

| obligation | definition (OBLIGATIONS.md) | decision | evidence |
|---|---|---|---|
| O-ELAB E1 | all templates elaborate | **CLOSED** | 33/33 at every passing run since 176e3de |
| O-ELAB E2 | generalized types / universes / assumptions | **RE-OPENED in R1, universe part resolved** | The old split "67 universe-only" stripped the universe context and was invalid. It is replaced by `tools/universe-audit.mjs` (positional instance bijection, constraint sets, global-graph entailment): 5 EQUIVALENT_BY_ENTAILMENT, 62 GENERALIZED_STRICT, 0 hidden strengthening (PD_FINAL_ASSUMPTION_AUDIT §3). The raw universe context has been archived since 9d4f5ce. One-snapshot regeneration of id-matrix / decl↔ID / import graph is open. |
| O-ELAB E3 | source-premise correspondence | **RE-OPENED (R1)** | L-CE05 eliminated (R05 primary source). ChainFactor/T38 re-derived. EdgePackets T38_packet_exists constructive defect found and fixed. Open: Hypergraph/Games/GraphFactors/GraphRank truth audit, T36/T37 reconstruction (L-LONG), O-R1-PB, O-R1-UC (PD_FINAL_R1_RESPONSE §2, §5). |
| O-REUSE | complete inventory and actual interfaces of the 8 prior libraries; imports, namespaces, axioms; exact correspondence | **OPEN (R1)** | The inventory and classification of §7 stand, but the original criterion (a content contract per substantive borrowing) is not met. RV-PD-03 is open (PD_FINAL_R1_RESPONSE §5.1). |
| O-GRAPH | component rank and incidence; quotient retaining edges; local closure; T32/T35 full bridges; weights; packet cost | **OPEN (R1): design statements exist; closure withdrawn pending RV-PD-05 (L-GRAPH, O-D1–O-D3)** | Statements exist and elaborate: `T33_component_rank_bridge`, `T32_full_local`, `T35_full_*`, `T33_signed`/`ordered_*`, `T38_packet_optimum`. The premises are audited (PD_FINAL_CONTRACTS §1.3). L-GRAPH (collective H, changed public codes; PD-44 §1) stays OPEN as a localized scope limit. |

## 7. Block C — reuse continuity

Tools:
- `tools/reuse-verify.mjs` → `evidence/reuse-protected-symbols.json` locates each cited symbol at e50316ac (path:line, kind).
- `tools/reuse-continuity.mjs` → `evidence/reuse-continuity.json` classifies it.

The full table is in `REUSE_AUDIT.md`, section "PD-FINAL — reuse continuity correction".

| measure | value |
|---|---|
| cited protected symbols | 56 |
| FORMAL (used in code, type-checked against the protected library) | 7: `SURKVI.Coordinates.congruent`, `ring_theory`, `Forest.scan`, `Forest.beta`, `Forest.chords`, `Forest.trees`, `Walks.route` (all in GraphFactors) |
| SHADOWED (a local VIII name hides the protected one) | 3: `GSF.Observation.T03_graph` (Core:91), `SURKII.Interpretations.ker` (Linear:59), `SURKVI.Dimension.quotient_dimension` (Linear:133) |
| DESIGN (template comments only) | 8 (PD-FINAL detection fix: dotted mentions such as `VI.scan_spans` are now recognized; previously 3) |
| DOC_ONLY | 38 |
| import edges / dead imports | 29 / 7; the 7th is Core → `GSF.Observation`, whose only cited symbol is shadowed |
| undocumented formal uses | 28 SURK-VII/VI definitions (carriers and predicates); no protected *theorem* is consumed outside the FORMAL rows |
| cross-check against elaborated types | one extra protected constant, `SURKVI.Forest.forest_state`, appears only as the result type of `Forest.scan` (type-level consequence of a FORMAL use) |

**Scientific reading.** Continuity with GSF and SURK-I–VII has two kinds:
- **machine-typed**: 7 symbols in the VI graph bridge, plus 28 imported carriers and predicates;
- **methodological**: 46 DESIGN/DOC_ONLY citations, each with the adapter stated in REUSE_AUDIT PD-23/39/43 as an obligation.

Earlier wording that suggested formal reuse of the DOC_ONLY theorems is corrected in REUSE_AUDIT. A same-named VIII declaration (the SHADOWED rows) is not evidence of correspondence.

## 8. Residual limits (Blocks C, E)

0. **Evidence pipeline blockage: RESOLVED.** The download slowness of 2026-12-02 ~16:54–18:00 UTC was transient and external. 5f8aa07 → 486b452, 5a6c442 → c0864b7 and 9d4f5ce → 1a7c844 all committed back. Only b9a067d and 49c582f (cancelled at the former 20-minute limit) have no commit-back; their templates are superseded.
1. **No local toolchain.** Every machine fact comes from a CI run. Artifact downloads into this sandbox fail, so the evidence is the commit-back `evidence/ci/<sha7>/` (signatures, digests, `ci-evidence.json`) written by the run itself.
2. **Results digests.** `results.json` digests differ between runs (§4); only count and status identity is claimed.
3. **Holes.** The holes (690 self, 282 dependent) are the open proof obligations of the design. Elaboration says nothing about their truth.
