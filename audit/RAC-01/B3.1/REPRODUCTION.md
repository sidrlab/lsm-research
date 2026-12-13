# Проверка границ корпуса и воспроизводимые опыты

[Паспорт снимков](README.md) · [Значение результатов](CORE.md) · [Формулы П2–П3](EXTENSIONS.md)

## Сохранность и стандартный прогон

Входная ветка `audit/rac-01` чистая, локальный и удалённый SHA `76fa73e00cea97a92ce342d77a21a898c886aca0`. Для чтения выделен отдельный архив заморозки. У 11 путей заморозки нет различий ни с математическим коммитом, ни с входом. Появившиеся позднее документы, шаблоны и диагностика не использовались для исправления смысла 0.5. У 91 позиции контрольной таблицы совпали SHA-256 рабочего дерева, включая лицензию. Между принятой базой и входом наборы и байты `.v`, проектов и манифеста не различаются.

В отдельной распаковке входного SHA выполнены штатный прогон с обновлением отчётов, сравнение обоих документов и независимая печать типов по [сценарию RAC-01A](../inspect-rocq.py). Взята среда [B3](../B3/MACHINE.md) из локального корня образа B2 с bubblewrap и отдельным Node. Rocq 9.3.0, rocq-stdlib 9.2.0, OCaml 5.4.1 flambda, Node v22.23.5. Версии хостовых программ по умолчанию не использовались для сборки. Печать типов идёт на одноразовой копии. Предупреждения об устаревших именах и выходном каталоге не изменили результат.

