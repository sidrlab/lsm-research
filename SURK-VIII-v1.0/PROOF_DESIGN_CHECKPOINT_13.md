# PD-13 — T39: exact history, budget, and observable-cost bridge

Source: LSM-N04 T39, R05-02, CE05-E, C32/33. Status DRAFT / OPEN, not checked.

## Main changes
1. ActionComplete explicitly required by Bellman equivalence, attainment and infinity; otherwise a valid action outside the scanned list would break completeness. SetExtensional explicitly required for equality under set representation. CompressionOK carries CostIndependent, invariance of admissibility and Goal as actual premises (not unreferenced Section hypotheses). R05-02 implemented at the signature level.
2. Independent public history policy semantics: reachable finite prefixes only by admissible common action and nonempty realized label, terminal stop mandatory. wins_history requires every reachable nonterminal to be actionable and below depth n. T39_history_optimum connects this semantics to J, via conversion between bounded plan and history policy. reached_can_finish preserves an individual actual pair through a continuation; no maximum from one trajectory combined with a cost from another. T39_all_prefix_budget and T39_initial_threshold cover every prefix and reserve, not just final cost.
3. Observed d specialization: each outcome price must equal observed_cost(s,a,z); uniform accumulated costs preserved after update. Residual Bellman uses branch price + residual, terminal reserve; proves J=d+residual without subtraction, including infinity. Retain d wherever it affects constraints; dropping it from state requires an additional exact factor.
4. Unbounded horizon: finite-branching compactness is an explicitly conditional local theorem; independent König obligation remains. Finite exact resource graph transfer to T34 is still separate. No claim that an infimum over n is attained.
5. Corrected unused untyped terminal state binder and made recursive structural argument explicit. No typecheck (Rocq not installed).

## Proof dependencies
Cost.maximum_translate + finite extrema and nonempty branches -> T39 exact -> history conversion -> all-prefix budget. For residual: translate min/max and +∞ under addition; for ell: support, maxplus and invariant Goal and admissibility. For unbounded conditional: verify actual finite branch tree prefix closure and local classical/choice requirements.

## Remaining
C32/C33 concrete T39 instances; CE05-E actual optional ell and value; general R4 static unique/alternative installation; T34 resource embedding; T31/36/37 price model transports; exact finite-branching compactness proof plan. The new definitions do not complete mechanization. All 72 IDs remain registered, no new verified theorem. Next PD-14: concrete C32/C33/CE05-E, C28 operational resource model.

SHA: commit adding this file.