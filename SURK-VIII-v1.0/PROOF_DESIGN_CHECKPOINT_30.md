# PD-30 — explicit rational/natural scopes and calibration signature

Status OPEN / PARTIAL DESIGN. Parent f75bd07fa2ff93e9cae20cc3fe97fb29cd166fa1. Frozen theory 590bb0a94ff5c229951c226dfa107bc867215564; protected base e50316ac87f0ae76c7fa4695bbc3b7faacf8e879.

Diagnostic run [46782456495](https://github.com/sidrlab/lsm-research/actions/runs/46782456495), job 143123859644, diagnostic SHA 5537a63302490c22f6f79ee9468ec61d59ac8e05: 25/33 elaborated with holes, 2 primary errors, 6 downstream missing imports. SequentialSynthesis now elaborates. The previous first errors in Models and PriorityModels are absent. Baseline CI [46782456599](https://github.com/sidrlab/lsm-research/actions/runs/46782456599) PASS.

Primary failures and candidate repairs:
- PriorityModels line 57: next_code_correct has unconstrained return carrier for theta. Bind theta:Structure, s:State, p:bool, matching the already declared calibration semantics.
- Models line 57: QArith notation expects length D to be rational. H11 is explicitly a natural cardinality predicate per frozen COUNTERMODELS C11. Scope natural counts, indices and lengths after C08; retain explicit rational functional comparisons in C04/C05/C16 and existing C08. Do not change the rational sequence qseq. Source examples C13/C14/C24 are counts, not rational-valued carriers.

Preventive annotations (not independently confirmed compiler failures): explicit list bool / Node for C28 witnesses, list(bool*nat) for pay33 and ellE, bool for ellE world, list nat for tests13. These annotations are candidate elaboration repairs. No proof acceptance or theorem weakening intended; review generalized signatures before closure.

Six blocked imports: ModelBridges, CostModels, LateModels, EarlyModels, C28Operational, C28Semantic. O-ELAB/O-REUSE OPEN, C23/C26 OPEN. 72 author IDs / 33 draft modules, no new verified proof. No mechanization, merge, theory edits or changes to registered verification infrastructure; H09/N01/N04 remain OPEN, H10/H10-L preserved. Next: exact-snapshot diagnostic and continue until all modules elaborate, then inspect generalized types and assumptions.
