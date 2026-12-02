# PD-35 — explicit family-level T25/T29 and scope hygiene

Status PARTIAL DESIGN / OPEN. Parent fb96ddfd46570dfcc00c35492cafe24dcbc449dc. Frozen theory 590bb0a94ff5c229951c226dfa107bc867215564; protected base e50316ac87f0ae76c7fa4695bbc3b7faacf8e879.

PD-34 diagnostic run 46791086369 and canonical run 46791086378 were in progress at the last check in this checkpoint. No claim of new machine PASS. Previous confirmed parent inventory remains PD-33 (46790072493), 1326 constants, 500 explicitly admitted holes. Source and actual Check outputs from artifact 15560801955 were consulted read-only.

## E3 sample: Choice T16, T25, T29
Frozen FOUNDATIONS.md VIII-T16: finite indicators, countable stable array, selector sufficiency does not imply recognition; VIII-T25: closed deterministic postprocessing cannot grow D, finite translated atoms preserve F/C/S/D with old tests retained; VIII-T29 (§15.3): each program total on realized image, finite transcript, countable family preserves C/S/D, compactness additionally preserves F. No effective uniform depth claimed.

Actual parent Check outputs showed duplicated nonempty stock, stock coverage, and equality-decision premises in T16_indicators and selector_of_indicators; indicators_of_selector had irrelevant finite-stock hypotheses as well. T25_closed/no_D_gain duplicated extensional initialization. T29_local/compact duplicated totality, and execution_stable/finite_transcript inherited totality unnecessarily. Remove only the unused Section hypotheses nonU/allU/eqU, init_ext, total, retaining explicit theorem-local conditions. Source search in the prior 33-module artifact found no uses of the affected theorem/helper names outside Choice and no use of removed names in Choice except declaration sites. No proof bodies changed.

## Missing family-level clauses
Three new candidate statements (Admitted):
- T25_finite_family: retained old language plus finite-expressible new atoms gives bidirectional full-profile inclusion. Proof plan: tagged parity atoms and T28 atom characterization/order.
- T29_family_atoms: family_realizes records fixed per-index start and transition program, with finite actual terminating run producing each new bit for every world. Actual Check of execute: State -> (State -> Instruction State) -> nat -> State -> stream -> option bool (State is a Type parameter). Locality follows from finite transcript replay and monotonicity in fuel; no hidden world input.
- T29_family: explicit local DecProp/CountChoice; C/S/D preserved in both directions, compactness implies full F/C/S/D preservation. Use T28_C and protected VII compact local-to-finite results; the latter exact reuse adapter remains O-REUSE. Family realization is an explicit semantic witness, not an extracted effective generator. No claim of minimal classical strength. A uniform State type can encode heterogeneous program states by a dependent sum; no such adapter has yet been formalized.

These address missing candidate signatures, not proof closure. Remaining T25/T29 gaps: full internal history, arbitrary noncompact strict F example, deletion monotonicity, exact effective-resource qualifications and source equivalence. No changes to theorem text, protected corpus, canonical verification, author gate, H10/H10-L. H09/N01/N04 OPEN. O-ELAB E3, O-REUSE, C23/C26, full 72-ID clause audit remain OPEN. Re-elaborate exact snapshot; expected inventory delta +4 constants (family_realizes and three theorem declarations), +3 admitted holes, assuming the scanner covers the new declarations. Counts not yet observed. No mechanization, no merge.
