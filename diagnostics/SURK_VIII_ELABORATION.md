# Isolated SURK-VIII draft elaboration — diagnostics only

Design base: 82badf93cb211426a54d980eff62169ec91f63cf. Normative image: rocq/rocq-prover:9.3.0-ocaml-5.4.1-flambda.
This branch is disposable and must not be merged. Existing verification workflow,
theory, corpus manifest and all registered .v files remain unchanged.
The extra workflow runs on pushes to this diagnostic branch only.

The read-only source is copied into a temporary container directory. First compile
the 81 registered dependency modules with their eight project load paths. Then
copy .v.in to a separate temporary directory as .v and use rocq dep/compile.
Keep all logs, including errors and downstream failures. The strict 81/8 counts
are specific to the frozen baseline. Draft results with Admitted are only
elaboration results, never proof verification or an acceptance gate.
No drafts are registered in the corpus; no edits, theorem proofs or report
updates are performed by this job. It may fail on the currently known draft defects.
The diagnostic configuration itself needs a first actual run to be validated.
