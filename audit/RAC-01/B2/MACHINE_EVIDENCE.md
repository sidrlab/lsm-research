# Машинные свидетельства RAC-01B2

Внешний каталог этого прогона — `/home/ali/.local/share/lsm-research/staging/RAC-01B2.UD0Ng2` (далее W). В нём сохранены распаковки, env.log, reference/, ref.log, s04/, s04.log, s05/, s05.log и результаты защищённой сборки. Исторические ZIP взяты из соседнего RAC-01B1.0bdIxv/github. SHA-256 проверенного git/lsm.bundle равен `4306720d85c2d931a261c3be6acb5af42a9bfd446abc0fe74c2bf5e351bf2102`. Объекты доступны в рабочем Git. Начальные статус и удалённая ссылка совпали, дерево чисто, ветка audit/rac-01.

## Контрольные объекты

| Роль | Commit |
|---|---|
| Вход B2, локальный HEAD и ls-remote | 1ac086210e70f7198cc2c2af8437fcd1e4e85ae5 |
| Пакет B1 | 2f3352446391c7949169aa44c25187a7576b4c51 |
| RAC-01A | 293f03aed33bca9e61fe28381a874f3dc25147b8 |
| GSF–VII | e50316ac87f0ae76c7fa4695bbc3b7faacf8e879 |
| VIII 0.5 | 590bb0a94ff5c229951c226dfa107bc867215564 |
| Ручная экспертиза | 4e4b32169ae5b08819f2e63e9aa4fa860f9dbd9b |
| PD-47 | 7a9ad8d9d548ea5a5635cafb916f9a215bed1f36 |
| Диагностика PD-47 | e9fff2d96e3cdf09fdab227ace14ceb818cacceb |
| Reference R3 | 55f35ea08fb13a5366129b5e6b45458299ddfe8a |
| S04, журналы | 0ba7bc66ce1cfc2ed5ba16f777281ea72fd79538 |
| S04, исходники диагностики | f2cba2c3d33aa4d5d0ee24618b52136e29aff9fb |
| S05, реализация | 048158c41bd948f15cbe6cafe511d1deae9d4120 |
| S05, overlay | ae0a6d27df077f5bc303eb8324b6f6cc00321305 |

Общий предок S04/S05 — `9da5efb0bb619fb3c89973a6a1143ef61f69eb70`. Сценарии регрессий от 048158c до ae0a6d2 идентичны. В S04 между f2cba2c и 0ba7bc6 добавлены ровно два файла диагностики. Для первого разбора прочитана история C28Operational по коммитам `c654873b23dfd9d5b70c4bfecaa00ff60958ae98`, `1ac10ce6b2e435a9b696eb180c3e618c0a8481d6`, `fc278bb9553d7f686c004ae5790116d1cc9fc3de`, `c3905cb76882f65ae269245e523a14063ed774df`, f2cba2c.

| Документ SURK-VIII-v1.0 | Blob S04 | Blob S05 |
|---|---|---|
| PD_FINAL_R4_AUDIT.md | a8a366dc295de256626e5192414ec7e4eeb79388 | 4400694c9db52de5e5eadd039ac44507c9317b48 |
| PD_FINAL_R4_COUNTEREXAMPLES.md | 4468faa17792872b10b07a12a1a85994cd44ea3a | f0dc8c590f2672fce771031c8f72d86b39db0787 |
| PD_FINAL_R4_RESPONSE.md | fd4a159b4a083b773247bcb208ff5b2597bcfdd0 | 0125d292ff2329168f8b65f53a930b715c203e14 |
| OBLIGATIONS.md | 482a8e9b2beb5546f9658bc4432107b44b453bf7 | b3f37e23d1e48aec3151217121966efb47446022 |

## Профиль и команды

Проверены манифест Linux amd64 `rocq/rocq-prover@sha256:422fe43e02a45cd88d0830bc49d79e43fa83f862f7d376cb487727d8a457f69f` и SHA-256 семи слоёв. После обрыва загрузки последнего слоя проверен его полный digest `b1ba5efb3217097fbd053e493d3fe4abbc9aa2c82721d53d279d99acc757b44d`. В изолированном корне образа bubblewrap проверены rocq-core/runtime 9.3.0, rocq-stdlib 9.2.0, OCaml 5.4.1, flambda=true и Node.js v22.23.5 с SHA-256 `2f822d544601dfff107f57d945b649d15c5bf6302595735a6bd9cdc7ee9669bd`. Каталог /repo доступен для чтения, /work — внешний W. Для каждого исходного SHA выполнить git archive из рабочего Git, отдельно смонтировать его распаковку как /src, пустой каталог результатов как /artifacts. Ни один .v.in не зарегистрирован.

