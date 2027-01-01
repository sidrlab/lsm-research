# 4.09 · Калибровка C28 и выбор пробы в IX

[Карта переходов](MAP.md#409-источник-нового-показания) · [Условия применения](ISSUES.md#а13-источник-кода-монтажа) · Исходники `42682b6845782474cbbcea8983fd4530a5421e22`.

Проверка сопоставляет доступные команды и показания. Скрытую разводку, закон и номер тела использует только проверяющий. Воспроизведение из корня на Python 3 и Node.js 22 включает прежние [игры C28](../../SURK-VIII-v1.0/diagnostics/c28-types.mjs) и все 26 блоков [валидации IX](../../SURK-IX-v1.0/VALIDATION.md) для 4.10.

~~~sh
set -eo pipefail
awk '/^~~~python$/ {show=1; n++; next} /^~~~$/ {show=0} show; END {if (n!=3) exit 1}' audit/GSF-IX/CONTACT.md | python3 -IB
node SURK-VIII-v1.0/diagnostics/c28-types.mjs
awk '/^~~~bash$/ {show=1; n++; next} /^~~~$/ {show=0} show; END {if (n!=26) exit 1}' SURK-IX-v1.0/VALIDATION.md | bash -eo pipefail
~~~

## Команды и отбор

При $n=2$ восемь разводок заданы в порядке $\varepsilon,0,1$. Корень кодируется пустой строкой, контакт головки $(v,p)$ — словом $vp$. Событие чтения записывает контакт и ответ. Монтаж отмечается парой из кода команды и постоянного подтверждения. Адрес восстанавливается по предыдущим монтажам. После второго монтажа новый контакт читается, но адрес уже за границей дерева.

Из каждого мира строим все разрешённые продолжения длины до четырёх команд включительно. Это объединение префиксов разных стратегий, в том числе с повторными чтениями. Сравниваем миры, дошедшие до каждой записи, с отбором по одним ответам. Для `checker` внутри дерева сравниваем разрешённые коды с общим значением бита во всех оставшихся мирах. Для `no_gate` намеренно сохраняем ошибочные монтажи.

~~~python
from collections import defaultdict
from itertools import product
from pathlib import Path
import re

worlds = list(product((0, 1), repeat=3))
root = ""
def bit(w, v):
    return w[(root, "0", "1").index(v)]

def signal(w, c, cut):
    if len(c) >= 2 or (cut and len(c) == 1):
        return 0
    if c and bit(w, c[:-1]) != int(c[-1]):
        return 0
    return bit(w, c)

def explore(cut, gated):
    reached = defaultdict(set)
    def visit(w, path, h):
        reached[h].add(w)
        if len(h) == 4:
            return
        for i in range(len(path)+1):
            c = path[:i]
            visit(w, path, h + (("read", c, signal(w, c, cut)),))
        if len(path) < 2:
            for p in (0, 1):
                if not gated or (not (cut and path) and ("read", path, p) in h):
                    visit(w, path+str(p), h + (("mount", p, "ok"),))
    for w in worlds:
        visit(w, root, ())
    for h, actual in reached.items():
        compatible = {w for w in worlds if all(signal(w,c,cut) == y
                      for q,c,y in h if q == "read")}
        assert actual == compatible
        path = "".join(str(p) for q,p,_ in h if q == "mount")
        if gated and len(path) < 2:
            known = {p for p in (0,1) if all(bit(w,path) == p for w in actual)}
            checked = {y for q,c,y in h if q == "read" and c == path
                       and not (cut and len(path) == 1)}
            assert known == checked
    return reached

runs = {(cut, gate): explore(cut, gate)
        for cut, gate in product((False, True), repeat=2)}
wrong = (("read", root, 0), ("mount", 1, "ok"), ("read", "1", 0))
assert wrong not in runs[False, True]
assert {bit(w,"1") for w in runs[False, False][wrong]} == {0,1}
print("histories", {key: len(r) for key,r in runs.items()})
~~~

## Два выхода

Для каждого корневого бита сверяем множества ответов по двум классам следующего бита. У исправной головки они не пересекаются. При отключении оба равны $\{0\}$. Перебираем входы $x$ независимо от разводки, проверяем сохранение старой координаты и число профилей до и после каждого достижимого верного монтажа.

~~~python
def profile(w, path, x):
    return tuple(bit(x,path[:i]) if bit(w,path[:i]) == int(p) else 0
                 for i,p in enumerate(path))

for b in (0,1):
    c = str(b)
    h = (("read", root, b), ("mount", b, "ok"))
    group = {w for w in worlds if bit(w,root) == b}
    for cut in (False, True):
        reached = runs[cut, True]
        assert reached[h] == group
        assert {profile(w,c,x) for w in group for x in worlds} == {(0,), (1,)}
        for p in (0,1):
            target = {w for w in group if bit(w,c) == p}
            replies = {signal(w,c,cut) for w in target}
            assert replies == ({0} if cut else {p})
            read = h + (("read", c, next(iter(replies))),)
            assert reached[read] == (group if cut else target)
            for q in (0,1):
                done = read + (("mount", q, "ok"),)
                assert (done in reached) == (not cut and q == p)
            for w in target:
                assert all(profile(w,c,x) == (bit(x,root),) for x in worlds)
                if not cut:
                    path = c+str(p)
                    assert reached[read + (("mount", p, "ok"),)] == target
                    assert all(profile(w,path,x) == (bit(x,root),bit(x,c)) for x in worlds)
                    assert len({profile(w,path,x) for x in worlds}) == 4
print("wiring/input pairs per mode", len(worlds)**2)
~~~

## Цель пробы IX

Из [таблицы 2.04](../../SURK-IX-v1.0/CONCEPT.md#204-когда-массы-и-образца-достаточно) строим 18 пар закона и тела. При равном $M$ все пары получают одно действие. Сравниваем проекцию на закон после обычной пробы первой зоны и после выбора по [3.07](../../SURK-IX-v1.0/FOUNDATIONS.md#307-выбор-следующей-пробы-по-истории). Считаем затраты по телам, без удвоения общих тел. Для 4.10 на одной и той же записи отдельно сравниваем тело, закон и список при известном $W_1$.

~~~python
doc = Path("SURK-IX-v1.0/CONCEPT.md").read_text().split("## 2.04.")[1].split("## 2.05.")[0]
rows = [tuple(map(int,re.findall(r"\d+",s))) for s in doc.splitlines()
        if re.match(r"^\| \d+ \|",s)]
X = {i:(a,b,c) for i,a,b,c,m,p in rows}
M = {i:m for i,a,b,c,m,p in rows}
assert len(X) == 12 and all(m == 4*sum(X[i]) and p == a for i,a,b,c,m,p in rows)
pairs = {(l,i) for i,(_,b,c) in X.items() for l in (0,1) if l == 1 or b == c}
assert len(pairs) == 18
def after(m, j=None, y=None):
    return {(l,i) for l,i in pairs if M[i] == m and (j is None or X[i][j-1] == y)}
def laws(S):
    return {l for l,i in S}

identified, costs = [], []
for i,x in X.items():
    m = M[i]
    assert laws(after(m,1,x[0])) == laws(after(m))
    j = {32:2, 40:3}.get(m)
    left = after(m,j,x[j-1]) if j else after(m)
    costs.append(3 if j else 1)
    if laws(left) == {1}:
        identified.append(i)
    else:
        assert {(0,i),(1,i)} <= left
assert identified == [2,4,5,8,10,11]
assert (costs.count(1),costs.count(3)) == (6,6)
assert after(32,1,4) == {(0,3),(1,3),(1,4)}
assert after(32,1,6) == {(0,7),(1,7)}
assert after(32,2,3) == {(1,4)}
assert after(40,3,1) == {(1,10)}
print("identified", identified, "costs", costs)
~~~

## Результат

Числа включают пустую историю в каждом режиме. Одна запись, реализуемая при разных разводках, считается один раз в данном столбце.

| Проверка допуска | Исправный контакт | Отключён выход первой головки |
|---|---:|---:|
| `checker` | 45 | 31 |
| `no_gate` | 413 | 317 |

Во всех четырёх случаях множества разводок совпали при прямом построении и отборе. В каждом режиме калибровки с `checker` проверены 64 пары разводки и входа. Случай `wrong` показывает границу применения `C28_signature`. При ответе корня 0 монтаж в 1 проходит только при свободном допуске. Полученный затем ноль не исключает ни одного значения бита в вершине 1.

В отдельной диагностике C28 до глубины 3 включительно из 128 игр гарантия есть в 52 и отсутствует в 76. В IX только $L_1$ остаётся на строках 2, 4, 5, 8, 10, 11. На шести телах потрачена 1, на остальных шести — 3. Группы по цене и по закону различны. Результаты вычислений относятся к указанным конечным моделям. Доказательство для произвольной глубины и денежный расчёт разделены в [карте](MAP.md#409-источник-нового-показания).
