# PD-23 — finite hypergraph premises and protected reuse

Status OPEN / PARTIAL DESIGN. Parent `ec598e630c3aceea9bff9bcf0faecb25bf51d443`. No Rocq executable; no typechecking, proof checking, or CI run.

- Static declaration-name scan of all 32 .v.in templates (simple comment stripping and line-start declaration matching, not a Rocq parser) found duplicate R in VIII_Games across two Sections. Renamed hereditary recursion to R_belief with its internal references. No qualified uses found in the other draft scans.
- Hypergraph exposes finite carrier/action coverage, distinctness, nonempty carriers, equality and Good decisions in explicit FiniteProfile binders for T04/T13/T14. Example of an invalid old signature: W=unit, worlds=[tt], U=Empty_set, actions=[], E=[tt]. E is minimally bad but length E=1 > length actions=0. The source requires nonempty actions. This is a defect of the draft, not of accepted theory.
- Added attained finite cardinal minimum for T13 assuming individual feasibility; added budget/minimum equivalence for static weighted test libraries under local decisions and shared Cost. No claim of adaptive or physical equivalence. Compact finite-subcover and local classical assumptions made explicit; realization/antichain premises explicit.
- Reread 11 protected files and recorded concrete signature/adapter boundaries in REUSE_AUDIT.md. O-REUSE remains OPEN; no new theorem has been typechecked.

Design decisions: full explicit finite profile first (audit minimal constructive premises later); finite static subsets without repetitions, shared ordered additive Cost; keep compactness as a local premise, not a global axiom. All statements are candidate .v.in interfaces.

Still required: complete 72-row clause-level equivalence and assumption audit; actual T31/T36 certificates, physical and erasure models; T37–T39 and late C-model bridges; complete reuse/isolated elaboration; no gate for mechanization or independent acceptance yet.