~~~bash
set -euo pipefail
for s in 55f35ea f2cba2c ae0a6d2 0ba7bc6; do
  mkdir "$W/$s"
  git archive "$s" | tar -x -C "$W/$s"
done
# В образе, с /src=55f35ea и /artifacts=/work/reference
GITHUB_SHA=55f35ea08fb13a5366129b5e6b45458299ddfe8a bash /src/diagnostics/surk-viii-elaboration.sh
# Отдельный запуск с /src=f2cba2c, /artifacts=/work/s04, ожидается exit 1
GITHUB_SHA=f2cba2c3d33aa4d5d0ee24618b52136e29aff9fb bash /src/diagnostics/surk-viii-elaboration.sh
~~~

~~~bash
set -euo pipefail
bash /work/ae0a6d2/SURK-VIII-v1.0/diagnostics/pd-final-r4/run.sh /work/55f35ea /work/s05
python3 /repo/audit/RAC-01/B2/inspect-r4.py /work/ae0a6d2 /work/55f35ea /work/s05 /work/15782448987.zip > /work/types.txt
sed 's/[[:space:]]*$//' /work/types.txt | cmp - /repo/audit/RAC-01/B2/R4_TYPES.txt
for f in scope.txt baseline.tsv drafts.tsv modules/C28Operational.log modules/C28Semantic.log; do
  unzip -p /work/15794195484.zip "$f" | cmp - "/work/s04/$f"
done
~~~

Сверку ZIP можно выполнять на хосте с W вместо /work. Драйвер [inspect-r4.py](inspect-r4.py) проверяет имена в исходном порядке, уникальность, разбиение, ответы, digest архива и совпадение шести файлов. Повторная компиляция во временном каталоге печатает типы командой Check @имя. В [текстовой копии](R4_TYPES.txt) удалены только пробелы на концах строк. Предупреждения masking-absolute-name для одноимённых модулей FC и AC сохранены в журналах компиляции.

## Фактические результаты

