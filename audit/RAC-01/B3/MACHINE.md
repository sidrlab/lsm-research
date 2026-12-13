# Протокол B3

Все SHA источников заданы в [паспорте](README.md). Внешний каталог W этого прогона — `/tmp/rac-b3.AhCn8L` на машине проверки. Это временные копии. В Git остаются типы, результаты сверки, команды и отпечатки. Кандидаты не зарегистрированы.

## Вход и профиль

Выполнены git status --short --branch, git rev-parse HEAD, git ls-remote origin refs/heads/audit/rac-01 и git log -1 --diff-filter=A --format=%H -- audit/RAC-01/NEXT_SESSION.md. Каждый объект проверен через git cat-file -t. Для каждого полного h из списка проверки использована своя распаковка. Метки каталогов сокращены только после проверки уникальности. Одноимённые документы S04/S05 взяты раздельно. Три исходных документа T37/C28 между A и P совпали. В P и диагностике совпали все 33 шаблона.

~~~bash
set -euo pipefail
W=$(mktemp -d)
grep -oE '[0-9a-f]{40}' audit/RAC-01/NEXT_SESSION.md > "$W/ids"
for h in $(cat "$W/ids") 4d929cec675c67f4519bc816a935f8c5ae9f329f; do
  test "$(git cat-file -t "$h")" = commit
  mkdir "$W/${h:0:7}"
  git archive "$h" | tar -xf - -C "$W/${h:0:7}"
done
git diff 7a9ad8d 55f35ea -- SURK-VIII-v1.0/drafts > "$W/p-r.diff"
git diff 55f35ea f2cba2c -- SURK-VIII-v1.0/drafts > "$W/r-s.diff"
~~~

Использовал локальный корень образа из [протокола B2](../B2/MACHINE_EVIDENCE.md) через bubblewrap, Linux amd64, манифест B2 `422fe43e02a45cd88d0830bc49d79e43fa83f862f7d376cb487727d8a457f69f`. Повторно проверены Rocq 9.3.0, rocq-stdlib 9.2.0, OCaml 5.4.1 flambda=true, Node.js v22.23.5, SHA-256 node `2f822d544601dfff107f57d945b649d15c5bf6302595735a6bd9cdc7ee9669bd`. Слои образа заново не скачивались. В W/env пути как в B2, /work соответствует W, /repo доступен только для чтения. В каждом запуске /src — отдельный неизменяемый снимок, /artifacts — новый каталог. LC_ALL=C.

## Диагностика шаблонов

Для каждой строки в образе выполнить `GITHUB_SHA="$h" bash /src/diagnostics/surk-viii-elaboration.sh`, где h — полный SHA распаковки /src. Для каждого снимка перед шаблонами скомпилирован 81 базовый модуль. Отдельные каталоги содержат scope.txt, baseline.tsv, drafts.tsv и modules/. При успешном выходе есть signatures/ с типами и предпосылками.

| /src | /artifacts и журнал в W | design_snapshot | Выход и результат |
|---|---|---|---|
| e9fff2d | pd, pd.log | P | 0, 33/33 с незавершёнными целями. 1818 запросов, 846 CLOSED_REPORTED и 972 OPEN_OR_OTHER_CONTEXT |
| R | reference, reference.log | R | 0, 33/33 с незавершёнными целями. 2096 запросов, 942 и 1154 соответственно |
| S | s04, s04.log | S | 1, 31/33 с незавершёнными целями, два отказа. Штатная печать типов не запускалась |

На S в C28Operational.v:404 (47–52) тактика right даёт `Not an inductive definition`. Цель In ε (words_le m ++ words_eq (S m)) при переменном m не раскрывается в дизъюнкцию. Требуется включение левого списка, где членство даёт IH. C28Semantic.v:5 (25–39) не находит C28Operational. Ошибка не устанавливает ложности words_le_root. Итог не подтверждает «KERNEL VERIFIED» из L, PD_FINAL_R4_AUDIT §4. У coordC_valid и coordC_enc_dot открытые цели. В L совпал drafts.tsv. С ZIP 15794195484 совпали scope.txt, baseline.tsv, drafts.tsv, modules/C28Operational.log и modules/C28Semantic.log. SHA-256 ZIP `8be5e20d4f66ee0c72689ba542857983aee323c1565388eb97810072fb20280d`, журналов соответственно `7c21396d5b4d3e5ed580ba7d5a0925f3c3a8025199a7220f6778a019126098db` и `af242e3724aba03c163b71155ba78bf9138f88b8ee60016353bcf33514b26322`.

