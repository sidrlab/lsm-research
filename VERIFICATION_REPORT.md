# Машинная верификация

Объём машинного покрытия отдельных результатов указан вместе с ручными доказательствами и конечными тестами в [реестре новизны](NOVELTY_REGISTRY.md#как-читать-и-пополнять-реестр). Там же приведена отдельная научная оценка по литературе.

## SURK-V и повторная проверка базового корпуса · 27.11.2026

Чистая распаковка `2395918981d1c58c9d60bd6af363e8dff26ca73c`. Локальная среда — Rocq 9.3.0, OCaml 5.4.1, rocq-stdlib 9.2.0, Node v22.22.2. Проверены 36 модулей шести библиотек. Из 199 именованных доказательств 70 относятся к SURK-V. Для каждой библиотеки `rocq check -silent -o` завершился с кодом 0. Все 199 ответов Print Assumptions замкнуты. Во всех шести сводках отсутствуют глобальные аксиомы, type-in-type, небезопасные рекурсивные определения и допущенная позитивность. [Журнал Rocq](verification/surk-v/rocq.txt)

**Диагностика исходного снимка.** Сборка `0c2bd09` остановилась в Epistemic.v:25, update_truth. Rocq сообщил «Cannot infer the implicit parameter W of upd». В семи объявлениях тип базы зафиксирован как `B : W -> Prop`. Доказательства исходных 28 результатов сохранены. Проверка Git подтвердила сохранность прежних пяти библиотек, математической главы, эталонных конечных проверок и лицензии.

**Диагностика расширений.** В Knowledge.v при доказательстве sufficient_evidence потребовалось явно построить оба условия принадлежности обновлению и импортировать леммы Nat для finite_gain_count. В Countermodels.v команда повторного разбиения цели раскрывала принадлежность пересмотренной базе слишком глубоко. В c02_false_consistent_retractable использованы именованные факты восстановления и исключения. В C04 и C05 исправлены лишняя тактика после закрытия цели и подстановка равенства. Все исправленные доказательства прошли проверку.

**Конечные модели.** Шесть сценариев завершились успешно. Для SURK-IV и SURK-V сохранено побайтное совпадение вывода с эталонами. В SURK-V перебраны 4 096 пар баз для сравнения теорий, 1 296 обновлений и 65 536 случаев будущих наблюдений. В 412 случаях строгое уточнение миров сохранило целевой образ. В 524 288 проверках сертификатов найдено 75 172 минимальных покрытия. Расхождений 0. Категории счётчиков пересекаются. [Эталонный результат](SURK-V-v1.0/checks/results.json)

### Воспроизведение на проверенном SHA

```bash
set -euo pipefail
work=$(mktemp -d)
git archive 2395918981d1c58c9d60bd6af363e8dff26ca73c | tar -x -C "$work"
cd "$work"
bash verification/check-rocq.sh
for suite in finite surk-i surk-ii surk-iii; do
  node "SURK-III-v1.0/checks/$suite.mjs"
done
for chapter in SURK-IV-v1.0 SURK-V-v1.0; do
  node "$chapter/checks/finite.mjs" > "$chapter.json"
  diff -u "$chapter/checks/results.json" "$chapter.json"
done
```

Обе задачи CI на проверенном SHA завершились успешно. [GitHub Actions](https://github.com/sidrlab/lsm-research/actions/runs/46056603137)

## SURK-IV и повторная проверка базового корпуса · 27.11.2026

Проверена чистая распаковка `c6e8cbab836edebe033d334d476160a26c9b73db`. Среда — Rocq 9.3.0, OCaml 5.4.1, rocq-stdlib 9.2.0, Node v22.22.2.

| Библиотека | Все модули .vo | Print Assumptions, замкнуто | rocq check |
|---|---:|---:|---|
| GSF | 8 | 20/20 | 0 |
| SURK-I | 4 | 20/20 | 0 |
| SURK-II | 5 | 16/16 | 0 |
| SURK-III | 5 | 17/17 | 0 |
| SURK-IV | 6 | 56/56 | 0 |

Сценарий собрал исходники во временных каталогах, сверил реестр целей с именованными утверждениями и передал все модули в `rocq check -silent -o`. Во всех пяти сводках список глобальных аксиом пуст. Предупреждения об устаревшем импорте From Coq относятся к базовому корпусу. [Журнал компиляции и ядра](verification/surk-iv/rocq.txt)

**Диагностика.** На входном снимке `4b72fa6` Invariant.v и Audit.v собрали все 12 целей с первой попытки. При разработке Factor.v в setoid_factor потребовалось явно выбрать прямую импликацию invariant_function и раскрыть kernel перед переписыванием равенств. В binary_factor_unique тактика rewrite не сопоставила гипотезу о точном отношении с целью. Обе эквивалентности были применены к выбранным представителям. В Limits.v исправлен порядок аргументов in_prod в finite_limit_equal. Все эти доказательства приняты. Авторские исходные формулировки и предыдущие доказательства сохранены.

**Конечные модели.** Все пять сценариев завершились успешно. Вывод SURK-IV побайтно совпал с переданным JSON. Для носителей размера 1–3 проверены 2 594 сочетания отношения с разбиением и 12 866 сочетаний отношения с парой разбиений. В 84 случаях включение ремонтов строгое. Расхождений 0. Бесконечный пример C02 отдельно проверен ядром. [Эталонные счётчики](SURK-IV-v1.0/checks/results.json)

### Воспроизведение на проверенном SHA

```bash
set -euo pipefail
work=$(mktemp -d)
git archive c6e8cbab836edebe033d334d476160a26c9b73db | tar -x -C "$work"
cd "$work"
bash verification/check-rocq.sh
for suite in finite surk-i surk-ii surk-iii; do
  node "SURK-III-v1.0/checks/$suite.mjs"
done
node SURK-IV-v1.0/checks/finite.mjs > surk-iv.json
diff -u SURK-IV-v1.0/checks/results.json surk-iv.json
```

На проверенном SHA обе задачи GitHub Actions, `rocq` и `finite`, завершились успешно. [GitHub Actions для проверенных исходников](https://github.com/sidrlab/lsm-research/actions/runs/45925125991)

## Полная проверка формальных библиотек · 27.11.2026

Проверена чистая распаковка коммита `d4f9c880e0467cda7134cf7df1055e49b5dad942`. Версии локальной среды — rocq-core и rocq-runtime 9.3.0, rocq-stdlib 9.2.0, OCaml 5.4.1, Node 22.22.2.

| Библиотека | Модули .v, включая Audit | Замкнутые доказательства | Код rocq check | Глобальные аксиомы |
|---|---:|---:|---:|---|
| GSF | 8 | 20 | 0 | нет |
| SURK-I | 4 | 20 | 0 | нет |
| SURK-II | 5 | 16 | 0 | нет |
| SURK-III | 5 | 17 | 0 | нет |

Для каждой библиотеки сценарий сверил имена утверждений с Audit.v, собрал исходники без готовых .vo, сопоставил число ответов Print Assumptions с числом утверждений и передал каждый модуль в `rocq check -silent -o -Q . <пространство> <модули>`. Проверялись и зависимости. Сохранились предупреждения об устаревшем имени импорта `From Coq`. [Полный вывод компилятора и ядра](verification/rocq-9.3.0/rocq.txt)

GitHub Actions успешно выполнил обе задачи, `rocq` и `finite`, на проверенном коммите. [Запуск 45923797650](https://github.com/sidrlab/lsm-research/actions/runs/45923797650)

### Исправления относительно архива

| Место | Ошибка и исправление |
|---|---|
| GSF, Abstraction.v и Reach.v | Мономорфная инстанциация TS препятствовала применению общих определений к конечным контрмоделям. Для двух секций включён полиморфизм универсумов. |
| SURK-I, witnessed_reconstruction | После применения инъективности явно указан тип равенства наблюдений. Доказательство составлено из двух равенств через общее наблюдение. |
| SURK-I, inverse_preserves_relation | После устранения первой ошибки обнаружено, что тактика symmetry не находит симметричность iff. Оба направления получены проекциями уже доказанной эквивалентности. |
| SURK-II, stable_common | В рефлексивном случае индукции оба направления эквивалентности доказаны непосредственно. |
| GSF, Audit.v | В исходном списке отсутствовали шесть доказательств. Добавлены C01_equal_observation, C01_not_stable, factor_necessary, assoc_inverse, sum_inverse и reachable_sim. |

Текст объявлений всех 73 теорем, лемм и примеров до команды `Proof.` совпадает с архивом `bd8ba6a`. Тела математических определений, авторские документы и LICENSE сохранены. Параметризация уровней универсумов GSF указана выше.

### Воспроизведение

```bash
set -e
work=$(mktemp -d)
git archive d4f9c880e0467cda7134cf7df1055e49b5dad942 | tar -x -C "$work"
cd "$work"
bash verification/check-rocq.sh
for suite in finite surk-i surk-ii surk-iii; do
  node "SURK-III-v1.0/checks/$suite.mjs"
done
```

Четыре сценария конечных моделей завершились с кодом 0. Все численные и содержательные поля JSON совпали с архивными результатами при исключении полей версии Node (`runtime`, `node`).

## Первичная проверка, 27.11.2026

Чистая распаковка Git-снимка `bd8ba6ad47e8664095f07c1212804098d4d1af9a`. Rocq 9.3.0, OCaml 5.4.1. Проверка библиотек запускалась для завершённой сборки. Полный вывод make сохранён в [журналах](verification/baseline/).

| Библиотека | Первичная сборка | Диагностика |
|---|---|---|
| GSF | make 2 | Countermodels.v:9 — несовместимые универсумы Set и ExactAbstraction.u0 |
| SURK-I | make 2 | Reconstruction.v:29 — тактика congruence не завершает witnessed_reconstruction |
| SURK-II | make 2 | Common.v:28 — reflexivity не находит рефлексивность iff |
| SURK-III | make 0, rocq check 0 | 17 ответов Closed under the global context |

```bash
rocq --version
cd SURK-III-v1.0
for dir in rocq surk surk2 surk3; do
  make -C "formal/$dir" all || echo "Ошибка сборки $dir"
done
(cd formal/surk3 && rocq check -silent -Q . SURKIII SURKIII.Audit)
for suite in finite surk-i surk-ii surk-iii; do
  node "checks/$suite.mjs" || exit 1
done
```

Node v22.22.2. Во всех четырёх сценариях ноль расхождений. GSF проверил 5120 индуктивных случаев T01 и 2560 случаев T04, SURK-I — 5898 машин Мура, SURK-II — 2960 пар разбиений, SURK-III — 6706 случаев факторизации. Сценарии запускались во временной копии, поскольку часть из них перезаписывает архивные JSON.


## SURK-VI · предварительные конечные тесты

До интеграции автоматизации выполнен конечный эксперимент. {"verticesPerPart":3,"weightedSupports":19683,"nonadditive":11040,"nonadditiveWithoutRectangleWitness":264,"restrictionPairs":19683,"edgeAdditions":2304,"maxBeta":4,"discrepancies":0}. [Методика](SURK-VI-v1.0/VALIDATION.md)

## SURK-VI · интеграция и контроль полноты

На исходниках `b5fbb91fe539d8b2489610a319519a12bfadab14` проверены все 16 целей из `SURKVI.Audit`. Вывод конечного сценария SURK-VI побайтно совпал с эталоном.

Регрессионная диагностика выявила пропуск `Loose.v` в корне тестового дерева. После исправления проверка обнаруживает этот файл и незарегистрированные `.v` в каталогах. Удаление обязательного `_CoqProject`, каталога библиотеки и файла `Required/Extra.v` вместе с его записью в проекте останавливает проверку до сборки. Удаление всего каталога SURK-VI из копии рабочего дерева также остановило проверку с указанием отсутствующего проекта. Диагностика находится в `rocq.inventory` в `results.json`.

## SURK-VI · проверка полного корпуса · 28.11.2026

На снимке 55526fb87275febae51d373d8cc009bf2329b877 прошли автоматическая сборка, Print Assumptions и независимый rocq check. Сверка двух results.json по полным именам подтвердила сохранность 217 прежних доказательств. Совпали все 39 прежних SHA-256 модулей. Добавлены 152 именованных доказательства в 12 модулях. Итого 369 доказательств, из них 168 в SURK-VI. [Карта авторских утверждений](SURK-VI-v1.0/VALIDATION.md)

При первом полном прогоне Dimension.v остановился в quotient_basis с сообщением «Cannot infer the implicit parameter V of chords». Указание типа состояния леса разрешило неоднозначность. В доказательстве interaction_class_equivalence явно указаны сравниваемые функции и индекс. Оба исправления прошли итоговый аудит. Все семь конечных сценариев совпали с эталонами. Для SURK-VI перебраны 19 683 взвешенных носителя, расхождений 0. Регрессионные сценарии инфраструктуры прошли. [GitHub Actions, проверка исходников](https://github.com/sidrlab/lsm-research/actions/runs/46116296644)

<!-- BEGIN GENERATED VERIFICATION -->

## Автоматический отчёт

Rocq 9.3.0. Итог запуска — успех.

Полнота корпуса подтверждена. Обязательных библиотек — 7, обнаруженных — 7, зарегистрированных исходников — 51.

Проверка ядра подтвердила отсутствие аксиом, type-in-type, небезопасной рекурсии и допущенной позитивности.

| Библиотека | Модули | Доказательства | Статус |
|---|---:|---:|---|
| SURK-III-v1.0/formal/rocq/_CoqProject | 8 | 20 | проверено |
| SURK-III-v1.0/formal/surk/_CoqProject | 4 | 20 | проверено |
| SURK-III-v1.0/formal/surk2/_CoqProject | 5 | 16 | проверено |
| SURK-III-v1.0/formal/surk3/_CoqProject | 5 | 17 | проверено |
| SURK-IV-v1.0/formal/_CoqProject | 6 | 58 | проверено |
| SURK-V-v1.0/formal/_CoqProject | 8 | 70 | проверено |
| SURK-VI-v1.0/formal/_CoqProject | 15 | 168 | проверено |

| Конечная проверка | Эталон | Статус |
|---|---|---|
| SURK-III-v1.0/checks/finite.mjs | SURK-III-v1.0/checks/results.json | совпадает |
| SURK-III-v1.0/checks/surk-i.mjs | SURK-III-v1.0/checks/surk-i-results.json | совпадает |
| SURK-III-v1.0/checks/surk-ii.mjs | SURK-III-v1.0/checks/surk-ii-results.json | совпадает |
| SURK-III-v1.0/checks/surk-iii.mjs | SURK-III-v1.0/checks/surk-iii-results.json | совпадает |
| SURK-IV-v1.0/checks/finite.mjs | SURK-IV-v1.0/checks/results.json | совпадает |
| SURK-V-v1.0/checks/finite.mjs | SURK-V-v1.0/checks/results.json | совпадает |
| SURK-VI-v1.0/checks/finite.mjs | SURK-VI-v1.0/checks/results.json | совпадает |

<!-- END GENERATED VERIFICATION -->
