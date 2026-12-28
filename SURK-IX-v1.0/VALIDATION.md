# SURK-IX. Проверка результатов

## 3.01. Однозначность восстановления при известном законе

28.12.2026 · [План группы А](../research/plan/03-research.md#а-какой-части-достаточно-при-известном-законе) · [Научная новизна](../NOVELTY_REGISTRY.md#surk-ix--301)

| Что проверено | Основание | Статус |
|---|---|---|
| [Критерий для фиксированных проб](FOUNDATIONS.md#301-однозначность-восстановления-при-известном-законе) | В [I-T02](../SURK-III-v1.0/docs/08_SURK_I_foundations.md#i02-статическая-двойственность) подставлены $X=W$, $I=O$, $p=T$, $Z=Y$. Реализуемость даёт существование, постоянство на слое даёт единственность. | Доказано вручную в обе стороны. N0 |
| Извлечение ответа | На полном конечном списке достаточно поиска первого совпадения при условиях 3.01. В $W_0$ ответ вычисляется напрямую. | Ручное обоснование и сверка формулы на всех шести телах |
| [Недостаточность двух проб в $W_1$](COUNTERMODELS.md) | В строках 3 и 4 показания совпадают, тройки различны. | Ручная контрмодель и конечная сверка |

В SURK-I теорема [`invariant_value`](../SURK-III-v1.0/formal/surk/Reconstruction.v#L31) устанавливает существование единственного значения в `Prop` на каждом непустом слое при условии инвариантности и обратную импликацию. Подстановка для IX сверена вручную. В IX нет проверенных в Rocq утверждений. Научная приёмка главы открыта. Проверка фиксированных проб не решает задачи об их выборе, цене или устойчивости.

### Сверка таблицы 2.04

Для каждой строки [таблицы](CONCEPT.md#204-когда-массы-и-образца-достаточно) пересчитать показания из тройки. Затем сгруппировать ответы по $(M,P)$ и независимо проверить все неупорядоченные пары разных строк на нарушение импликации 3.01.

| Класс | Сравнено пар строк | Реализуемых записей | Записей с одним ответом | Пары строк с разными ответами при равных данных |
|---|---:|---:|---:|---|
| $W_0$ | 15 | 6 | 6 | нет |
| $W_1$ | 66 | 10 | 8 | 3 и 4 при $(32,4)$, 9 и 10 при $(40,6)$ |

Воспроизведение из корня на Node.js 22.23.5 вне формального корпуса.

~~~bash
node --input-type=module <<'JS'
import { readFileSync } from 'node:fs'
import assert from 'node:assert/strict'
const text = readFileSync('SURK-IX-v1.0/CONCEPT.md', 'utf8').split('## 2.04.')[1].split('## 2.05.')[0]
const rows = text.split('\n').filter(line => /^\| \d+ \|/.test(line)).map(line => {
  const [id, a, b, c, m, p] = line.match(/\d+/g).map(Number)
  assert.ok([4, 6].includes(a) && 1 <= c && c <= b && b <= 3)
  assert.deepEqual([m, p, line.includes('| да |')], [4*(a+b+c), a, b === c])
  return {id, a, b, c, m, p, answer: [a,b,c].join(',')}
})
assert.equal(rows.length, 12)
assert.equal(new Set(rows.map(r => r.answer)).size, 12)
const small = rows.filter(r => r.b === r.c)
for (const {m,p,b,c} of small) assert.deepEqual([b,c], [(m-4*p)/8, (m-4*p)/8])
for (const worlds of [small, rows]) {
  const groups = Map.groupBy(worlds, r => [r.m,r.p].join(','))
  const unique = [...groups.values()].filter(g => new Set(g.map(r => r.answer)).size === 1)
  let pairs = 0
  const violations = []
  for (const [i,w] of worlds.entries()) for (const v of worlds.slice(i+1)) {
    pairs++
    if (w.m === v.m && w.p === v.p && w.answer !== v.answer)
      violations.push([w.id, v.id, w.m, w.p])
  }
  const result = [pairs, groups.size, unique.length, violations]
  assert.deepEqual(result, worlds === small ? [15,6,6,[]] : [66,10,8,[[3,4,32,4],[9,10,40,6]]])
  console.log(result)
}
JS
~~~

## 3.02. Самый дешёвый достаточный набор проб

28.12.2026 · [Доказательство](FOUNDATIONS.md#302-самый-дешёвый-достаточный-набор-проб) · [Контрмодели](COUNTERMODELS.md#302-минимальность-и-цена) · [Сравнение с литературой](../NOVELTY_REGISTRY.md#surk-ix--302)

Для каждого набора посчитаны неупорядоченные пары разных ответов с одинаковыми показаниями. Ноль означает достаточность. Последний столбец относится к отдельному классу из двух строк.

| Набор | Цена | Доля объёма | Пропущено в $W_0$ из 15 | В $W_1$ из 66 | На строках 1 и 7 из 1 |
|---|---:|---:|---:|---:|---:|
| $\varnothing$ | 0 | 0 | 15 | 66 | 1 |
| $\{M\}$ | 1 | 0 | 2 | 7 | 0 |
| $\{P\}$ | 2 | $1/12$ | 6 | 30 | 0 |
| $\{M,P\}$ | 3 | $1/12$ | 0 | 2 | 0 |

На всех шести телах $W_0$ минимум равен 3, при бюджете 2 решения нет. В $W_1$ решения нет даже без ограничения цены. На строках 1 и 7 минимум равен 1, оба одноэлементных набора минимальны по включению. Общий довод о покрытии пар и положительных ценах проверен вручную. Научный статус N0. Для IX проверки в Rocq и научной приёмки пока нет.

### Перебор наборов

Из корня на Node.js 22.23.5. В каждой строке 2.04 тройка уникальна, поэтому число различных записей должно совпасть с числом строк ровно при отсутствии пропущенных пар. Номер строки служит только для сверки свидетелей.

~~~bash
node --input-type=module <<'JS'
import { readFileSync } from 'node:fs'
import assert from 'node:assert/strict'
const table = readFileSync('SURK-IX-v1.0/CONCEPT.md', 'utf8').split('## 2.04.')[1].split('## 2.05.')[0]
const rows = table.split('\n').filter(line => /^\| \d+ \|/.test(line)).map(line => {
  const [id,a,b,c,M,P] = line.match(/\d+/g).map(Number)
  assert.deepEqual([M,P,line.includes('| да |')], [4*(a+b+c),a,b === c])
  return {id, M, P, small: b === c, answer: [a,b,c].join(',')}
})
assert.equal(new Set(rows.map(r => r.answer)).size, rows.length)
const W0 = rows.filter(r => r.small)
const two = rows.filter(r => [1,7].includes(r.id))
assert.deepEqual([W0.length,rows.length,two.length], [6,12,2])

function inspect(worlds, budget) {
  const sets = [{name: '', cost: 0}]
  for (const [q,k] of [['M',1],['P',2]])
    sets.push(...sets.map(s => ({name: s.name+q, cost: s.cost+k})))
  const missed = sets.map(({name}) => {
    const probes = [...name]
    const pairs = []
    for (const [i,w] of worlds.entries()) for (const v of worlds.slice(i+1))
      if (w.answer !== v.answer && probes.every(q => w[q] === v[q])) pairs.push([w.id,v.id])
    const records = new Set(worlds.map(w => probes.map(q => w[q]).join(',')))
    assert.equal(pairs.length === 0, records.size === worlds.length)
    return pairs
  })
  const good = sets.filter(({name,cost},i) =>
    cost <= budget && (name.includes('P') ? 1/12 : 0) <= 1/10 && !missed[i].length)
  const minimal = good.filter(s => !good.some(t =>
    t !== s && [...t.name].every(q => s.name.includes(q))))
  const best = good.filter(s => good.every(t => s.cost <= t.cost))
  return {missed, minimal: minimal.map(s => s.name), best}
}
const a = inspect(W0,3), b = inspect(rows,Infinity), c = inspect(two,3)
assert.deepEqual([a,b,c].map(r => r.missed.map(p => p.length)),
  [[15,2,6,0],[66,7,30,2],[1,0,0,0]])
assert.deepEqual(a.missed[1], [[3,7],[6,9]])
assert.ok(a.missed[2].some(([i,j]) => i === 1 && j === 3))
assert.deepEqual(b.missed[3], [[3,4],[9,10]])
assert.deepEqual([a.minimal,b.minimal,c.minimal], [['MP'],[],['M','P']])
assert.deepEqual([a.best,inspect(W0,2).best,b.best,c.best],
  [[{name:'MP',cost:3}],[],[],[{name:'M',cost:1}]])
console.log(a.best, b.best, c.best)
JS
~~~

## 3.03. Устойчивость к погрешности одной пробы

28.12.2026 · [Критерий и итог группы А](FOUNDATIONS.md#303-устойчивость-к-погрешности-одной-пробы) · [Контрмодели](COUNTERMODELS.md#303-общие-записи-на-границе) · [Сравнение с литературой](../NOVELTY_REGISTRY.md#surk-ix--303)

Каждый опыт сохраняет одну точную пробу. Из 15 пар тел $W_0$ сравниваем те, в которых эта проба совпадает. В последнем столбце указаны все пары строк и их общие записи в порядке «масса, плотность образца» при первом пересечении интервалов.

| Проба с ошибкой | Совпадает | Число пар | Расстояния по изменяемой пробе | Условие гарантии | Первые совпадения |
|---|---|---:|---|---|---|
| Масса | $P$ | 6 | 8 у четырёх пар, 16 у двух | $\varepsilon_M<4$ | 1 и 3 при $(28,4)$, 3 и 6 при $(36,4)$, 7 и 9 при $(36,6)$, 9 и 12 при $(44,6)$ |
| Плотность образца | $M$ | 2 | 2 у обеих пар | $\varepsilon_P<1$ | 3 и 7 при $(32,5)$, 6 и 9 при $(40,5)$ |

Для каждого порога отдельно проверены пересечение замкнутых интервалов и отбор всех тел по каждой общей записи. В $W_1$ при нулевой ошибке воспроизведены обе неоднозначные записи 3.01. Критерий для всех вещественных допусков и пример с непрерывной плотностью доказаны вручную. Научный статус N0. Группа А выполнена в границах 3.01–3.03. Формализация и научная приёмка IX открыты.

### Сверка границ

Из корня на Node.js 22.23.5. Интервалы сравниваются по концам без округления показаний или перебора сетки ошибок. В каждой паре учитывается совпадение точной пробы.

~~~bash
node --input-type=module <<'JS'
import { readFileSync } from 'node:fs'
import assert from 'node:assert/strict'
const table = readFileSync('SURK-IX-v1.0/CONCEPT.md', 'utf8').split('## 2.04.')[1].split('## 2.05.')[0]
const rows = table.split('\n').filter(line => /^\| \d+ \|/.test(line)).map(line => {
  const [id,a,b,c,M,P] = line.match(/\d+/g).map(Number)
  assert.deepEqual([M,P,line.includes('| да |')], [4*(a+b+c),a,b === c])
  return {id, M, P, small: b === c, answer: [a,b,c].join(',')}
})
const W0 = rows.filter(w => w.small)
assert.equal(rows.length, 12)
assert.deepEqual(W0.map(w => w.id), [1,3,6,7,9,12])
assert.equal(new Set(rows.map(w => w.answer)).size, 12)

function compare(worlds, q, r, eps) {
  const gaps = [], shared = []
  for (const [i,w] of worlds.entries()) for (const v of worlds.slice(i+1)) {
    if (w[r] !== v[r] || w.answer === v.answer) continue
    gaps.push(Math.abs(w[q]-v[q]))
    const left = Math.max(w[q]-eps, v[q]-eps)
    const right = Math.min(w[q]+eps, v[q]+eps)
    if (left > right) continue
    // При первом пересечении допустима ровно одна общая запись.
    assert.equal(left, right)
    const record = {[q]: left, [r]: w[r]}
    const compatible = worlds.filter(t => t[r] === record[r] && Math.abs(t[q]-record[q]) <= eps)
    assert.deepEqual(compatible.map(t => t.id), [w.id, v.id])
    shared.push([w.id,v.id,record.M,record.P])
  }
  return {gaps: gaps.sort((a,b) => a-b), shared}
}
for (const [q,r,limit,gaps,shared] of [
  ['M','P',4,[8,8,8,8,16,16],[[1,3,28,4],[3,6,36,4],[7,9,36,6],[9,12,44,6]]],
  ['P','M',1,[2,2],[[3,7,32,5],[6,9,40,5]]]
]) {
  const exact = compare(W0,q,r,0)
  assert.deepEqual(exact, {gaps, shared: []})
  assert.equal(exact.gaps[0]/2, limit)
  assert.deepEqual(compare(W0,q,r,limit), {gaps, shared})
  assert.deepEqual(compare(rows,q,r,0).shared, [[3,4,32,4],[9,10,40,6]])
  console.log(q, limit, shared)
}
JS
~~~

## 3.04. Что определяет внешний отклик при известном окружении

28.12.2026 · [Доказательство](FOUNDATIONS.md#304-что-определяет-внешний-отклик-при-известном-окружении) · [Контрмодели](COUNTERMODELS.md#304-разные-тела-с-одним-внешним-полем) · [Сравнение с литературой](../NOVELTY_REGISTRY.md#surk-ix--304)

Группируем строки [2.04](CONCEPT.md#204-когда-массы-и-образца-достаточно) только по массе. Номера строк служат для сверки. Прочерк означает несовместимость показания с классом. В последнем столбце перечислены все возможные значения разности в $W_1$.

| Масса $M$ | Строки $W_0$ | Строки $W_1$ | $\rho_2-\rho_3$ в $W_1$ |
|---:|---|---|---|
| 24 | 1 | 1 | 0 |
| 28 | — | 2 | 1 |
| 32 | 3, 7 | 3, 4, 7 | 0, 2 |
| 36 | — | 5, 8 | 1 |
| 40 | 6, 9 | 6, 9, 10 | 0, 2 |
| 44 | — | 11 | 1 |
| 48 | 12 | 12 | 0 |

В $W_0$ единственную тройку дают две массы из четырёх, в $W_1$ четыре из семи. Число неразличимых пар равно 2 и 7 соответственно, как для набора $\{M\}$ в [3.02](#302-самый-дешёвый-достаточный-набор-проб). Для всех двоичных свойств проверено совпадение ответов в каждой такой паре. Условие выполняется для 16 из 64 свойств на $W_0$ и для 128 из 4096 на $W_1$.

Переход от поля к массе проверен вручную по теореме о сферических оболочках. Критерий 3.01 применён при $I=\varnothing$. Условия на коэффициенты линейных комбинаций следуют из разностей троек строк 7 и 3, затем 4 и 3. Их достаточность и признак нечётности доказаны в 3.04. Научный статус N0. Для IX формализация и научная приёмка открыты.

### Сверка по одной внешней пробе

Из корня на Node.js 22.23.5. Перебор назначает один бит каждой строке класса и сравнивает ответы на парах равной массы. Отдельно сверяются состав групп и возможные разности плотностей с таблицей выше.

~~~bash
node --input-type=module <<'JS'
import { readFileSync } from 'node:fs'
import assert from 'node:assert/strict'
const section = (file, start, end) => readFileSync('SURK-IX-v1.0/'+file, 'utf8')
  .split(start)[1].split(end)[0].split('\n').filter(s => /^\| \d+ \|/.test(s))
const rows = section('CONCEPT.md','## 2.04.','## 2.05.').map(line => {
  const [id,a,b,c,M] = line.match(/\d+/g).map(Number)
  assert.equal(M, 4*(a+b+c))
  assert.equal(b-c === 1, M/4 % 2 === 1)
  return {id, M, gap: b-c, densities: [a,b,c]}
})
const W0 = rows.filter(w => w.gap === 0)
const expected = section('VALIDATION.md','## 3.04.','### Сверка').map(line => {
  const [,m,...cells] = line.split('|')
  return [Number(m), ...cells.slice(0,3).map(s => (s.match(/\d+/g) ?? []).map(Number))]
})
const ids = (worlds,m) => worlds.filter(w => w.M === m).map(w => w.id)
const masses = [...new Set(rows.map(w => w.M))].sort((a,b) => a-b)
assert.deepEqual(masses.map(m => [m, ids(W0,m), ids(rows,m),
  [...new Set(rows.filter(w => w.M === m).map(w => w.gap))].sort()]), expected)

for (const worlds of [W0,rows]) {
  const pairs = []
  for (let i=0; i<worlds.length; i++) for (let j=0; j<i; j++)
    if (worlds[i].M === worlds[j].M) pairs.push([i,j])
  const invariant = f => pairs.every(([i,j]) => f(i) === f(j))
  for (const k of [0,1,2]) assert.ok(!invariant(i => worlds[i].densities[k]))
  assert.ok(invariant(i => worlds[i].gap === 1))
  assert.equal(invariant(i => worlds[i].gap === 0), worlds === W0)
  const total = 2 ** worlds.length
  let count = 0
  for (let mask=0; mask<total; mask++)
    if (invariant(i => (mask >> i) & 1)) count++
  const groups = new Set(worlds.map(w => w.M)).size
  assert.equal(count, 2 ** groups)
  const unique = masses.filter(m => ids(worlds,m).length === 1)
  const result = [groups,unique,pairs.length,count,total]
  assert.deepEqual(result, worlds === W0 ? [4,[24,48],2,16,64] : [7,[24,28,44,48],7,128,4096])
  console.log(result)
}
JS
~~~