**Отдельная печать S.** В W/selective для каждого успешного имени m в порядке s04/drafts.tsv копировал `/src/SURK-VIII-v1.0/drafts/$m.in` как `$m` и выполнял `rocq compile -q "${args[@]}" "$m"`. В args восемь -Q из проектов собранной копии pre с абсолютными путями и `-Q "$PWD" ""`. По git diff между S и pre исходные .v, проекты и corpus.json совпадают. Той же командой скомпилирован Query.v только с запросами ниже. Журнал select.log, код 0, на общий отказ S это не влияет.

~~~coq
Require AccessRegression GraphFactors FiniteSupport.
Set Printing Implicit.
Set Printing Universes.
Redirect "projection" Check @AccessRegression.VIII_PublicBridge.run_projection.
Redirect "transfer" Check @GraphFactors.VIII_GraphFactors.relative_contract_operational_transfer.
Redirect "pullback" Check @GraphFactors.VIII_GraphFactors.relative_contract_operational_pullback.
Redirect "certified" Check @GraphFactors.VIII_GraphFactors.relative_certified_transitive.
Redirect "window" Check @FiniteSupport.VIII_ReviewDWindow.w_commute.
~~~

[TYPES.txt](TYPES.txt) объединяет вывод R (AccessRegression 73, GraphFactors 223 и 222, FiniteSupport 91) и S с заголовками и без концевых пробелов. Дополнительно сверены R C28Operational 62–67 и P GraphFactors 193,197. Печать с допущенными целями показывает кванторы, доказательством не является.

## Регрессии S05

ZIP 15782448987 из кэша B2 имеет SHA-256 `b7ca2b1379875fedd58fbb279991cc66748ec140b7eb5bf415c981ae31914691`. В образе выполнено следующее.

~~~bash
set -euo pipefail
bash /work/ae0a6d2/SURK-VIII-v1.0/diagnostics/pd-final-r4/run.sh /work/55f35ea /work/s05
python3 /work/68f5b04/audit/RAC-01/B2/inspect-r4.py /work/ae0a6d2 /work/55f35ea /work/s05 /work/15782448987.zip >/work/types.txt
sed 's/[[:space:]]*$//' /work/types.txt | cmp - /work/68f5b04/audit/RAC-01/B2/R4_TYPES.txt
~~~

Выход 0. Журналы s05.log и s05/. Все 47 различных имён и ответов Closed under the global context, проверка rocq check и сверка шести файлов с архивом успешны. Получены 23 результата FiniteCarrier, 19 Counterexamples, 5 AdapterCore. SHA-256 extraction.json `4547c39e5c34c4f97b891a8139b2e9fc8d69c2d214334cdc29dac3f1661c2674`, assumptions.log `49b5ee6a77ca820a062ef2ea62068f7cae5717f3c77d8aa92bea49faa688e2d9`, нормализованной печати `a862807dc05a747fbac0fd8ebe6a5b302eb3e7abd1ce71a404423a23073df675`. Хеши четырёх входов и пяти временных .v совпали с таблицей B2. Извлечён 51 фрагмент F2, LinearAccess, C28Operational и AccessRegression из R. Переопределены решение равенства узлов и представление цены для CBpolicy, параметр n у authentic явный. FC и AC имеют собственные носители. Полные LA.step/run, GraphFactors и окно в проверку не входят.

## Ручная модель и конечная сверка

