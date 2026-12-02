# PD-12 — T37: explicit nonanticipating policies and visible premises

Status: DRAFT / semantic design advanced, no elaboration, no proof execution. Source: REFLEXIVE_TRANSITION §7, T37, accepted SHA 590bb0a94ff5c229951c226dfa107bc867215564.

## Correction to PD-03
The earlier LinearAccess draft placed essential laws in Section hypotheses. With Admitted, hypotheses not occurring in the statement may not survive Section generalization. Therefore these are now explicitly named premises: WellFormed A, Sound, CompleteLinear, Physical k, PositivePrice. Their use is clause-specific; e.g. lower bound needs soundness, not completeness; physical feasibility uses independent Material and MountSpec. No new mathematical assumption beyond the stated profile is intended. The core algebraic feasibility theorem deliberately has no claim of physical realization. Admitted remains draft-only.

## Design progress
- Public reference policies cumulative_policy, tight_policy, two_policy. Each consumes Frame only; finite scan over span_enum and a compatible representative, never receives hidden v. Query selection independent of true world. Decoding from arbitrary compatible representative is justified by the row-span condition.
- cumulative: choose any new direction in A until A⊆Q; invariant Q=M_i, queries count rank M_i.
- tight: choose independent directions in A∩(U_previous+W_current); invariant Q=U_i at mount; exact simultaneous prefix count, not only final.
- two-stage: first read W1; decode y1 before closing A1; compute B,T via public Φ. Choose lifts from A∩T whose images are independent modulo B+Q, then lift π_B(T) via A∩(B+T); after mount fill (Q+T)/Q from B. This is one policy on all branches. New directions add one to rank; termination via lexicographic remaining stages / n−rank Q.
- run_prefix_split, posterior_exact/affine, cost_exact make explicit the missing history/price bridges. The prefix split is at the actual mount, not the final history. Need induction on run concatenation, append transcript, certificate soundness, annihilator.
- factor_code: values of basis Ustar; fibers = cosets of annihilator, all length-rank codes realizable, retained query descends. Need exact public history and contract transfer to actual quotient; cannot infer from code alone.

## Remaining
T37 signature coverage improved, still OPEN: all proofs and isolated Rocq elaboration, true quotient execution transport, physical contract instances (especially C28/29), complete CE05-A/B/C. The two-stage helper F2.two_stage_construct needs ordering/scan invariants above. No new verified theorems. Decisions: exponential finite reference algorithms (no efficiency claim), explicit proof premises, retained physical grammar as independently specified contract. No edits to accepted theory, previous .v or build. 72 IDs remain in registry. Next PD-13: T39 exact policy/cost bridges and C32/33.

SHA: commit introducing this file.