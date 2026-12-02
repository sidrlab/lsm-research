# PD-20 — T31/T36 general profiles and first clause audit

Status: OPEN / PARTIAL DESIGN. Base a14946ca1613d0f8f8eaf6b335e524d5538c3405. Theory 590bb0a94ff5c229951c226dfa107bc867215564. Review 4e4b32169ae5b08819f2e63e9aa4fa860f9dbd9b. No Rocq/coqc/opam executable found locally; no elaboration, proof verification or CI execution.

## Source comparison
Read frozen REFLEXIVE_TRANSITION §§5–6 / T36, corresponding FOUNDATIONS text, Synthesis/F2/Cost/LinearAccess drafts, PD-12/18/19, review THEOREM_AUDIT and VERDICT. T31/T36 judged OK by the independent mathematical review; no source defect established here. Branch head matched base exactly. Recursive tree comparison against e50316ac87f0ae76c7fa4695bbc3b7faacf8e879: 102 protected paths (all .v, _CoqProject, verification/ and .github/ blobs), identical mode and blob SHA; no truncated trees. Existing count 801/81/8 is historical, not newly computed.

| Clause | Old gap | Candidate in SequentialSynthesis | Remaining |
|---|---|---|---|
| T31 exact worst cost and capacity | nat only | cost_bound, T31_budget_general | Show schedule_ok and cost_bound equivalent to actual read/mount execution and source contract; elaborate |
| T31 nonempty finite M | leaf count only | T31_posterior_singleton, T31_stage (existing) | Explicit ceil-log equivalence and actual certificate/installation transfer |
| T31 restricted alphabet | absent | T31_restricted | finite realized query tree, no guessed identification on impossible branch |
| T31 affine minimum | absent | T31_affine | independent basis cardinality, dual query construction |
| T31 amortization | absent | T31_evaluation_minimum, T31_amortization_nat | N independent adversarial evaluations and additive real/rational price profile; no physical energy assertion |
| T36 affine posterior | ambient rank | restrict, affine_posterior, affine_necessary | exact dual-coordinate isomorphism and finite enumeration |
| T36 arbitrary public reveal | rank helpers only | trace, replay, prefix_lower, reference, prefix_exact | proof that fresh extends rank, canonical finite policy and realized prefixes |
| T36 price/increment | no actual policy cost | prefix_price, rank_price, price_exact | fixed-map closed threshold and resource/slot semantics |
| T36 adaptive minimax | mandatory paths only in prose | target_only, mandatory_minimax | compare same theta; no claim for query-dependent path |
| T36 independent block synthesis | prose | tagged, instruments, mount_bridge | actual mounting and old instrument availability contract |
| T36 certificates/erasure | prose | signed_combo, combo_sound/complete | explicit executable checker and full erasure vs transcript-only C27 bridge |

## Mathematical argument / boundaries

T31: for every reachable old S of size n+j, distinct nonzero rows, number of candidates is 2^n-1-n-j. A tree with all realized leaves at depth at most n-1 has at most 2^(n-1) distinct outputs. At each stage choose a hard theta independently of prior history. In a nonnegative ordered additive monoid, monotonicity and associativity give lower bound for a sum of stage costs, no subtraction or strict cancellation necessary. Query coordinates for upper bound, mount once. The algebraic budget theorem is not yet the full actual installation theorem. Singleton posterior identifies the coefficient but strict P1 growth also requires nonzero/new relative to old physical interfaces. Nat amortization only states arithmetic; repeated zero-path adversary and price conversion are separate obligations.

T36: B is a known independent basis of V, restrict maps ambient row y to its evaluations on B. For compatible theta and v, their difference belongs to V and annihilates queried rows. If some target restriction is outside span of restricted queries, separation produces another compatible parameter with a different target value; replay forces same mounted code, contradicting correctness. Thus hrank <= hcount on each realized prefix. The explicit public policy scans current L, keeps a row iff its restriction extends accumulated span, queries those original ambient rows, and decodes from a finite compatible representative. The invariant is equality of queried and target spans, with independent query restrictions. Each branch achieves exact prefix counts without future map. For mandatory reveal (only past correct signatures), induction fixes the same sequence of maps for each theta across winning policies, so the reference reaches the true minimax. Arbitrary transcript-based reveal has no such global claim. Prices include all accounted installation costs; unaccounted side channels excluded. Tags and disjoint known blocks ensure P1 growth on one independent evaluation domain, not D growth. Certificate combinations use actual logged row-answer pairs and affine offset; soundness must quantify over every compatible parameter. No external choice or global EM needed in finite reference profile beyond existing decidable row equality.

## Audit notes
- T31_schedule existing type needs isolated elaboration: recursive binder named S may clash with nat constructor in pattern; verify structural recursion on k and constructor naming. Do not claim compiler error without compiler.
- T36 old Synthesis.T36_necessary is ambient full-access case, not a faithful replacement for affine restriction.
- In new module all essential assumptions appear in theorem conclusions/premises rather than Section hypotheses. No admitted proof is a verification.
- target_only is an explicit restriction on R; well-formed dimensions on unreachable histories can be normalized without changing any actual run; formal extension lemma still needed. No physical or effective-real-world inference from abstract row arithmetic.
- The full 72-item audit, old-corpus reuse inventory, PD-00–17 reading and other draft inspection remain incomplete. Do not claim design closure. Next PD-21: C01–C15 actual model bridges and explicit assumptions; then continue remaining IDs and O-REUSE/O-ELAB.

No changes to frozen source, H10/H10-L, H09/N01/N04 status, previous formal corpus, CI or version. No mechanization, merge, revision 0.6 or comprehensive audit. SHA: commit introducing this file.
