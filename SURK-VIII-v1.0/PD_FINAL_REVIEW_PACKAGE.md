# PD-FINAL review package (state after R1 — **interim, gate not met**)

This package is self-contained for the verified parts. It lists the exact objects, the arguments, the counterexamples and the reproduction steps. Items not yet resolved are listed in §6; the status is OPEN.

## 1. Exact objects

| role | object |
|---|---|
| frozen author theory | 590bb0a94ff5c229951c226dfa107bc867215564 (FOUNDATIONS T13–T36; REFLEXIVE_TRANSITION T37 L81, C28 L128; LSM-N01 T38 L55; LSM-N04 T39 L27; COUNTERMODELS C20–C33) |
| protected corpus | e50316ac87f0ae76c7fa4695bbc3b7faacf8e879 (801 proofs / 81 modules / 8 libraries; 102 protected paths) |
| PD-47 design base | 7a9ad8d9d548ea5a5635cafb916f9a215bed1f36; diagnostics e9fff2d96e3cdf09fdab227ace14ceb818cacceb |
| R05 review | review-surk-viii-0.5 @ 4e4b32169ae5b08819f2e63e9aa4fa860f9dbd9b, `SURK-VIII-v1.0/review-0.5/{VERDICT, THEOREM_AUDIT, SCIENTIFIC_REVIEW, REVISION_AUDIT, NOVELTY_REVIEW, RESEARCH_PROPOSALS, COUNTEREXAMPLES}.md` |
| PD-FINAL control | 486b452dcfeb941f7b8d286e3e6936d750d96f46 |
| templates audited in R1 | 33 `SURK-VIII-v1.0/drafts/*.v.in` at 9573337 (machine snapshot 9d4f5ce + EdgePackets/comments) |
| toolchain | Rocq 9.3.0, OCaml 5.4.1, rocq-stdlib 9.2.0 (`rocq/rocq-prover:9.3.0-ocaml-5.4.1-flambda`) |

## 2. Reproduction

1. **Preservation.** Run `git diff --quiet e50316ac HEAD -- '*.v' '*_CoqProject'` and `git diff 590bb0a9 HEAD -- SURK-VIII-v1.0/{FOUNDATIONS,COUNTERMODELS,LSM-N01,LSM-N04,REFLEXIVE_TRANSITION}.md`; both must be empty. CI repeats this in the step "Preservation and blob reconciliation".
2. **Elaboration and signatures.** Run `.github/workflows/surk-viii-pdfinal-elaboration.yml` → `diagnostics/surk-viii-elaboration.sh`. It compiles the 81 protected modules, copies the 33 templates outside every `_CoqProject`, and compiles them. It then writes `Check @c` + `Print Assumptions c` per declaration under `Set Printing Universes`, and `Print Universes` after `Require` of all drafts (`signatures/universes.txt`).
3. **Evidence.** `tools/ci-evidence.mjs` checks the toolchain contract, 81 COMPILED, 33 ELABORATED_WITH_HOLES, per-constant completeness, blob reconciliation and SHA256SUMS. `tools/universe-audit.mjs` produces the universe-aware diff. Results are committed back to `evidence/ci/<sha7>/`: RUN.txt, ci-evidence.json, digests.txt, signatures.tsv.gz (column 4 holds the raw Check output), universe-audit.json and universes.txt.gz.
4. **Offline re-check of the universe audit:** `zcat evidence/ci/9d4f5ce/universes.txt.gz > u.txt; node tools/universe-audit.mjs --evidence=evidence/ci/9d4f5ce/ci-evidence.json --libs=<33 stems comma-separated> --graph=u.txt --sigs=evidence/ci/9d4f5ce/signatures.tsv.gz`.

## 3. Machine evidence

