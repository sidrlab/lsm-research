# 4.06–4.08 · Конечная сверка на таблице IX

[Карта аудита](MAP.md#406-сохранение-будущих-выводов) · [Условия применения](ISSUES.md#а10-продолжение-и-пересмотр) · Исходники `f438d61e28ac903b473fdd83f8ad6b8e42b2119e`.

Блоки выполняются вместе из корня на Python 3. Они читают таблицы и текст определения `bodies`. Программы глав, Rocq и CI не запускаются. Номера строк нужны проверяющему для сравнения упорядоченных списков. Они недоступны как подсказка исполнителю.

~~~sh
set -eo pipefail
awk '/^~~~python$/ {show=1; n++; next} /^~~~$/ {show=0} show; END {if (n!=4) exit 1}' audit/GSF-IX/CONTINUATIONS.md | python3 -IB
~~~

## Общие данные

Строим тройки по ограничениям [2.04](../../SURK-IX-v1.0/CONCEPT.md#204-когда-массы-и-образца-достаточно). Сверяем порядок, класс, массу и показание с таблицей, а тройки также с [Bodies.v](../../SURK-IX-v1.0/formal/Bodies.v#L8).

~~~python
from collections import Counter
from itertools import combinations, product
from pathlib import Path
import re

ix = Path("SURK-IX-v1.0")
doc = (ix / "CONCEPT.md").read_text().split("## 2.04.")[1].split("## 2.05.")[0]
src = (ix / "formal/Bodies.v").read_text().split("Definition bodies :")[1].split("].")[0]
P = (4, 6)
X = dict(enumerate(((a,b,c) for a in P for b in (1,2,3) for c in range(1,b+1)), 1))
M = {i: 4*sum(x) for i,x in X.items()}
Q = {i: b == c for i,(a,b,c) in X.items()}
W0 = [i for i in X if Q[i]]
masses = sorted(set(M.values()))
table = [s for s in doc.splitlines() if re.match(r"^\| \d+ \|",s)]
assert [tuple(map(int,re.findall(r"\d+",s))) for s in table] == [
    (i,*x,M[i],x[0]) for i,x in X.items()]
assert [s.split("|")[3].strip() for s in table] == ["да" if Q[i] else "нет" for i in X]
assert [tuple(map(int,r)) for r in re.findall(r"\((\d+),(\d+),(\d+)\)",src)] == list(X.values())
first = {m: tuple(i for i in X if M[i] == m) for m in masses}
second = {(m,p): tuple(i for i in first[m] if X[i][0] == p) for m in masses for p in P}
valid = {k:v for k,v in second.items() if v}
assert (len(X),len(W0),len(masses),len(second),len(valid)) == (12,6,7,14,10)
~~~

## 4.06. Ответ, допустимость и отзыв

Перебираем разбиения семи масс. Очередная масса попадает либо в один из уже построенных блоков, либо в новый последний блок. Это даёт каждое разбиение один раз. Для второго ответа сравниваем три задачи. В первой учитываются только реализуемые пары, во второй добавляется требование сохранить множество возможных $P$, в третьей требуется правильный отказ на невозможной паре. Право физически взять пробу в этом подсчёте остаётся прежним.

~~~python
def partitions(items):
    if not items:
        yield ()
        return
    x = items[-1]
    for part in partitions(items[:-1]):
        yield part + ((x,),)
        for j,block in enumerate(part):
            yield part[:j] + (block + (x,),) + part[j+1:]

def fits(part, data):
    return all(len({data[m,p] for m in block if (m,p) in data}) <= 1
               for block in part for p in P)

parts = list(partitions(masses))
good = [part for part in parts if fits(part, valid)]
exact = [part for part in good if all(
    len({tuple(p for p in P if (m,p) in valid) for m in block}) == 1 for block in part)]
assert len(parts) == 877 and Counter(map(len,good)) == {5:2,6:4,7:1}
assert exact == [part for part in parts if fits(part,second)] == [tuple((m,) for m in masses)]
assert len(set(first.values())) == 7

extra = {(m,p,q): tuple(i for i in rows if Q[i] == q)
         for (m,p),rows in valid.items() for q in (0,1)}
conflicts = [(m,q,extra[m,4,q],extra[m,6,q]) for m in masses for q in (0,1)
             if all(extra.get((m,p,q)) for p in P) and extra[m,4,q] != extra[m,6,q]]
assert conflicts == [(32,1,(3,),(7,)),(36,0,(5,),(8,)),(40,1,(6,),(9,))]
assert sum(bool(v) for v in extra.values()) == 12

prior = {(law,i) for i in X for law in (0,1) if law == 1 or Q[i]}
def replay(*tests):
    return {(law,i) for law,i in prior if all(test(i) for test in tests)}

mass32 = lambda i: M[i] == 32
sample4 = lambda i: X[i][0] == 4
actual = (1,4)
assert len(prior) == 18 and not replay(lambda i:M[i] == 28, lambda i:X[i][0] == 6)
assert replay(mass32,sample4,Q.get) == {(0,3),(1,3)}
assert replay(mass32,sample4) == {(0,3),(1,3),actual}
assert replay(mass32,lambda i:X[i][1] == 3) == {actual}
assert replay(mass32,lambda i:X[i][1] == 2) == {(0,3),(1,3)}
assert len(replay(mass32)) == 5 and (0,3) in replay(mass32)
print("4.06", len(parts), sorted(Counter(map(len,good)).items()), len(exact), conflicts)
~~~

На десяти входах вторую выдачу сохраняют 7 разбиений из 877. Два из них имеют пять блоков. С сохранением возможных показаний либо с четырьмя обязательными отказами остаётся одно разбиение на семь блоков. Для $Q$ проверены 20 продолжений, 12 непустых. Последние две пары проверок относятся к **разным опытам** с первой и со второй зоной.

## 4.07. Носитель и шкала

Сравниваем тройки при фиксированной среде. Для неизвестной среды берём полный набор сочетаний тела с вкладом из каждого указанного $D$. Для проверки численного вывода используем только $W_0$ при известной среде. Строим потенциал на дереве, затем проверяем оставшееся ребро. Веса целые, поэтому для $\mathbb Q$ достаточно точной целочисленной арифметики. В $\mathbb F_2$ приводим целые веса по модулю 2.

~~~python
def collisions(worlds, offsets):
    readings = {}
    for i in worlds:
        for b in offsets:
            readings.setdefault((M[i]+b,X[i][0]),set()).add(i)
    return {key: ids for key,ids in readings.items() if len(ids) > 1}

assert not collisions(W0,[0]) and not collisions(W0,[0,24])
assert collisions(W0,[0,8])[32,4] == {1,3}
assert collisions(X,[0]) == {(32,4):{3,4},(40,6):{9,10}}
same = [(i,j) for i,j in combinations(X,2) if M[i] == M[j]]
assert (len(same),sum(X[i][0] != X[j][0] for i,j in same)) == (7,5)
E = {(M[i],X[i][0]):X[i][1] for i in W0}
assert set(E) == {(24,4),(32,4),(32,6),(40,4),(40,6),(48,6)}
assert all(8*v == m-4*p for (m,p),v in E.items())
assert M[3] == M[7] and X[1][0] == X[3][0] and X[1][1] == X[7][1] != X[3][1]

def residual(power):
    weight = {edge: value**power for edge,value in E.items()}
    a,b = (40,6)
    tree = set(E) - {(a,b)}
    potential = {32:0}  # Здесь номера масс и показаний не пересекаются.
    while len(potential) < 6:
        before = len(potential)
        for m,p in tree:
            if m in potential:
                potential[p] = potential[m] + weight[m,p]
            if p in potential:
                potential[m] = potential[p] - weight[m,p]
        assert len(potential) > before
    assert all(potential[p]-potential[m] == weight[m,p] for m,p in tree)
    return weight[a,b] - (potential[b]-potential[a])

assert (residual(1),residual(2),residual(2)%2) == (0,-2,0)
print("4.07", len(E), residual(1), residual(2), residual(2)%2)
~~~

Для $\rho_2$ и $\rho_2^2$ над $\mathbb Q$ остатки соответственно $0$ и $-2$. Во втором примере над $\mathbb F_2$ остаток нулевой. В $W_1$ одному ребру $(32,4)$ отвечают две разные плотности $\rho_2$ в строках 3 и 4.

## 4.08. Профиль, затраты и сброс

Считаем все двоичные свойства 12 тел, постоянные при одинаковых данных. Затем по [формулам 3.11–3.12](../../SURK-IX-v1.0/FOUNDATIONS.md#от-построения-до-второго-ответа) пересчитываем число команд, стоимость чтений и такты. Для каждой из 14 пар сравниваем их с [таблицами 3.11 и 3.12](../../SURK-IX-v1.0/VALIDATION.md#311-сверка-расходов). Максимумы берём по десяти реализуемым входам. Отдельно считаем вариант А из [3.13](../../SURK-IX-v1.0/VALIDATION.md#313-сверка-без-доступа-к-записи). Из первой выдачи убраны две команды выбора режима и одна проверка на каждый оборот внешнего цикла. На вторую выдачу с вводом и сбросом уходит восемь команд. Длины программ сохраняются.

~~~python
def observable(key):
    pairs = [(i-1,j-1) for i,j in combinations(X,2) if key(i) == key(j)]
    return sum(all(bits[i] == bits[j] for i,j in pairs) for bits in product((0,1),repeat=12))

counts = [observable(k) for k in (M.get,lambda i:(M[i],X[i][0]),lambda i:X[i][0])]
assert counts == [128,1024,4]
validation = (ix / "VALIDATION.md").read_text()
def published(n):
    text = validation.split("## 3."+n+".")[1].split("### Программ")[0]
    data = {}
    for line in text.splitlines():
        if re.match(r"^\| \d+ \|",line):
            fields = line.split("|")[1:-1]
            m,p = map(int, fields[:2])
            assert (m,p) not in data
            data[m,p] = tuple(map(int,fields[-2:]))
    assert data.keys() == second.keys()
    return data

rule, fact = published("11"), published("12")
def cost(size, words, steps, rows):
    return (91+size,96+16*words,16*steps,0,17*steps+4+5*(rows+2))

cases = []
for (m,p),answer in second.items():
    j = int(m >= 44)
    k = m//4 - 4 - 2*j
    g = 2-j
    sums = {4+2*x:k-2*(x-j) for x in range(j,2)}
    n,w = len(first[m]),len(answer)
    e1 = sum(1 <= s <= 3 for s in sums.values())
    e2 = int(1 <= sums.get(p,0) <= 3)
    r0 = 9+2*j
    r1 = 15+23*g-e1+3*n
    r2 = 14+5*g+19*(p in sums)-e2+3*w
    f1,f2 = r1-2+j,r2-2+j
    R = cost(6,43,r0+r1+r2,n+w)
    F = cost(5,36,5+f1+f2,n+w)
    assert (R[2],R[4]) == rule[m,p] and (F[2],F[4]) == fact[m,p]
    assert R[4]-F[4] == 136 and R[2]-F[2] == 128
    if answer:
        RA = cost(6,43,r0+r1-2-g+8,n+1)
        FA = cost(5,36,5+f1-2-g+8,n+1)
        cases.append((R,F,RA,FA))
peaks = [tuple(map(max,zip(*column))) for column in zip(*cases)]
assert peaks == [(97,784,2048,0,2215),(96,672,1920,0,2079),
                 (97,784,1328,0,1445),(96,672,1232,0,1343)]

# Для каждого P считаем совпадения среди всех упорядоченных по таблице подсписков.
for p in P:
    targets = Counter(rows for (m,q),rows in valid.items() if p == q)
    assert len(targets) == 5 and targets[()] == 0
    hist = Counter(targets[tuple(i for i in X if mask & (1 << (i-1)))] for mask in range(4096))
    assert hist == {0:4091,1:5}
hits = [(m,p) for (m,p),rows in valid.items() if [X[i] for i in rows] == [(p,1,1)]]
assert hits == [(24,4),(32,6)]
print("4.08", counts, peaks, hits)
~~~

Сначала напечатаны максимумы для $R,F$ при доступной записи, затем для их вариантов А при закрытой записи. У каждого $P$ ровно пять из 4096 вторых списков дают одно совпадение, остальные дают ноль. Верхняя граница достигается при выдаче одной тройки $(4,1,1)$ или $(6,1,1)$ в зависимости от образца. Сверка арифметики не проверяет реализацию сброса. Обоснование единственности завершённого ответа по $P$ дано [в карте](MAP.md#408д-сброс-и-число-успехов).
