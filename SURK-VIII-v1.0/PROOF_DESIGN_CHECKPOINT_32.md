# PD-32 — universe-polymorphic cost transport and C28 profile carrier

Status OPEN / PARTIAL DESIGN. Parent d54407d6cac9c9de3fdb42f93303191510459d9f. Frozen theory 590bb0a94ff5c229951c226dfa107bc867215564; protected base e50316ac87f0ae76c7fa4695bbc3b7faacf8e879.

Diagnostic run [46786572622](https://github.com/sidrlab/lsm-research/actions/runs/46786572622), job 143137972495, diagnostic SHA 966b85c28d6986edd3335db4eb7a36c71a7fc219: 30/33 elaborated with holes; two primary errors, one blocked import. ModelBridges and CostModels now elaborate. C28Operational advances from line 32 to line 168. Baseline CI [46786572575](https://github.com/sidrlab/lsm-research/actions/runs/46786572575) PASS.

Primary defects:
- LateModels line 158: K.NatCost rejected by Q.prefix_price (universe inconsistency Set = VIII_SequentialSynthesis.prefix_price.u0). Cost declares universe polymorphism, whereas its consumer SequentialSynthesis did not. Candidate repair: enable universe polymorphism at the consumer module declaration, preserving the generic Cost carrier and avoiding specialization to Set or weakening the C27 reference. All exported signatures of SequentialSynthesis must be re-elaborated, including previous successful uses.
- C28Operational line 168: map result element type unconstrained in the profile-length clause. Bind x:Eval (Node -> bool), not an arbitrary output carrier. This is the intended evaluation-world quantifier of C28. Annotate w:list bool in the adjacent surjectivity clause for clarity. This second annotation is preventive, not an independently observed failure.

C28Semantic blocked by C28Operational. No proof bodies changed, no new global axioms. No proof accepted. 72 author IDs / 33 templates. O-ELAB/O-REUSE and C23/C26 OPEN; H09/N01/N04 OPEN and H10/H10-L preserved. No mechanization or theory changes. Next: rerun exact snapshot; audit generalized declaration types, universes and assumptions, including the new universe-polymorphic cost consumer. The natural/rational T11/T27 semantic transport remains separate. Compilation is not semantic validation.