* **Reference.** Локально exit 0, 81 базовый модуль, 33/33 ELABORATED_WITH_HOLES, 2096 запросов, 942 CLOSED_REPORTED и 1154 OPEN_OR_OTHER_CONTEXT. Это диагностика шаблонов. В reference/signatures/ проверены, в частности, AccessRegression/type-73.out и GraphFactors/type-222.out, type-223.out. В них видны кванторы run_projection, relative_certified_transitive и relative_contract_operational_transfer.
* **S04.** Локально exit 1, 81 базовый модуль, 31/33 ELABORATED_WITH_HOLES. C28Operational.v:404 (47–52) — Not an inductive definition, C28Semantic.v:5 (25–39) — Unable to locate library C28Operational. Все пять перечисленных в команде файлов совпали с ZIP 15794195484, SHA-256 `8be5e20d4f66ee0c72689ba542857983aee323c1565388eb97810072fb20280d`. Таблица drafts.tsv совпала также с версией в 0ba7bc6. Для c654873, 1ac10ce, fc278bb и c3905cb использованы сохранённые run.log в evidence/diag-failures, локальный повтор выполнен для f2cba2c. [Диагностика 47244086717](https://github.com/sidrlab/lsm-research/actions/runs/47244086717) · [Штатная база 47244086726](https://github.com/sidrlab/lsm-research/actions/runs/47244086726)
* **S05.** Локально exit 0. Скомпилированы Extracted, FiniteCarrier, Counterexamples, AdapterCore. Все 47 различных имён совпали с [R4_CLAIMS.tsv](../B1/R4_CLAIMS.tsv), 47 ответов Closed under the global context. Успешен rocq check -silent для четырёх модулей и Audit. Пустой kernel-check.log учитывается вместе с кодом выхода штатного сценария с pipefail. Audit.v.txt, summary.txt, assumptions.log, kernel-check.log, source-sha256.txt и extraction.json побайтно совпали с ZIP 15782448987, SHA-256 `b7ca2b1379875fedd58fbb279991cc66748ec140b7eb5bf415c981ae31914691`. Группы включают 23 леммы конечного носителя, 19 контрпримеров и частных свойств, 5 лемм прямого ядра. Полный LA.run и GraphFactors не входят в извлечение. [Регрессии 47225039823](https://github.com/sidrlab/lsm-research/actions/runs/47225039823)

| Файл | SHA-256 |
|---|---|
| F2.v.in, reference | 8ee0afdab66bc232d143abf49f8e7d1fcbbd80e3aa9ed9239982a2a314e968be |
| LinearAccess.v.in | 9f13754fa46e3d1ab168577ae870fbd81c3e37f9cf28e45a1187431bbb8b34aa |
| C28Operational.v.in | 6bd37c544eee9ab08414d60ad12442aa31b8b714ba8d3b6e5f40fab8ceda22c9 |
| AccessRegression.v.in | d35abef05e3f3f38940254ddfc7e5ff0d9ec84af625ade2bf284a9bce05cccc2 |
| extraction.json, 51 фрагмент | 4547c39e5c34c4f97b891a8139b2e9fc8d69c2d214334cdc29dac3f1661c2674 |
| Extracted.v | 8ba7af5c253670026f88360fb6d8c3abffe3586b9c8962d7e7e5083c7acaabe6 |
| FiniteCarrier.v | 896e20431210e3ce3da8d94890a5862710a9f777f0cbac174ba5a90728ad6d84 |
| Counterexamples.v | ababf2587a9ca1f34102cd00a269de0af44d47e1b28a4bc3c66c10db08f9a9b9 |
| AdapterCore.v | 25720addfc9c1bea58df3dac885610f22fa4c84b2b8de300f16a7234168da56a |
| Audit.v | e72cc9e81404d55c9ef9605576a5b43f7536ad38c548ed2647ed2b7743fd5bc0 |
| assumptions.log | 49b5ee6a77ca820a062ef2ea62068f7cae5717f3c77d8aa92bea49faa688e2d9 |
| R4_TYPES.txt | a862807dc05a747fbac0fd8ebe6a5b302eb3e7abd1ce71a404423a23073df675 |
| S04 modules/C28Operational.log | 7c21396d5b4d3e5ed580ba7d5a0925f3c3a8025199a7220f6778a019126098db |
| S04 modules/C28Semantic.log | af242e3724aba03c163b71155ba78bf9138f88b8ee60016353bcf33514b26322 |

## Защищённый корпус

Отдельный прогон `bash verification/check-rocq.sh --update-reports --output=/work/b1-refresh` на чистой распаковке 1ac0862 при полном GITHUB_SHA успешен. SHA-256 results.json — `9826f7a1637e9c71df5b8458d478e79f21fe9c8191edf9542ca88ef8beb34ffb`. Оба документа с машинными разделами воспроизвелись побайтно. Канонический отпечаток таблицы 801 типа — `dc4ed4f91754bf42bf3a4dfedf758187a7c763e208cda012ff46976eadabc661`.

Для публикационного SHA B2 результаты помещаются во внешний каталог W/final. Проверка привязана к полному хешу в поле commit. На хосте из корня checkout с B2 подготовить копию, затем выполнить команды в указанном окружении. Файл с результатом финального прогона и его SHA-256 передаются вместе с контрольным SHA после коммита.

~~~bash
set -euo pipefail
sha=$(git rev-parse HEAD)
mkdir -p "$W/final/$sha"
git archive "$sha" | tar -x -C "$W/final/$sha"
# В образе с тем же sha, W смонтирован в /work
cd "/work/final/$sha"
export GITHUB_SHA="$sha"
bash verification/check-rocq.sh --output="/work/final/$sha-report"
node verification/test-verification.mjs
python3 audit/RAC-01/inspect-rocq.py "$PWD" "/work/final/$sha-report" > "/work/final/$sha-types.tsv"
cmp audit/RAC-01/PROTECTED_TYPES.tsv "/work/final/$sha-types.tsv"
sha256sum "/work/final/$sha-report/results.json" "/work/final/$sha-types.tsv"
~~~
