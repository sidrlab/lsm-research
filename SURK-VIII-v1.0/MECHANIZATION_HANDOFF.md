# MECHANIZATION_HANDOFF

Source freeze: theory 590bb0a94ff5c229951c226dfa107bc867215564; math d4ea1bf917225231d38071fbf8bef6ebacad0b8e; review 4e4b32169ae5b08819f2e63e9aa4fa860f9dbd9b; protected baseline e50316ac87f0ae76c7fa4695bbc3b7faacf8e879. Rocq 9.3.0 only.

**Status: OPEN — PARTIAL DESIGN.** No new statement is kernel-checked. No claim of full semantic coverage or approval for mechanization. English technical documents preserve canonical Russian mathematical sources by stable ID; no source changes.

**STOP: this checkpoint is not an authorization to mechanize.** First independent review of proof design, then close missing exact signatures and semantic bridges, owner approval required. Do not merge, edit theory/review branches, start revision 0.6 or comprehensive audit.

## Resume design
1. Checkout formal/surk-viii-proof-design at latest committed SHA; confirm ancestor 590bb0a94ff5c229951c226dfa107bc867215564. Read AGENTS, HANDOFF, RESEARCH_WORKFLOW, all VIII source/review documents, all relevant GSF/I–VII formal definitions. Review PD-00…PD-10; read PROOF_PLAN, VALIDATION, OBLIGATIONS, DEPENDENCY_GRAPH, FORMALIZATION_DECISIONS. All 72 IDs are registered, not all have complete candidate signatures.
2. Finish O-REUSE and O-ELAB in isolated temporary workspace; no actual proof work before owner gate. Resolve namespace/type issues and local logical assumptions. Check actual statement equivalence; no weaker replacement. For unsupported conclusions, report exact countermodel and stop theory changes pending owner.
3. Priority closure: T37 scheduler and two-stage proof signatures, C28 actual grammar/old cycle/countable supply, C29/C30 exact operational contracts; T38 finite dimension and actual graph/quotient/atomic/packet interfaces; T39 exact information state and all ell-invariance conditions; CE05-A–E; then remaining T/C rows. Full 72/72 statement-equivalent signatures and semantic acceptance required.
4. Independent review must separately review draft and source, quantify completeness and check assumptions. Do not approve by count alone. Stop at review/owner gate.

## After future owner authorization only
- Use Rocq 9.3.0 / Stdlib 9.2.0 (existing pinned environment); no toolchain upgrade. Reconfirm current build instructions and scripts against repository. Establish unchanged baseline and protected tree by SHA; count 801 is prior report, not newly executed.
- Stage minimal new VIII-only modules in order from DAG; prove helper lemmas, no admitted holes in active .v, no global axioms, no hidden choice. Conditional external facts remain explicitly labeled conditional and have independent proof obligations. No edits to existing .v or verification machinery without separate authorization.
- Reuse exact symbol interfaces; all .v.in only templates; isolated elaboration may detect draft errors and does not prove admitted theorem. After each proof use Print Assumptions and rocq check on compiled library, plus repository's canonical verification workflow. Preserve all previous 81 modules and eight libraries byte-identically. Fresh baseline and full new checks must be reported separately.
- Commit each isolated batch with theorem IDs, assumptions, obligations, precise output/logs, count of actual kernel-checked proofs, diff and SHA. Stop if source-equivalence fails. Never claim physical realization from formal model alone.

## Current handoff limits
No local Rocq command was run here. Full earlier corpus source reading and exhaustive independent semantic comparison not completed. Drafts may contain elaboration mistakes and insufficient premises. No new theorem verified. Next work is design completion, not mechanization.

## PD-10/11 update
GraphFactors.v.in, EdgePackets.v.in, ReviewModels.v.in and ModelBridges.v.in add candidate T11/T27/T32/T35, edge-packet optimum, C06/07/17/18/19/23/26 and CE05-A/B/C core signatures. No isolated elaboration or proof check. All 72 IDs now have named draft statements (some are only fragments or reuse aliases); this is not full exact-signature coverage. O-ELAB must check all Section variables used only in eventual proofs: Admitted may omit them from generalized types. Make local decision, choice or basis assumptions explicit where necessary; minimize them against source. CE05-D and several exact operational/graph bridges remain open. No acceptance status changed.