| Проверка входного SHA | Результат |
|---|---|
| Штатный корпус | 8 библиотек, 81 модуль, 801 доказательство и 466 определений. Все 1 267 ответов `Closed under the global context`, независимая проверка ядра и 8 конечных сценариев прошли. |
| `--update-reports` | Обе копии корневых документов совпали с исходными. Переносить изменения машинных разделов не потребовалось. |
| Таблица полных имён и хешей печатных типов | Побайтное совпадение с [эталоном](../PROTECTED_TYPES.tsv). SHA-256 `dc4ed4f91754bf42bf3a4dfedf758187a7c763e208cda012ff46976eadabc661`. |
| `results.json` | SHA-256 `66192d4c3f678b937673fd61c529404a709112c18c18c2cc294abfe6e90332d5`. Побайтное совпадение с `corpus/results.json` из [CI 49138298613](https://github.com/sidrlab/lsm-research/actions/runs/49138298613), успешный push того же SHA. |
| Свидетельство CI | Проверено поле `workflow_run.head_sha` артефакта 16686860268. Для сравнения взята локальная копия ZIP из B3, её SHA-256 совпал с GitHub `e93175e4ef8ccd6791c5c9b896f2aec3105917e17462c810baabc78046fcc1b0`. |

Рабочий временный каталог прогона `/tmp/surk-review.p6q4jVaR`, журнал `base.log`, отчёт `base-report/`, таблица `base-types.tsv`. Они не используются как постоянные ссылки. Ниже эквивалентные команды для уже настроенной среды из корня репозитория. Для публикации заменить h полным SHA передачи и использовать свежий каталог. В итоговом сообщении SHA и CI публикации передаются отдельно, чтобы избежать ссылки коммита на самого себя.

~~~bash
set -euo pipefail
h=76fa73e00cea97a92ce342d77a21a898c886aca0
a=590bb0a94ff5c229951c226dfa107bc867215564
d=SURK-VIII-v1.0
W=$(mktemp -d)
mkdir "$W/frozen" "$W/base"
git archive "$a" "$d" | tar -xf - -C "$W/frozen"
git archive "$h" | tar -xf - -C "$W/base"
git diff --exit-code d4ea1bf917225231d38071fbf8bef6ebacad0b8e "$a" -- "$d"
git ls-tree -r --name-only "$a" "$d" | while read -r p; do
  cmp "$W/frozen/$p" "$W/base/$p"
done
git diff --exit-code e50316ac87f0ae76c7fa4695bbc3b7faacf8e879 "$h" -- '*.v' '*_CoqProject' verification/corpus.json
node "$W/frozen/$d/diagnostics/r1-hypergraph.mjs"
node "$W/frozen/$d/diagnostics/r2-reflexive.mjs"
cd "$W/base"
awk -F '\t' 'NR>1{print $4 "  " $1}' audit/RAC-01/PROTECTED_SOURCES.tsv | sha256sum --check -
export GITHUB_SHA="$h"
bash verification/check-rocq.sh --update-reports --output="$W/base-report"
python3 audit/RAC-01/inspect-rocq.py "$PWD" "$W/base-report" > "$W/base-types.tsv"
cmp audit/RAC-01/PROTECTED_TYPES.tsv "$W/base-types.tsv"
sha256sum "$W/base-report/results.json" "$W/base-types.tsv"
~~~

Для сравнения документов достаточно получить их через `git show "$h:THEOREM_REGISTRY.md"` и `git show "$h:VERIFICATION_REPORT.md"` в исходном Git-репозитории и сравнить с файлами распаковки после прогона. CI запускает дополнительные регрессионные фикстуры. Проверяющая инфраструктура не менялась. Элаборация шаблонов VIII и регрессии экспериментальных адаптеров в этот этап не входят.

## Конечные проверки рукописи

У R1 повторены 343 матрицы и 87 808 подмножеств тестов. У R2 повторены 288 моделей, 2 016 проверок ячеек, 1 600 сравнений, профили 1,2,4,8,16 и 8 комбинаций независимости. Все счётчики расхождений нулевые. Скрипты не проверяют перестановку кванторов И1 и перенос из приближения И2.

Ниже самодостаточный дополнительный расчёт рецензента. Он запускался отдельно на Python 3.14.10. Блок не подключён к сборке. Для повторения из корня можно использовать

~~~bash
sed -n '/^~~~python$/,/^~~~$/p' audit/RAC-01/B3.1/REPRODUCTION.md | sed '1d;$d' | python3
~~~

* T31 проверяет специальный короткий лист для каждого из 11 t и инъективность полного опроса. В первом варианте диагностического расчёта была лишняя проверка реализации всех восьми ответных слов на усечённом M. Она дала отказ на t=3, поскольку при исключении 0 и единичных векторов некоторые смежные классы пропадают. Вместо сюръективности на M проверены независимость трёх разных ненулевых строк и именно требуемая уникальность короткого листа. Это исправление расчёта рецензента.
* C28 перечисляет все разводки глубин 1–4, считает разные слова и минимальную кратность. Для k=4 это 32 768 разводок, 16 слов, по 2 048 реализаций. Для проверки абляции и роста различимости см. прямые доказательства в [разборе C28](CORE.md).
* T37 сравнивает П2–П3 с независимой оптимизацией по точным подмножествам восьми миров. Все A,B размерности не выше двух, W≤A, W≤T≤A+B. Перебираются все бинарные разрезы по доступному блоку с точностью до инверсии, включая нелинейные. Разрешены продолжение опроса и переключение после определения W. Тарифы (1,1), (2,1), (1,2). Из 11 553 сочетаний 1 890 с δ>0. Расхождений нет. Это фиксированные пространства без зависимости от y₁.
* T38 использует все тройки ориентированных рёбер на трёх вершинах с петлями и все согласованные разбиения вершин и рёбер. Ядро и образ на циклах вычисляются независимо от формулы дефектов над F₂. Из 9 081 случаев точны 3 201, только рождение в 3 300, только потеря в 1 344, оба дефекта в 1 236. Проверяется графовая часть, не помеченная игра.
* T39 сравнивает перебор всех восьми двухшаговых политик с рекурсией по ℓ. Два мира, две разные детерминированные команды, по одному биту на наблюдение, новый мир и скрытый расход. Начальные расходы в {0,1,2}, терминал ровно после двух действий, резерв нулевой. 18 144 случая без расхождений.

Конечные тесты не расширяют область доказательств и не создают статуса VERIFIED для VIII.

~~~python
from itertools import product, combinations
from functools import cache, reduce
from operator import xor
from collections import Counter
from math import inf

def bit(a,x):
    return (a & x).bit_count() % 2

targets = set(range(16)) - {0,1,2,4,8}
for t in targets:
    rows = [a for a in range(1,16) if not bit(a,t)]
    for base in combinations(rows,3):
        paths = {v:tuple(bit(a,v) for a in base) for v in targets}
        if base[0]^base[1] != base[2]:
            assert [v for v in targets if not any(paths[v])] == [t]
            assert len(set(paths[x]+(bit(t & -t,x),) for x in targets)) == len(targets)
            break
    else:
        raise AssertionError(t)
print("T31", len(targets))

for k in (1,2,3,4):
    N = (1 << k)-1
    words = Counter()
    for theta in range(1 << N):
        v = 0
        for j in range(k):
            v = 2*v+1+((theta >> v)&1)
        words[v] += 1
    assert len(words) == 2**k and set(words.values()) == {2**(N-k)}
    print("C28", k, len(words), min(words.values()))

def add(A,B):
    return frozenset(x^y for x in A for y in B)

def dim(A):
    assert len(A) and len(A) & (len(A)-1) == 0
    return len(A).bit_length()-1

D = frozenset(range(8))
spaces = [frozenset(x for x in D if m>>x & 1) for m in range(1,256,2)]
spaces = [A for A in spaces if add(A,A)==A]

@cache
def tests(A):
    cells = {tuple(bit(a,x) for a in sorted(A)) for x in D}
    parts = [frozenset(x for x in D if tuple(bit(a,x) for a in sorted(A))==c)
             for c in cells]
    return [frozenset().union(*U) for i in range(1,len(parts))
            for U in combinations(parts[1:],i)]

@cache
def determined(F,X):
    return all(not bit(a,x^min(X)) for a in F for x in X)

def optimum(A,B,W,T,p,q):
    @cache
    def cost(X,late):
        if late and determined(T,X):
            return 0
        best = cost(X,True) if not late and determined(W,X) else inf
        for U in tests(B if late else A):
            if X&U and X-U:
                best = min(best,(q if late else p)+max(cost(X&U,late),cost(X-U,late)))
        return best
    return cost(D,False)

num = extra = 0
for A,B in product(spaces, repeat=2):
    if max(dim(A),dim(B))>2:
        continue
    for W,T in product(spaces, repeat=2):
        if not W<=A or not W<=T or not T<=add(A,B):
            continue
        delta = dim(T)-dim(add(T&A,T&B))
        total = dim(T)+delta
        early = dim(T)-dim(T&B)+dim(W&B)
        late = dim(T)-dim(T&A)
        for p,q in [(1,1),(2,1),(1,2)]:
            expected = min(p*j+q*(total-j) for j in range(early,total-late+1))
            assert optimum(A,B,W,T,p,q)==expected
            num += 1
            extra += delta>0
print("T37", num, extra)

# Матрицы над F2 задаются списком двоичных столбцов.
def mul(cols,x):
    return reduce(xor,(c for i,c in enumerate(cols) if x>>i & 1),0)

def image(cols,X):
    return {mul(cols,x) for x in X}

def kernel(cols):
    return {x for x in range(1<<len(cols)) if mul(cols,x)==0}

parts = [(0,0,0),(0,0,1),(0,1,0),(0,1,1),(0,1,2)]
pairs = list(product(range(3), repeat=2))
counts = Counter()
for edges in product(pairs,repeat=3):
    d = [(1<<a)^(1<<b) for a,b in edges]
    Z = kernel(d)
    for f,g in product(parts,repeat=2):
        ends = [(f[a],f[b]) for a,b in edges]
        if any(g[i]==g[j] and ends[i]!=ends[j] for i,j in combinations(range(3),2)):
            continue
        V,E = [1<<i for i in f],[1<<i for i in g]
        new = [ends[g.index(i)] for i in range(max(g)+1)]
        Z1 = kernel([(1<<a)^(1<<b) for a,b in new])
        A,B = kernel(E),image(d,D)&kernel(V)
        C = image(d,A)
        assert C<=B and image(E,Z)<=Z1
        loss,gain = dim(A)-dim(C),dim(B)-dim(C)
        assert (loss,gain)==(dim(Z&A),dim(Z1)-dim(image(E,Z)))
        counts[bool(loss),bool(gain)] += 1
print("T38", sorted(counts.items()))

# Наблюдаем z. В каждой из двух команд для каждого мира ровно один исход.
bits = (0,1)
ops = list(product(list(product(bits,repeat=3)),repeat=2))
num = 0
for actions in combinations(ops,2):
    @cache
    def value(L,n):
        if n==0:
            return max(d for w,d in L)
        def branch(a,z):
            M = {}
            for w,d in L:
                obs,v,c = actions[a][w]
                if obs==z:
                    M[v] = max(M.get(v,-1),d+c)
            return value(tuple(sorted(M.items())),n-1) if M else -1
        return min(max(branch(a,z) for z in bits) for a in bits)
    for old in product(range(3),repeat=2):
        def bill(w,a,b):
            z,v,c = actions[a][w]
            return old[w]+c+actions[b[z]][v][2]
        exact = min(max(bill(w,a,(b0,b1)) for w in bits)
                    for a,b0,b1 in product(bits,repeat=3))
        assert value(tuple(enumerate(old)),2)==exact
        num += 1
print("T39", num)
~~~
