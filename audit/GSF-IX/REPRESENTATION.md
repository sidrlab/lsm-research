# 4.05 · Проверка смены представления на конечных моделях

[Карта](MAP.md#405-смена-представления) · [Препятствия для R04](ISSUES.md#а08-данные-получателя) · Исходники `8d74dbdb4b9a18bd8d1ccb337cd2dd5eccd38848`. Три блока выполняются из корня на Node.js 22 отдельно от штатной проверки. Следующая команда проверяет число блоков и запускает их по порядку.

~~~sh
set -eo pipefail
awk '/^~~~bash$/ {show=1; n++; next} /^~~~$/ {show=0} show; END {if (n!=3) exit 1}' audit/GSF-IX/REPRESENTATION.md | bash -e
~~~

## Одно отношение в двух ролях

[Штатный перебор IV](../../SURK-IV-v1.0/checks/finite.mjs) проверяет насыщенность и порядок двух уточнений. Здесь фиксируем классы $X=\{0,1\}$ и $Y=\{2\}$. Каждое из 512 отношений на трёх точках читаем сначала как статическое, затем как переход с одной меткой. Перебираем все 16 таблиц на двух классах и проверяем для каждого представителя, какая таблица годится в каждой роли.

| Что требуем | Сколько отношений подходит |
|---|---:|
| Из 0 и 1 шаг либо разрешён в обоих случаях, либо запрещён в обоих | 400 |
| Совпадают множества классов следующих состояний | 160 |
| Сохраняется и отражается отношение для каждой пары точек | 16 |
| Среди 27 тотальных функций выделены те, что определяют операцию на классах | 15 |

Прямой подсчёт даёт те же числа. У строк 0 и 1 есть по одному пустому и по семь непустых вариантов, у строки 2 их восемь. Множества достигаемых классов $\varnothing,\{X\},\{Y\},\{X,Y\}$ получаются соответственно 1, 3, 1 и 3 способами. Отсюда $8(1+49)=400$ и $8(1+9+1+9)=160$. При насыщенности независимо выбираются четыре значения на парах классов. У функций есть $3(2^2+1^2)=15$ вариантов с согласованными образами. Этот перебор относится к [GSF-T04](../../SURK-III-v1.0/formal/rocq/Abstraction.v), без предположения, что из каждого исхода уже построено точное информационное состояние VIII.

~~~bash
node --input-type=module <<'JS'
import assert from 'node:assert/strict'
const points = [0,1,2], blocks = [0,1], q = x => Number(x === 2)
const bit = (r,n,i,j) => (r >> (n*i+j)) & 1
const tables = Array.from({length:16},(_,i) => i)
let rights = 0, steps = 0, exact = 0, functions = 0, descend = 0
for (let r=0; r<512; ++r) {
  const rows = points.map(i => points.filter(j => bit(r,3,i,j)))
  const has = (i,b) => rows[i].some(j => q(j) === b)
  const stable = blocks.every(b => has(0,b) === has(1,b))
  const solutions = tables.filter(t => points.every(i =>
    blocks.every(b => bit(t,2,q(i),b) === Number(has(i,b)))))
  const binary = tables.filter(t => points.every(i =>
    points.every(j => bit(t,2,q(i),q(j)) === bit(r,3,i,j))))
  assert.equal(solutions.length,Number(stable))
  assert.equal(binary.length,Number(points.every(i =>
    bit(r,3,0,i) === bit(r,3,1,i) && bit(r,3,i,0) === bit(r,3,i,1))))
  if (binary.length) assert.deepEqual(binary,solutions)
  rights += Number(Boolean(rows[0].length) === Boolean(rows[1].length))
  steps += solutions.length
  exact += binary.length
  if (rows.every(row => row.length === 1)) {
    ++functions
    const f = rows.map(row => row[0])
    assert.equal(stable,q(f[0]) === q(f[1]))
    descend += solutions.length
  }
}
assert.deepEqual([rights,steps,exact,functions,descend],[400,160,16,27,15])
console.log({rights,steps,exact,functions,descend})
JS
~~~

## Две фазы C17

В [VIII-T27](../../SURK-VIII-v1.0/FOUNDATIONS.md#L195) тест $t$ указывает на правый конец $b_1$. Запись $ij$ означает ребро от $a_i$ к $b_j$. Задаём обе модели по их собственным спискам рёбер. Проверяем все 36 упорядоченных пар источника, тест и вес. Единственная склейка рёбер — $20,30\mapsto *0$.

В каждом опыте начальная область возможных рёбер фиксирована, фаза равна 0. Проверяем все 63 непустые области и обе метки $t$. Сравниваем прямой отбор в цели с образом отбора в источнике, включая пустые ответы. Для переходов берём только непустые полученные множества $D$. Всего в одной фазе $2^4-1+2^2-1=18$ разных исходных и $2^3-1+2^2-1=10$ целевых ячеек. Проверяем каждую в обеих фазах. При повторе опыта с другой начальной областью модель запускается заново. Опыт не сообщает номер скрытого ребра.

~~~bash
node --input-type=module <<'JS'
import assert from 'node:assert/strict'
const W = ['00','01','10','11','20','30'], Wp = ['00','01','10','11','*0']
const f = e => ['20','30'].includes(e) ? '*0' : e
const image = D => [...new Set(D.map(f))].sort()
const same = (x,y) => x[1] === y[1], t = e => Number(e[1] === '1')
const weight = e => Number(e === '00')
assert.deepEqual(image(W),[...Wp].sort())
for (const x of W) {
  for (const y of W) assert.equal(same(x,y),same(f(x),f(y)))
  assert.equal(t(x),t(f(x)))
  assert.equal(weight(x),weight(f(x)))
}
const subsets = W => Array.from({length:2**W.length-1},(_,m) =>
  W.filter((_,i) => ((m+1) >> i) & 1).sort())
const select = (D,z) => D.filter(e => t(e) === z)
for (const D of subsets(W)) for (const z of [0,1])
  assert.deepEqual(image(select(D,z)),select(image(D),z))
const cells = W => subsets(W).filter(D => D.every(e => same(e,D[0])))
const src = cells(W), dst = cells(Wp)
assert.deepEqual([src.length,dst.length],[18,10])
assert.deepEqual(new Set(src.map(D => image(D).join())),new Set(dst.map(D => D.join())))

// Исходы в источнике получаем по наблюдению, затем проецируем.
function projected(p,D) {
  const outcomes = [0,1].flatMap(z => {
    const next = select(D,z)
    return next.length ? [[[1,z],image(next)]] : []
  })
  return {label:[p,t(D[0])], pairs:p ? [] : [['increment','unit']],
    outcomes:p ? [] : outcomes}
}
// В цели фаза меняется без изменения ребра. Наблюдение уже общее для всей ячейки.
function target(p,U) {
  const z = t(U[0])
  return {label:[p,z], pairs:p === 0 ? [['increment','unit']] : [],
    outcomes:p === 0 ? [[[1,z],U]] : []}
}
let checked = 0
for (const p of [0,1]) for (const D of src) {
  assert.deepEqual(projected(p,D),target(p,image(D)))
  ++checked
}
assert.equal(checked,36)
const one = ['20'], two = ['20','30']
assert.deepEqual(image(one),image(two))
assert.notEqual(one.length >= 2,two.length >= 2)
const u = image(one)
for (const change of [{label:[0,1]}, {pairs:[]}, {outcomes:[[[1,0],['00']]]}])
  assert.notDeepEqual(projected(0,one),{...target(0,u),...change})
console.log({checked, targetStates:2*dst.length})
JS
~~~

## Два дефекта одной карты

[У5](../../SURK-VIII-v1.0/ACCEPTANCE_NOTES.md#L82) · [C31](../../SURK-VIII-v1.0/COUNTERMODELS.md#L92) · [RCE-07](https://github.com/sidrlab/lsm-research/blob/c69b1812656a854a4e62b62c080a5722c1fc0880/SURK-VIII-v1.0/review-0.4/COUNTEREXAMPLES.md#rce-07-равные-β-но-потерянные-и-новые-циклы).

Перебираем все цепи отдельно над $\mathbb F_2$ и $\mathbb F_3$. В списках рёбер позиция служит идентификатором, поэтому два вхождения `22` в середине C31 различны. Вершины исходного квадрата имеют индексы 0 и 1. В C31 два отдельных ребра перенумерованы в `22` и `33`. Границу вычисляем со знаком, образы коэффициентов суммируем. Для каждой исходной цепи сверяем $\partial' E=V\partial$. Затем считаем непосредственно старые циклы с нулевым образом и индекс образа в пространстве новых циклов. Сверяем с отношениями мощностей $|A|/|C|$ и $|B|/|C|$ из [4.05е](MAP.md#405е-потеря-и-появление-циклов). Результаты по обоим полям совпали.

| Карта | $\beta\to\beta'$ | $\dim A$ | $\dim B$ | $\dim C$ | $d_-$ | $d_+$ |
|---|---|---:|---:|---:|---:|---:|
| C17, склейка листьев и рёбер | 1 → 1 | 1 | 1 | 1 | 0 | 0 |
| C31, только вершины | 1 → 2 | 0 | 1 | 0 | 0 | 1 |
| C31, затем рёбра | 2 → 1 | 1 | 0 | 0 | 1 | 0 |
| C31, составное отображение | 1 → 1 | 1 | 1 | 1 | 0 | 0 |
| RCE-07, замена квадрата | 1 → 1 | 2 | 2 | 1 | 1 | 1 |

~~~bash
node --input-type=module <<'JS'
import assert from 'node:assert/strict'
const square = ['00','01','10','11'], ids = [0,1,2,3]
const start = [...square,'22','33'], mid = [...square,'22','22'], end = [...square,'22']
const keep = [...ids,4,5], merge = [...ids,4,4]
const cases = [
  ['C17',[...square,'20','30'],[...square,'*0'],'01**','01',merge,[1,1,1,1,1,0,0]],
  ['C31a',start,mid,'0122','0122',keep,[1,2,0,1,0,0,1]],
  ['C31b',mid,end,'012','012',merge,[2,1,1,0,0,1,0]],
  ['C31',start,end,'0122','0122',merge,[1,1,1,1,1,0,0]],
  ['RCE-07',[...square,'22','33','44','55'],['00','01','22','23','32','33'],
    '002233','012323',[0,1,0,1,2,3,4,5],[1,1,2,2,1,1,1]]
]
function* chains(G,p) {
  for (let n=0; n<p**G.length; ++n)
    yield G.map((_,i) => Math.floor(n/p**i)%p)
}
const vertices = G => [...new Set(G.flatMap(([i,j]) => ['a'+i,'b'+j]))].sort()
const zero = v => v.every(c => c === 0)
function push(x,map,n,p) {
  const y = Array(n).fill(0)
  x.forEach((c,i) => {y[map[i]] = (y[map[i]]+c)%p})
  return y
}
function boundary(G,V,x,p) {
  return V.map(v => G.reduce((a,[i,j],k) =>
    (a + p + x[k]*(Number(v === 'b'+j)-Number(v === 'a'+i)))%p,0))
}
for (const [name,G,T,left,right,E,dims] of cases) {
  const v = vertices(G), w = vertices(T)
  const V = v.map(([side,i]) => w.indexOf(side + (side === 'a' ? left : right)[i]))
  assert.equal(E.length,G.length)
  assert.deepEqual(new Set(V),new Set(w.keys()))
  assert.deepEqual(new Set(E),new Set(T.keys()))
  for (const p of [2,3]) {
    const B = new Set(), C = new Set(), im = new Set()
    let A = 0, Z = 0, Zp = 0, lost = 0
    for (const y of chains(T,p)) if (zero(boundary(T,w,y,p))) ++Zp
    for (const x of chains(G,p)) {
      const b = boundary(G,v,x,p), y = push(x,E,T.length,p)
      const vb = push(b,V,w.length,p)
      assert.deepEqual(boundary(T,w,y,p),vb)
      if (zero(vb)) B.add(b.join())
      if (zero(y)) { ++A; C.add(b.join()) }
      if (zero(b)) {
        ++Z
        im.add(y.join())
        if (zero(y)) ++lost
      }
    }
    for (const c of C) assert.ok(B.has(c))
    const added = Zp/im.size
    assert.equal(lost*C.size,A)
    assert.equal(added*C.size,B.size)
    assert.deepEqual([Z,Zp,A,B.size,C.size,lost,added],dims.map(d => p**d))
  }
  console.log(name,dims.join(' '))
}
JS
~~~

Проверка относится к указанным графам и картам. Аргумент над произвольным общим полем дан в [карте](MAP.md#405е-потеря-и-появление-циклов). Шаблоны VIII и проверяемый корпус не изменяются.
