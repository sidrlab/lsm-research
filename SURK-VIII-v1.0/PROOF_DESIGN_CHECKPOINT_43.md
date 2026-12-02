# PD-43 — independent archive reconciliation and contract/reuse audit

Status PARTIAL DESIGN / OPEN. Input design c03e5c96f840404494797e74ffb01edcd82391f7; diagnostic b3da9a1b7c967b15593b4aac35b2c7e6c0de6ee8; frozen theory 590bb0a94ff5c229951c226dfa107bc867215564; protected e50316ac87f0ae76c7fa4695bbc3b7faacf8e879. No draft or canonical verification infrastructure changes in this block.

## E1 and protected baseline — PASS for input design

Diagnostic run [46799520093](https://github.com/sidrlab/lsm-research/actions/runs/46799520093), job 143182052477, artifact [15565257891](https://github.com/sidrlab/lsm-research/actions/runs/46799520093/artifacts/15565257891), 1762899 bytes. Independently downloaded and recalculated SHA-256: 438afdf82fcde2800e93615b1420fd78c142a3bc1ea7c5f331c39ee8e6693dc4, equal to upload digest. scope.txt records both exact SHAs. version.txt and opam.txt establish Rocq 9.3.0, Stdlib 9.2.0, OCaml 5.4.1. baseline.tsv: 81 COMPILED; drafts.tsv: 33 ELABORATED_WITH_HOLES. Git tree comparison (all four recursive listings non-truncated): diagnostic and design differ only in .github/workflows/surk-viii-elaboration.yml, diagnostics/SURK_VIII_ELABORATION.md and diagnostics/surk-viii-elaboration.sh; every draft blob identical. Independent calculation of Git blob SHA-1 from each archived source.v.in agrees with all 33 exact design blob IDs. Protected .v, _CoqProject and verification/ paths show zero differences to protected base. Frozen VIII source files outside explicitly designated design files show zero differences to frozen SHA.

Canonical run [46799481741](https://github.com/sidrlab/lsm-research/actions/runs/46799481741), job 143181917413, head exact design, SUCCESS. Downloaded artifact [15566360523](https://github.com/sidrlab/lsm-research/actions/runs/46799481741/artifacts/15566360523), independently recomputed SHA-256 41b7d06097cf19b1e114325351912b15f603b269e6661029ab18a4458f01f3b9 matching API digest. corpus/results.json reports exact design SHA, passed; 801 proof and 466 definition records, all verified and Closed under the global context; 81 registered sources, eight libraries, no missing/unregistered paths. Kernel status passed, all four unsafe-condition fields <none>. Eight finite checks passed. These are protected-corpus results, not results for VIII. No local Rocq or local Git network access; actual compiler execution was GitHub CI.

## E2 independent inventory, context and source reconciliation

All 33 source.glob MD5 headers and F-library names reconciled with archived sources. Reconstructed inventory from source-spelled declaration tags prf/thm/def/ex/inst/coe/subclass/canonstruc/scheme/ax, using exact byte offsets, compared all 1606 unique qualified names, kinds and offsets to inventory.tsv: zero differences. All 1606 Check and 1606 Print Assumptions files exist and are nonempty. Classification reproduced from raw assumption text, not by trusting context.tsv:

| Class | Count |
|---|---:|
| Source-spelled constants queried | 1606 |
| Closed-reported definitions | 810 |
| Open context | 796 |
| Self-listed admitted obligations | 607 |
| Of those proof declarations | 560 |
| Of those admitted definition/data obligations | 47 |
| Dependent-only definitions | 189 |
| Distinct external assumption names in queried output | 0 |

The union of 607 printed assumption names is exactly the set of self-listed names and exactly the 607 source Admitted terminators (comment-aware byte-offset association to declarations, zero discrepancies, no declaration with multiple such terminators). No explicit source Axiom/Parameter/Conjecture or disabling of universe/guard/positivity checks found by static scan. Removing reflexive self-edges, the reported transitive assumption relation is acyclic (this is NOT the future proof dependency graph: admitted bodies conceal actual intended dependencies). All 560 proof-tagged entries have an open context. 810 closed-reported definitions are not proofs of the source theory.

Inventory limit: source-spelling filter deliberately omits record projections/constructors/inductive types and generated schemes; glob inspection found 132 proj, 206 constr, 68 ind, 236 non-source-spelled scheme records (record counts, not distinct theorem counts). Check output has Printing Universes and Printing Implicit; this is not a full universe-constraint dump. E2 artifact/inventory/assumption subaudit PASS; E2 overall OPEN for semantic minimization of Section arguments, generated interfaces and universe constraints. E3 OPEN. Do not replace this with an unqualified O-ELAB PASS.

Reproduction with downloaded ZIP and repository checkout: see PD43_AUDIT_REPRODUCTION.md. The analysis of source bytes and output files was performed locally with Python, not a second Rocq compilation.

## Name coverage, not clause acceptance

Every T01–T39 and C01–C33 has at least one source-spelled constant of form ID or ID_suffix in actual inventory. Counts in ID order (counts include models/definitions and multiple profiles, not proofs):
- T01–T39: 3,4,7,4,1,1,1,3,2,3,1,3,4,11,8,3,5,4,1,5,2,2,2,3,3,2,2,5,4,3,9,1,8,4,7,8,14,20,13.
- C01–C33: 2,2,2,2,2,1,1,1,3,2,4,2,2,5,2,1,5,1,1,1,1,1,18,2,2,14,5,26,4,3,7,9,4.
- CE05-A: 3 ReviewModels + 4 AccessRegression; B: 3 ReviewModels; C: 2 ReviewModels + 3 AccessRegression; D: 4 FiniteSupport.VIII_ReviewD; E: PriorityModels.CE05_E and CostModels.CE05_E_value. Name presence is not source-equivalence, especially where model clauses are split.

## C23/C26 exact generalized signature review (PD-42 additions)

Reread frozen COUNTERMODELS lines 68,74 and FOUNDATIONS 306–347. All eight added/updated contract targets identified in ModelBridges actual Check files 170,171,173,175,177,235,236,237. In particular:
- Finite23.C23_final_contract: forall K:Field, X:list P23, allowed23 X -> (final_contract23 K X <-> length X<=3).
- C23_full_maximal: all four drop23 p maximal, pairwise distinct modulo same23, every maximal equivalent to a drop, no greatest. No lost allowed-stock or field argument.
- C23_full_equal_positive_optima: forall K w:nat, 0<w -> all allowed compatible X optimal iff length X=3; each drop has price 3*w and is allowed/compatible. Explicit nat specialization only.
- C23_full_deleted: deletion is a restricted stock; every allowed_deleted23 candidate compatible and below drop23 p; any greatest equivalent to drop. Does not assert syntactic equality of lists.
- C26_final_contract: forall K X, allowed26 X -> (final_contract26 K X <-> True).
- C26_full_redundant: allowed full stock, both ranks 2, stock length 3, all subsets compatible and below full, each drop permitted and length 2, equal quotient, any greatest equivalent, not disjoint.
- final_contract23/26 each has nine admitted dependency names; the six theorem targets above have respectively 10,11,11,11,10,11. None is closed. The proofs cannot be certified by evaluating a rank function that depends on admitted conn_dec.
- The contracts include exact finite post/next, onto image, H reflection, trace and unit acceptance, terminal, Good/safe/progress, all finite horizons and Büchi equivalence, retained-weight-class equivalence. Unit/identity profile is sufficient for the exhibited concrete source models; not a proof of the general T32/T35 semantics. No new model expansion warranted.
- Remaining C23/C26: concrete connectivity/decisions, local saturation/stability, actual field cycle and weight-class bridge, T18/T21 semantic realization and general contract connection. C23 equal-positive ordered additive weights reduce to strict monotonicity of n-fold sum for w>0; nat target alone is narrower than arbitrary ordered additive weights. Preserve this distinction.

## General T32/T35 bridge: proof-design obligations (not new theorem claims)

Actual GraphFactors Check indices 33/34 include V,E,P,Act,Obs,Meta, enumerations with coverage/NoDup, decidable vertex equality, side/orientation/pair validity, local nondead/stable/saturated, K, explicit LocalStructure, allowed X (and disjoint M for T32). Several Section premises are repeated in LocalStructure; no loss found in these sampled premises. GraphFactors.full_factor is only saturated / stable / cycles_exact. The frozen theorem's exact structural, protocol, information and game contract is strictly more descriptive; concrete ModelBridges do not close the general gap.

Required one-way proof chain (avoid circular invocation of T32/T35):
1. Build actual finite quotient carrier Q of represented classes, not whole V codomain of repr. Prove q onto Q and q(v)=q(w) iff H_X connectivity. Retain edge identifiers E and endpoints; no collapsing parallel edges. Use indexed finite carrier or explicit representative data; do not assume proof irrelevance/function extensionality merely to identify quotient carriers.
2. Prove saturation/stability generated from singleton stock along finite paths. For each edge of H_X, quotient through singleton before q_X; image equality under coarsening follows by existential witness substitution. Extend along paths; R coordinate replacement yields equality of all finite-arity relations. Use SURKIV.Factor.tuple_exact_factor (and tuple_factor_unique on actual onto carrier), not an independently assumed exact factor. For a family of relations instantiate pointwise per relation.
3. Define exact quotient transition by existential image. For each representative v of class c, stable gives matching successor for every realized labelled transition from c. Prove both trace inclusions by induction on history; use actual public action/certificate code bijections, terminal output and no hidden metadata. Distinguish enabled-only from unconditional labelled stability and do not silently impose nondead/decidability outside source profile.
4. Map nonempty beliefs by image, prove onto (preimage of a nonempty target belief), exact post and Next, H and Good reflection. Collective H not inferred from pointwise labels: require source's local/reflecting profile or explicit condition. Certificate acceptance must commute on actual history and action-certificate codes, not just one unit model. Apply actual T21 finite and T18/T21 Büchi semantics with explicit finite decision/profile conditions; verify no extra resource state lost.
5. Compute r_H and r_L on actual vertex/component enumerations; rank-nullity over K or direct forest/chord basis yields cycle dimension change r_H-r_L. Identity on retained edges gives old cycles subset of quotient cycles. Prove equality iff zero defect; use finite basis proof not admitted numerical rank. For disjoint generators r_H=|X| and forest iff r_L=|X|. For overlapping use rank difference and prefix forest reduction; actual GraphRank forest representation must be connected to r_L, not another independently assigned rank.
6. Cochain class pullback is identity on E, direction quotient -> original, always onto since same coefficient representatives; injective iff cycle spaces equal. Use indicator gradient to separate any added cycle: choose vertex v with nonzero original boundary; pairing with gradient of p=1 at v, 0 elsewhere equals that boundary (up to fixed orientation sign). Conversely, duality via VI closed routes and cycle-chain pairing; details in REUSE_AUDIT. No assertion of natural H1=H^1.
7. Full contract iff rank criterion: forward implies cycles_exact by actual fixed-edge cycle map, reverse uses steps 1–6; only then lift T33 optimization, T35 maximality/greatest/prefix and concrete models. No circular use of target full contract as a hypothesis.

Important open premise: GraphFactors coeff=E->F K with only es:list E, NoDup, Prop-valued coverage; VI chart_onto/quotient_dimension require informative edge equality ieq. Neither a Prop coverage witness nor a decidability proposition may silently be eliminated into Type. Supply explicit finite indexed presentation/decidable equality witness with a source-equivalent representation adapter, or prove an alternative without that extra choice. This is a proof-design gap, not an established countermodel to the frozen theorem. No global axiom allowed.

## Gate

O-ELAB E1 PASS for input; E2 evidence subaudit PASS but overall E2/E3 OPEN. O-REUSE library namespace and selected exact interfaces reviewed; full eight-library per-result audit and verified adapter design remain OPEN. O-GRAPH/general contract OPEN. All 72 named IDs and CE05-A–E observed; full clause audit not completed (T31–T39, C23–C33 remain priority). No source-equivalence or mechanization acceptance. No fundamental author-theory countermodel established here. H09/N01/N04 OPEN, H10/H10-L unchanged. No draft modification, no new proof, no merge, no 0.6. Independent final review package cannot be marked ready. Next: finish exact general contract interfaces and E3, audit all priority clauses and remaining fragment rows before independent review. Any changed draft requires fresh synchronized diagnostics.
