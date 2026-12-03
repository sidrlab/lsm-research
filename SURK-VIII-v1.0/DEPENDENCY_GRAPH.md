# R4 — дельта зависимостей

Это overlay к реестру снимка 55f35ea, отсутствовавшему в базе текущей ветки.
Никакие исходные импорты R3 не изменены.

Изолированная машинная цепь:

```
pinned git archive -> extract.py -> Extracted (только определения)
Stdlib -> FiniteCarrier
Extracted -> Counterexamples
FiniteCarrier -> AdapterCore
FiniteCarrier + Counterexamples + AdapterCore -> Audit (Print Assumptions)
```

Нет импорта ни одного admitted proof R3. `node_dec` в slice реализован
локально с Defined. Cost stand-in применяется только к control-flow CBpolicy.
`run.sh` запускает rocq check и требует замкнутых assumptions каждого claim.

Математические блокировки:

```
finite carrier + all-state lengths + bounded reachability
 -> target/access/enc correctness
 -> transcript-based sound + complete certificates
 -> faithful coordinate adapter / separate span adapter
 -> uniform policy simulation + exact costs
 -> Independent / Dependent rank / ablation
```

Отдельно: chronological state_of -> Public projection -> profile-local cost
recovery. CBpolicy repair -> real cost-blindness witness.

Графы: 21 clause generator proofs -> ordinary chain composition;
explicit payload translators + composition law -> certified composition.
Equality public_word не влечёт equality payload или acceptance F вместо F².
PD-39 остаётся внешней открытой зависимостью RCC-09. Tuple/Space proof holes
не исчезают из-за типизации C17/window. Полный line/dependency audit OPEN.
