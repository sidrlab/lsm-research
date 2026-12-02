# PD-29 — downstream declaration elaboration

Status OPEN / PARTIAL DESIGN. Parent 12966c9f7da98e8b13a9be64c37eb103ad6b94d6. Frozen theory 590bb0a94ff5c229951c226dfa107bc867215564; protected base e50316ac87f0ae76c7fa4695bbc3b7faacf8e879.

Diagnostic run [46775520537](https://github.com/sidrlab/lsm-research/actions/runs/46775520537), job 143099838397, diagnostic SHA 9a4b04a667c139c8809db89a27b7583965e72645: 24/33 elaborated with holes, 3 primary failures, 6 missing-library cascades. Synthesis now elaborates; Stage correction confirmed. Baseline CI [46775520540](https://github.com/sidrlab/lsm-research/actions/runs/46775520540) PASS.

| Module | First failure | Candidate repair |
|---|---|---|
| SequentialSynthesis | line 149, dimensions carrier unconstrained | dims:list nat in wins; likewise worst where only length is used |
| PriorityModels | line 21, type of empty node not inferred | theta:Structure in initial; future33 w:bool (proactive) |
| Models | line 18, unit shadows Datatypes.unit after importing VIII_Synthesis | qualify Datatypes.unit; explicitly type project16, obs16 and C16 Boolean parameters (proactive) |

Only the first three defects are machine-observed in this run. Additional explicit annotations are static preventive corrections in the same modules; their successful elaboration is unconfirmed. No mathematical clause or proof body intentionally changed.

Six downstream blocked modules: ModelBridges, CostModels, LateModels, EarlyModels, C28Operational, C28Semantic. No new verified proofs. 72 registered author IDs, 33 templates. O-ELAB/O-REUSE OPEN. C23/C26 semantic bridges OPEN; no changes to H10/H10-L or H09/N01/N04 status. Next exact-snapshot rerun, then generalized signatures and assumption audit. No mechanization, merge, theory edits or infrastructure changes on the design branch.