В W/check.py и finite.log сохранён повтор проверки V05 и перебор битов C28. Воспроизводимая часть для Python 3 приведена целиком. Строка False в выводе обозначает независимость, True — зависимость. Перебор вычисляет слова и число прямых чтений по правилу A.

~~~python
from itertools import product
def add(U,V): return frozenset(x^y for x in U for y in V)
def d(U): return len(U).bit_length()-1
spaces=[frozenset(x for x in range(8) if m>>x&1) for m in range(1,256,2)]
spaces=[x for x in spaces if add(x,x)==x]
n=bad=extra=early=0
for A,B,W,L in product(spaces,repeat=4):
    T=add(W,L)
    if not W<=A or not T<=add(A,B): continue
    n+=1
    result=min((d(add(S,T)),d(S)) for S in spaces if W<=S<=A and T<=add(S,B))
    guess=(d(T)+d(add(T,B))-d(add(T&A,B)),d(W)+d(add(T,B))-d(add(W,B)))
    bad+=result!=guess
    extra+=result[0]>d(T)
    early+=result[0]==d(T) and result[1]>d(W)
print(len(spaces),n,bad,extra,early)
for k in range(3):
    for dep in (False,True):
        stats=set()
        for t in product('01',repeat=2**k-1):
            if dep and k>=2 and t[0]!=t[1]: continue
            v=''; q=0
            for j in range(k):
                q+=not(dep and v=='0')
                v+=t[2**j-1+int('0'+v,2)]
            stats.add((v,q))
        print(k,dep,sorted(stats))
~~~

## Защищённая база и публикация

Вход и e50316ac совпали с SHA-256 91 пути из PROTECTED_SOURCES.tsv. Сопоставление с отдельными результатами CI выполнялось по полю commit и побайтно по corpus/results.json.

| SHA из паспорта | GitHub Actions | Локальный результат и SHA-256 совпавшего файла CI |
|---|---|---|
| 2b77884 | [49131337405, попытка 2](https://github.com/sidrlab/lsm-research/actions/runs/49131337405/attempts/2), ZIP 16683283517 | b2-report/results.json, `fdd4190358096de22a7ba44df712724dc734aa8591bda88afbe23bd2a3c00ecd` |
| 4d929ce | [49134495904](https://github.com/sidrlab/lsm-research/actions/runs/49134495904), ZIP 16684364346 | pre-report/results.json, `1b806800ead712dc35e269a17a49c16d8a8949a6f280898c50fc5f21116f0b93` |

На 2b77884 выполнена штатная проверка с внешним выходом. На отдельной копии 4d929ce прошли также --update-reports, fixtures, печать и cmp. Оба обновлённых документа совпали с исходными. 8 библиотек, 81 модуль, 801 доказательство и 466 определений, замкнутые контексты, проверка ядра, 8 конечных сценариев. SHA-256 pre-types.tsv `dc4ed4f91754bf42bf3a4dfedf758187a7c763e208cda012ff46976eadabc661`. Журналы b2.log, pre.log, соответствующие каталоги *-report/logs. Предупреждения об устаревших именах и выходном каталоге в pre.log не меняют кода завершения.

Для итогового коммита создать отдельные копии final-src и final через git archive, /src=final-src, h=полный SHA публикации. Внутри образа из корня final выполнить команды ниже. Журнал final.log. Сравнивать CI только для того же head_sha и commit. Итоговый SHA, ссылка на запуск и контрольная сумма передаются отдельно после отправки ветки, чтобы не менять объект проверки.

~~~bash
set -euo pipefail
export GITHUB_SHA="$h"
bash verification/check-rocq.sh --update-reports --output=/work/final-report
node verification/test-verification.mjs
cmp THEOREM_REGISTRY.md /src/THEOREM_REGISTRY.md
cmp VERIFICATION_REPORT.md /src/VERIFICATION_REPORT.md
python3 audit/RAC-01/inspect-rocq.py "$PWD" /work/final-report > /work/final-types.tsv
cmp audit/RAC-01/PROTECTED_TYPES.tsv /work/final-types.tsv
sha256sum /work/final-report/results.json /work/final-types.tsv
~~~
