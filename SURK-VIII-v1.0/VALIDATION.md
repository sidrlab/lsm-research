# PD-FINAL-R4 — валидация и точные границы свидетельств

**Контрольная точка, не close-out.** Объект R3 —
`55f35ea08fb13a5366129b5e6b45458299ddfe8a`;
публикация — ветка `arena/6fed99c5-lsm-research` (база 9da5efb, не R3).

## Проверено локально без Rocq

1. Git-объекты protected/frozen и 33 draft blobs reconciled через
   `diagnostics/pd-final-r4/preservation.py`; существующие `.v`/`_CoqProject`
   текущей ветки не изменены. [Снимок проверки](evidence/pd-final-r4/preservation-initial.json).
2. В sandbox нет rocq/coqc/opam. Локальная kernel-проверка не заявляется.
3. 7/7 тестов `tools/universe-graph.test.mjs` исходного R3 прошли Node.
4. Повтор archived universe audit на `evidence/ci/09b1fc6/`:
   450 changed; классы 315 TYPE_CHANGED, 18 POLY_STATUS_CHANGED,
   49 positional renaming, 5 entailment equivalences, 62 strict generalizations,
   1 instance arity; hidden_strengthening=0. Использованы **оба** archived графа
   с флагами `--graph` и `--graph-ref` (не перепутать с `--ref-graph`).
   [Сводка/хеши входов](evidence/pd-final-r4/archived-universe-replay.json).
   Это replay прежних данных, не новый cross-environment audit R4.
   Все 33 draft blobs 55f35ea побайтно совпадают с 09b1fc6 (пустой git diff).
5. Повтор original id-matrix со старой `09b1fc6/signatures.tsv.gz`:
   ids=77, located=77, named=77, C2 fail none. Это traceability/typing,
   а не семантический PASS 77 результатов.
6. Source-level дельта шести R3-файлов: 204 entries; непроверенные помечены
   OPEN/NOT_REVIEWED. Это не замена compiler inventory 278 additions.

## GitHub CI: отдельные объекты проверки

Workflow `.github/workflows/pd-final-r4.yml` имеет три независимые задачи:

- `regressions`: извлечение определений из pinned R3, новые завершённые proofs,
  Print Assumptions каждого claim и rocq check. Не импортирует admitted proofs.
- `reference-diagnostics`: исходный скрипт R3 на **неизменённых 33 шаблонах**,
  2096 queries, 942 closed-reported и 1154 open/other contexts. Это не proofs.
- `reference-verification`: исходный verifier R3 на его защищённом корпусе;
  эти 801/81/8 не импортируются в текущую ветку.

Стандартный `Research verification` проверяет **старый корпус текущей ветки**;
его success нельзя выдавать за проверку VIII.

### История запусков (не скрывать неудачи)

| SHA ветки R4 | R4 workflow | Результат |
|---|---|---|
| d5093f2 | 47221235713 | FAIL: regression cardinality script; reference verifier первоначально без Node (exit 127). |
| 9895b1b | 47221499006 | FAIL: та же cardinality цель; reference diagnostics PASS. |
| d07d07e | 47221576095 | FAIL regressions; reference verifier с Node: PASS, finite PASS. |
| f8bf912 | 47222139219 | FAIL regressions (lia на cardinality); reference diagnostics и reference verification PASS. |
| c7363a0 | 47222223690 | Regression FAIL: cardinality и пропущенный discharged k у LAoffset; reference diagnostics PASS. |
| 5155b6e | 47222787581 | Counterexamples.v COMPILED; FiniteCarrier ещё FAIL. Это не полный kernel PASS. |

Это записи о техническом исполнении новых regression candidates, не о новых
математических дефектах. Классификацию KERNEL VERIFIED разрешено присвоить
отдельному явно перечисленному успешно проверенному модулю при замкнутом
assumptions audit и завершённом rocq check. При ошибке любого кандидата
общий regressions остаётся FAIL; частичный успех не маскирует отказ. Итоговые результаты следующего
точного SHA добавляются ниже; при отсутствии такой записи статус OPEN.

