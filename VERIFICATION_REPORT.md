# Машинная верификация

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


## SURK-V — предварительная проверка
{"worlds":4,"targetLabels":2,"futureLabels":2,"theoryPairs":4096,"updates":1296,"strictWorldNoTarget":412,"projectionCases":4096,"futurePairs":65536,"certCases":524288,"minimalCovers":75172,"discrepancies":0}. Выполнен конечный перебор JavaScript. Rocq ожидается. [Методика](SURK-V-v1.0/VALIDATION.md).
