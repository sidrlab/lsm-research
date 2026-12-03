# Машинная верификация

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

## PD-FINAL-R4 · отдельная диагностика

Объект аудита: 55f35ea08fb13a5366129b5e6b45458299ddfe8a. Новые regression templates
не входят в защищённый корпус; проверяются отдельным workflow. Точные SHA,
прогоны, assumptions/kernel границы и неуспешные попытки —
[SURK-VIII VALIDATION](SURK-VIII-v1.0/VALIDATION.md). Повторная элаборация 33
шаблонов R3 не подтверждает истинность их 805 Admitted. Старые отчёты ниже/выше
не являются машинной приёмкой VIII или проверкой итогового R4 SHA.

R4 исходники на 048158c: 47/47 isolated claims KERNEL VERIFIED, закрытые
assumptions, rocq check PASS; reference 33/33 и 801/81/8 PASS. Сохранённый
API-отчёт: SURK-VIII-v1.0/evidence/pd-final-r4/ci-048158c.json.