## Воспроизведение полных исходных проверок

Снимок 55f35ea распаковать отдельно; не переносить его `.v` в текущую ветку.
Использовать Rocq Docker image `rocq/rocq-prover:9.3.0-ocaml-5.4.1-flambda`
с Node 22 для reference verifier. В workflow зафиксированы команды, mount
read-only исходников, версии Stdlib/OCaml, каталоги артефактов и SHA.

Артефакты GitHub доступны пользователю через страницы запусков. Прямое
скачивание логов в sandbox получило redirect на недоступный blob-host;
не изображать их полную локальную загрузку. Результаты job/ошибки/сводки
читаются через GitHub API check-run annotations. Подлинность скачанного ZIP
по digest здесь не заявляется. Архивный replay использует blobs из Git,
а не недоступные ZIP.

## Незавершённые проверки

- Повтор CI на точном итоговом (после отчётных правок) SHA; успешные
  assumptions/kernel regressions исходников уже получены на 048158c.
- Полный исходный C28↔LA run adapter (не definition-slice), все costs/ranks.
- Новая cross-environment universe-сверка при будущих изменениях drafts.
- Полный line/dependency/RCC audit и интеграция в R3-ветку.

См. [OBLIGATIONS](OBLIGATIONS.md). Нельзя закрыть R4 одним зелёным CI.

## Проверенное подмножество на c3bd689

[Run 47223494748](https://github.com/sidrlab/lsm-research/actions/runs/47223494748),
SHA `c3bd68903f2c2fca34adc3dca40f60540a71a92d`:

- **KERNEL VERIFIED:** Extracted + FiniteCarrier + Counterexamples;
  42 claims (23 FiniteCarrier, 19 Counterexamples), 42 сообщений
  Closed under the global context, rocq check завершён.
- AdapterCore пока не скомпилирован; общий regressions **FAIL**.
- reference-diagnostics **PASS**; reference-verification **PASS**, отдельная
  assertion по results.json: **801 verified proofs / 81 modules / 8 libraries; finite PASS**.
- Это не полный R4 PASS и не интеграция C28 adapter в исходную ветку.

## Успешная проверка всех регрессий на 048158c

SHA **`048158c41bd948f15cbe6cafe511d1deae9d4120`**:

| Проверка | Результат |
|---|---|
| [R4 run 47224197176](https://github.com/sidrlab/lsm-research/actions/runs/47224197176) | **SUCCESS**, все три jobs |
| regressions | **KERNEL VERIFIED: 47 claims**, 47/47 Closed under the global context; rocq check PASS |
| состав claims | FiniteCarrier 23, Counterexamples 19, AdapterCore 5 |
| reference-diagnostics | **33/33 ELABORATED_WITH_HOLES**, 2096 constants, 942 closed-reported / 1154 open-other |
| reference-verification | **801 verified proofs / 81 modules / 8 libraries**, finite PASS; отдельные assertions по свежему results.json |
| [Research verification 47224196987](https://github.com/sidrlab/lsm-research/actions/runs/47224196987) | **SUCCESS** для исходного меньшего корпуса текущей ветки |

[Сохранённые ответы API и annotations](evidence/pd-final-r4/ci-048158c.json).
Версии проверяются самим runner: Rocq 9.3.0, OCaml 5.4.1, Stdlib 9.2.0.
Первоначальный AdapterCore FAIL (лишний bullet после repeat split) исправлен
явным разбором конъюнкции. Никакие исходные математические предпосылки при этом
не менялись. Все regression candidates на этом SHA скомпилированы.

**Семантический вердикт остаётся REVISION REQUIRED.** Пять доказательств
AdapterCore не являются полной инстанциацией C28/LinearAccess и не закрывают
общие CompleteLinear/span, run/cost/rank и graph obligations. Типизированные
805 Admitted R3 не превращаются в доказательства от успеха изолированных тестов.

Отчётный финальный коммит содержит только обновления документации/свидетельств
поверх этих проверенных исходников. Обе проверки автоматически повторяются
при его push; точный SHA/run указываются в финальном сообщении передачи.