| commit | run (elab / verify) | result | commit-back | artifacts |
|---|---|---|---|---|
| 5f8aa07 | 46932828227 / 46932828237 | 33/33 | 486b452 | diag 15635565470 (sha256:995ab53b…4416d); corpus 15636045047 (sha256:80defe24…6ac1) |
| 5a6c442 | 46934062881 / 46934062820 | 33/33; 1846 constants | c0864b7 | diag 15635618879 |
| 9d4f5ce | 46957039161 / 46957039193 | 33/33; 1857 constants; holes 710/288/859; sha256 good 3934 (f94f419d…); failures [] | 1a7c844 | diag 15647022521; corpus 15646754547 |
| 9573337 | 46958135479 / 46958135571 | 33/33; 1858 constants (+`T38_packet_exists_necessary`); holes 711/288/859; sha256 good 3936 (d058eef7…); failures []; universe audit unchanged (5/62/76/1; 0 hidden; graph 5398/0 unparsed); elaborated type of `T38_packet_exists` carries the `∀P, P∨¬P` binder | fa77263 | diag 15648031021; corpus 15646769765 |

## 4. Verified arguments (hand proofs of statement truth; not kernel proofs)

- **T38 (ChainFactor), all threaded statements.** The proofs are in PD_FINAL_R1_RESPONSE §2. Premise necessity for `T38_iso_iff`:
  - drop `Eonto`: X=0, Y₁=K;
  - drop `commute`: d=E=d'=id, V=0.
- **T39 compression.** `T39_ell_value` holds under `CompressionOK` by induction on n. Terminal cost equality follows from `ell_terminal`; action sets coincide by admissibility invariance; observation sets coincide because they depend only on the ℓ-support under CostIndependent; successors stay ℓ-equal (`T39_ell_step`); Goal follows from Goal invariance. **R2 correction (RV-R1-01):** no conjunct can be dropped without replacement (`R2_cost_dependent_breaks_ell`, CE05_E_value, R05_02_accept_necessary; C33 is not a CostIndependent witness). Only Goal invariance is necessary (`T39_goal_clause_necessary`); the other two are not (`R2_cost_dependence_not_necessary`, `R2_admissibility_not_necessary`).
- **R05_02_accept_necessary**, worked by hand:
  - IEA admits tt; update gives [(false,2)]; Goal holds at state true; J₁ = Some 2.
  - IEB fails Accept, because the spend 0 < 1; valid_actions = []; J₁ = emin_list [] = None.
  - out is cost-independent; Goal depends only on s; ℓ(IEA) = ℓ(IEB).

## 5. Counterexamples

| name | statement refuted / boundary | source |
|---|---|---|
| CE05-A | a general three-stage offline-rank formula (offline 2 vs non-anticipating 3) | R05 COUNTEREXAMPLES; AccessRegression.Finite |
| CE05-B | a least operational factor | ReviewModels |
| CE05-C | ∀k∃π ⇒ ∃π∀k | AccessRegression.Countable |
| CE05-D | dimension subtraction in infinite dimension | FiniteSupport.VIII_ReviewD |
| CE05-E | ℓ sufficiency without Goal | CostModels / PriorityModels |
| R05_02_accept_necessary | ℓ sufficiency without admissibility invariance | CostModels (R1) |
| T38 premise countermodels | T38_iso_iff without Eonto / commute | PD_FINAL_CONTRACTS |
| EdgePackets reduction | premise-free T38_packet_exists ⇐: it implies a=0∨a≠0 for every Field | PD_FINAL_R1_RESPONSE §2 (fixed) |

## 6. Not yet verified (OPEN)

- RV-PD-03: content contracts for reuse; O-REUSE.
- RV-PD-04: R-B2 (85 GraphFactors / 13 GraphRank / ModelBridges), R-A1/R-A3/R-B1, O-R1-UC.
- RV-PD-05: O-D1/O-D2/O-D3, L-GRAPH, A-T16/T20/T21/T22/T26/T29/T34.
- RV-PD-02 remainder: Hypergraph, Games, GraphFactors/GraphRank; L-LONG (T36/T37); O-R1-PB.
- RV-PD-06–09 remainder: one-snapshot regeneration of id-matrix, decl↔ID map and import graph.
- Author approval: R05-05 (attribution in frozen FOUNDATIONS §12).

Fundamental questions (H09, general LSM-N01 and LSM-N04) are separate from all technical items above and remain OPEN. H10/H10-L are unchanged.
