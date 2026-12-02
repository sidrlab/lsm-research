# PD-21 — early countermodel semantics, C01–C15

Status OPEN / PARTIAL DESIGN. Base 2f0d01e3e6ae6984320116b87c34da24e4332935. No compilation, Rocq or CI. No new verified proofs; canonical 72 IDs unchanged.

Read COUNTERMODELS C01–C15, Models, Core, Games, Strategic, Hypergraph, Choice, Layers and Repair interfaces. Retain C06/C07 existing direct VII reuse, C08 rational profile, not silently replace with finite simulations.

| IDs | Candidate bridge in EarlyModels | Remaining |
|---|---|---|
| C01–C03 | realized selector, actual minbad/colouring, kernel and fresh test | Elaborate generalized arguments; C03 follows actual T02 |
| C04–C05 | fixed quality across phases, actual Good, target determinacy | T11 general source audit separately |
| C06–C08 | existing ModelBridges/Core/Models retained | exact old-symbol reuse and computation encoding, rational nontermination |
| C09 | actual legal transitions, nonempty observation updates, R9 exact depth | prove code exhaustiveness and no history loss; elaborate Core.R |
| C10 | actual self-loop, fixed Good, accepting unsound verifier | map to independent certification contract |
| C11 | exact collective H on initial/final phase, actual R and minimal bad group | extensional list representation and nonempty-subregion conditions; r>=1 for singleton-union failure |
| C12 | actual finite phase belief transitions and R2 | show all reached codes, T22 strategy-area bridge |
| C13 | actual Repair.repair using three tests, goal unique common action, value 2 | implement decision reflectors; fixed-test lower uses Models.C13; type elaboration |
| C14 | actual VII language, finite image 2^j, strict all-level growth, legal activation, R14 exact horizon | bridge LayerGood and whole fixed benchmark, prove exact update and selector |
| C15 | strict language inclusion, no physical transition or pointwise code with no common policy | layer contract and proof/type audit |

C09: on the initial cell both actions are strict q-increases. After keep two observable singleton cells have one more step; after forget the constant observation gives incompatible actions. The exact horizon statement is over reachable information codes, not arbitrary subregions of the blind state. C11: H is hereditary within phase; r+1 initial worlds move together and violate collective capacity, despite every proper nonempty subgroup being feasible. For r=0 singleton feasibility is not claimed. C14: old prefix is retained, last known bit selects the next enabled channel; both new bit outcomes are realized until n. This is activation of a given channel, not synthesis of a new one. C15: the same language target can be unreachable by physical grammar or by lack of a common correct action.

## Additional formal-design defects observed during this pass

- Core.T02_common left side is missing the argument u to common. Its expression has type U -> Prop rather than Prop; static source diagnosis, not a compiler transcript.
- Core.T03_selector expands PolicyOK into the same existential selector assertion. It is a definitional equivalence, not the nontrivial cellwise-existence sufficiency in source. Retain only as definitional helper; T03_finite and explicit choice provide actual coverage, but the canonical general profile must be audited.
- Choice.T15_D/F/C/S, countable and related theorems refer to local Section variables classical, enumU, etc. only in prose/proof context, not all in theorem types. Admitted can erase essential hypotheses at generalization. In particular a theorem claiming nonconstructive selection needs explicit sufficient assumptions. Distinguish actual false stronger profiles from unelaborated signatures; no source defect established.
- Games.T19_down and T21_horizon similarly need local hypotheses explicit; this pass did not claim all required premises or complete repairs.

These are design defects, not new findings against accepted mathematical theory. Record under O-ELAB and semantic audit; next repair Core/Choice/Games and audit remaining T01–T27. Continue later models/priority bridges and reuse inventory. No change to frozen theory, H10/H10-L, H09/N01/N04, prior corpus, build or version.
