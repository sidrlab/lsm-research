# PD-31 — bridge and operational signature elaboration

Status OPEN / PARTIAL DESIGN. Parent f39dd88031a36aec9dfb1ce5107dbf91ecee10ff. Frozen theory 590bb0a94ff5c229951c226dfa107bc867215564; protected base e50316ac87f0ae76c7fa4695bbc3b7faacf8e879.

Diagnostic run [46783084408](https://github.com/sidrlab/lsm-research/actions/runs/46783084408), job 143126012918, diagnostic SHA cf02b6c771ff472c69c7c5b72936eee6483c6467: 28/33 elaborated with holes, three primary errors, two blocked imports. PriorityModels, Models and EarlyModels now elaborate. All prior first failures absent. Baseline CI [46783084418](https://github.com/sidrlab/lsm-research/actions/runs/46783084418) PASS.

| Module | Machine-observed defect | Candidate correction |
|---|---|---|
| ModelBridges | line 16: if guard type not inferred | T27 Boolean flags explicitly typed |
| CostModels | line 86: theta if guard type not inferred | out33 typed Phase33, bool, nat, Act33 |
| C28Operational | line 32: list element type unresolved in trustedb | Node and Mode explicitly typed |

Preventive changes, not machine-confirmed yet: ModelBridges explicitly imports protected Machine and Jump as Core does for C06; CostModels goalEb has list(bool*nat) carrier; C28Operational authentic and profile_at typed Theta/Frame and Frame/Eval respectively. No change to admitted proof bodies or intended author clauses. T11/T27 natural-valued bridge examples versus rational-valued model flags must be reconciled by explicit transport/semantic audit, not treated as definitionally identical. No new global axioms.

LateModels and C28Semantic remain blocked by imports. C23/C26 not completed. O-ELAB/O-REUSE OPEN; 72 author IDs / 33 templates; no new verified proofs. H09/N01/N04 OPEN, H10/H10-L preserved. No mechanization, merge or revision 0.6. Next: synchronize exact diagnostic snapshot, rerun, then inspect complete generalized signatures and assumption inventory before O-ELAB closure. Compilation alone does not certify clause coverage.
