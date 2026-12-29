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

## 3.05. Внутренняя проба и неизвестное окружение

28.12.2026 · [Доказательство и итог группы Б](FOUNDATIONS.md#305-внутренняя-проба-и-неизвестное-окружение) · [Контрмодели](COUNTERMODELS.md#305-одна-запись-при-разных-массах) · [Оценка новизны](../NOVELTY_REGISTRY.md#surk-ix--305)

Для каждого класса тел из [2.04](CONCEPT.md#204-когда-массы-и-образца-достаточно) проверены три режима на одних и тех же мирах $X_i\times D$. Среда даёт вклад $b\mathbf u$, поэтому $z=M+b$ передаёт весь вектор. Известному окружению после вычитания его вклада соответствует $D=\{0\}$.

В трёх средних столбцах посчитаны **пары разных тел**, для которых возможна хотя бы одна общая запись указанного вида. Пару считаем один раз при любом числе таких записей. Всего пар 15 в $X_0$ и 66 в $X_1$. В последнем столбце считаем сами совместные записи.

| Тела | $D$ | Только $z$ | Только $P$ | $(z,P)$ | Записей с одной тройкой из всех реализуемых |
|---|---|---:|---:|---:|---:|
| $X_0$ | $\{0\}$ | 2 | 6 | 0 | 6 из 6 |
| $X_0$ | $\{0,8\}$ | 10 | 6 | 4 | 4 из 8 |
| $X_0$ | $\{0,16\}$ | 6 | 6 | 2 | 8 из 10 |
| $X_0$ | $\{0,24\}$ | 3 | 6 | 0 | 12 из 12 |
| $X_1$ | $\{0\}$ | 7 | 30 | 2 | 8 из 10 |
| $X_1$ | $\{0,8\}$ | 26 | 30 | 12 | 8 из 14 |
| $X_1$ | $\{0,16\}$ | 14 | 30 | 4 | 12 из 18 |
| $X_1$ | $\{0,24\}$ | 8 | 30 | 2 | 16 из 20 |

В известной среде образец дополнительно разделяет 2 пары в $X_0$ и 5 в $X_1$. Поле после учёта образца разделяет соответственно 6 и 28 пар. Это сравнение сведений, порядок опыта прежний. При $D=\{0,8\}$ в $X_0$ обе пробы оставляют пары 1 и 3, 3 и 6, 7 и 9, 9 и 12. При $D=\{0,24\}$ среди тел разной массы поле совпадает только у строк 1 и 12. Его снимает образец. Число записей может вырасти за счёт различий среды без улучшения различимости тел.

При $D=\{0,8\}$ в $X_0$ из 64 двоичных свойств тела на всех записях определимы 2 по полю, 4 по образцу и те же 4 по обеим пробам. При этом совместная запись даёт единственную тройку в четырёх случаях из восьми. По одному образцу таких записей нет.

Дополнительно перебраны все 511 непустых подмножеств девяти вкладов из списка ниже, включая отрицательные и дробные. В 77 случаях обе пробы достаточны для $X_0$, и на каждом входе проверена формула восстановления. Для $X_1$ подходящих наборов нет. Эти числа относятся только к выбранному списку.

**Основания.** В [VI-T01–T02](../SURK-VI-v1.0/FOUNDATIONS.md#2-определимость) берём $a=\mathbf Z$, $s=P$, $t=T$, область — допустимые пары тела и окружения. Вручную сверены [единственность на образе](../SURK-VI-v1.0/formal/Profiles.v#L13) и [достаточность двух свидетелей при совместной определимости](../SURK-VI-v1.0/formal/Profiles.v#L50). Свидетели предъявлены явно. Суперпозиция, пример с точечным источником и граница применения закона Гаусса проверены вручную. Научный статус N0. Подстановка для IX и критерий для произвольного $D$ в Rocq не проверялись. Научная приёмка IX открыта.

### Сверка трёх режимов

Из корня на Node.js 22.23.5. Группируем миры по видимым данным, затем сравниваем полученные пары с прямой проверкой разностей на телах. Номер строки обозначает уникальную тройку и в показания не входит.

~~~bash
node --input-type=module <<'JS'
import { readFileSync } from 'node:fs'
import assert from 'node:assert/strict'
const lines = (file, start, end) => readFileSync('SURK-IX-v1.0/'+file,'utf8')
  .split(start)[1].split(end)[0].split('\n')
const numbers = line => line.match(/\d+/g).map(Number)
const rows = lines('CONCEPT.md','## 2.04.','## 2.05.').filter(s => /^\| \d+ \|/.test(s))
  .map(s => {
    const [id,a,b,c,M,P] = numbers(s)
    assert.deepEqual([M,P,s.includes('| да |')], [4*(a+b+c),a,b === c])
    return {id,M,P,small:b === c,answer:[a,b,c].join(',')}
  })
const classes = [rows.filter(x => x.small),rows]
assert.deepEqual(classes.map(xs => new Set(xs.map(x => x.answer)).size), [6,12])
assert.deepEqual(rows.map(x => x.id), Array.from({length:12}, (_,i) => i+1))

function compare(xs,D) {
  const worlds = xs.flatMap(x => D.map(b => ({...x,z:x.M+b})))
  const field = w => w.z, sample = w => w.P, both = w => [w.z,w.P].join(',')
  const groups = Map.groupBy(worlds,both)
  const unique = [...groups.values()].filter(g => new Set(g.map(w => w.id)).size === 1)
  const pairs = [field,sample,both].map(key => {
    const missed = new Set()
    for (const group of Map.groupBy(worlds,key).values())
      for (const x of group) for (const y of group)
        if (x.id < y.id) missed.add([x.id,y.id].join(','))
    return missed
  })
  const delta = new Set(D.flatMap(b => D.map(c => Math.abs(b-c))))
  for (const x of xs) for (const y of xs) if (x.id < y.id) {
    const common = delta.has(Math.abs(x.M-y.M)), same = x.P === y.P
    assert.deepEqual(pairs.map(s => s.has([x.id,y.id].join(','))),
      [common, same, common && same])
  }
  if (xs === classes[0])
    assert.equal(unique.length === groups.size, !delta.has(8) && !delta.has(16))
  else assert.ok(pairs[2].has('3,4'))
  return {groups, pairs, counts:[...pairs.map(s => s.size),unique.length,groups.size]}
}

const table = lines('VALIDATION.md','## 3.05.','### Сверка').filter(s => s.startsWith('| $X_'))
const actual = []
for (const [i,xs] of classes.entries()) for (const D of [[0],[0,8],[0,16],[0,24]]) {
  const {counts,groups,pairs} = compare(xs,D)
  actual.push([i,...D,...counts])
  if (i === 0 && D[1] === 8) {
    assert.deepEqual(pairs[2],new Set(['1,3','3,6','7,9','9,12']))
    assert.deepEqual(groups.get('32,4').map(w => w.id),[1,3])
    assert.deepEqual(groups.get('24,4').map(w => w.id),[1])
    const ids = xs.map(x => x.id)
    const masks = Array.from({length:2**ids.length}, (_,k) => k)
    const properties = pairs.map(set => masks.filter(mask => {
      const bit = id => (mask >> ids.indexOf(id)) & 1
      return [...set].every(pair => {
        const [a,b] = numbers(pair)
        return bit(a) === bit(b)
      })
    }))
    assert.deepEqual(properties,[[0,63],[0,7,56,63],[0,7,56,63]])
  }
  if (i === 0 && D[1] === 24) {
    assert.deepEqual(groups.get('48,4').map(w => w.id),[1])
    assert.deepEqual(groups.get('48,6').map(w => w.id),[12])
  }
}
assert.deepEqual(actual,table.map(numbers))
console.log(actual)

const values = [-16,-8,-0.5,0,4,7.5,8,16,24]
let sufficient = 0
for (let mask=1; mask<2**values.length; mask++) {
  const D = values.filter((_,k) => (mask >> k) & 1)
  compare(classes[1],D)
  const {groups,pairs} = compare(classes[0],D)
  if (pairs[2].size) continue
  sufficient++
  for (const group of groups.values()) for (const {z,P,answer} of group) {
    const valid = [1,2,3].filter(t => D.includes(z-4*P-8*t))
    assert.deepEqual(valid.map(t => [P,t,t].join(',')),[answer])
  }
}
assert.equal(sufficient,77)
JS
~~~

## 3.06. Законы и тройки по одной истории

28.12.2026 · [Доказательство](FOUNDATIONS.md#306-что-остаётся-неизвестным-о-законе-при-известных-параметрах-тела) · [Контрмодели](COUNTERMODELS.md#306-одно-тело-при-двух-законах) · [Сравнение с литературой](../NOVELTY_REGISTRY.md#surk-ix--306)

Начинаем с 18 пар [2.05](CONCEPT.md#205-неизвестный-закон-и-пересмотр-вывода). На каждой записи отдельно собираем законы и тройки, убирая повторы. В столбцах троек указаны номера строк 2.04. Прочерк означает, что оба множества пусты.

| $M$ | Законы по $M$ | Тройки по $M$ | Законы по $(M,4)$ | Тройки по $(M,4)$ | Законы по $(M,6)$ | Тройки по $(M,6)$ |
|---:|---|---|---|---|---|---|
| 24 | $L_0,L_1$ | 1 | $L_0,L_1$ | 1 | — | — |
| 28 | $L_1$ | 2 | $L_1$ | 2 | — | — |
| 32 | $L_0,L_1$ | 3, 4, 7 | $L_0,L_1$ | 3, 4 | $L_0,L_1$ | 7 |
| 36 | $L_1$ | 5, 8 | $L_1$ | 5 | $L_1$ | 8 |
| 40 | $L_0,L_1$ | 6, 9, 10 | $L_0,L_1$ | 6 | $L_0,L_1$ | 9, 10 |
| 44 | $L_1$ | 11 | — | — | $L_1$ | 11 |
| 48 | $L_0,L_1$ | 12 | — | — | $L_0,L_1$ | 12 |

Из 14 пар показаний четыре невозможны. Из десяти реализуемых четыре определяют и закон, и тройку, четыре определяют только тройку, две оставляют по два закона и по две тройки. В каждом из последних двух случаев остаются **три** допустимые пары закона и тела. Образец уточняет множество троек при массах 32, 36 и 40. На всех десяти записях множество законов совпадает с полученным по одной массе.

**Основания.** Для фиксированного набора проб в [V-T09](../SURK-V-v1.0/FOUNDATIONS.md#2-основные-результаты) берём миры $(L_i,w)$, наблюдение по $w$ и две целевые функции $L_i$ и $T(w)$. [Критерий единственности на образе](../SURK-V-v1.0/formal/Revision.v#L55) относится ко всем реализуемым записям. В таблице единственность проверяется отдельно для каждой записи. При ложном свидетельстве из контрмодели применены [невозможность возврата пересечением и снятие свидетельства](../SURK-V-v1.0/formal/Revision.v#L33). Включение классов и расчёт по чётности доказаны вручную. Научный статус N0. Для IX выполнен конечный тест, формализация и научная приёмка открыты.

### Сверка законов и троек

Из корня на Node.js 22.23.5. Из строк 2.04 строим пары, фильтруем по показаниям одного тела и сверяем обе проекции с таблицей. Отдельно проверяем состав пар в контрмоделях и пересмотр вывода. Для проверки включения классов перебираем все 4096 подмножеств строк как общие ограничения на тело, включая пустое. Не каждое из них достижимо двумя пробами.

~~~bash
node --input-type=module <<'JS'
import { readFileSync } from 'node:fs'
import assert from 'node:assert/strict'
const table = (file, start, end) => readFileSync('SURK-IX-v1.0/'+file, 'utf8')
  .split(start)[1].split(end)[0].split('\n').filter(line => /^\| \d+ \|/.test(line))
const numbers = s => (s.match(/\d+/g) ?? []).map(Number)
const rows = table('CONCEPT.md','## 2.04.','## 2.05.').map(line => {
  const [id,a,b,c,M,P] = numbers(line)
  assert.deepEqual([M,P,line.includes('| да |')], [4*(a+b+c),a,b === c])
  return {id, M, P, equal:b === c, triple:[a,b,c].join(',')}
})
assert.equal(new Set(rows.map(r => r.triple)).size, 12)
const pairs = rows.flatMap(r => (r.equal ? [0,1] : [1]).map(law => ({law,...r})))
assert.equal(pairs.length, 18)
const unique = values => [...new Set(values)].sort((a,b) => a-b)
const project = xs => [unique(xs.map(x => x.law)), unique(xs.map(x => x.id))]
const select = (base,M,P) => base.filter(x => x.M === M && (P === undefined || x.P === P))
const expected = table('VALIDATION.md','## 3.06.','### Сверка')
  .map(line => line.split('|').slice(1,-1).map(numbers))
const actual = [], counts = {}
for (const M of unique(rows.map(r => r.M))) {
  const mass = project(select(pairs,M))
  assert.deepEqual(mass[0], M/4 % 2 ? [1] : [0,1])
  const row = [[M],...mass]
  for (const P of [4,6]) {
    const xs = select(pairs,M,P)
    const [laws,ids] = project(xs)
    row.push(laws,ids)
    const key = [laws.length,ids.length,xs.length].join(',')
    counts[key] = (counts[key] ?? 0)+1
    if (!xs.length) continue
    assert.deepEqual(laws,mass[0])
    assert.equal(ids.length, M/4-P === 4 ? 2 : 1)
    const narrow = xs.filter(x => x.law === 0)
    if (narrow.length) {
      assert.equal(narrow.length,1)
      assert.equal(ids.length === 1, xs.every(x => x.equal))
    }
  }
  actual.push(row)
}
assert.deepEqual(actual,expected)
assert.deepEqual(counts,{'0,0,0':4,'1,1,1':4,'2,1,2':4,'2,2,3':2})
const labels = xs => xs.map(x => [x.law,x.id])
assert.deepEqual(labels(select(pairs,32,6)),[[0,7],[1,7]])
const restricted = select(pairs.filter(x => x.equal),32,4)
assert.deepEqual(labels(restricted),[[0,3],[1,3]])
assert.deepEqual(labels(select(pairs,32,4)),[[0,3],[1,3],[1,4]])
for (let mask=0; mask<2**rows.length; mask++) {
  const allowed = x => (mask >> (x.id-1)) & 1
  const bodies = rows.filter(allowed)
  const small = bodies.filter(x => x.equal)
  const [laws,ids] = project(pairs.filter(allowed))
  assert.deepEqual(ids,bodies.map(x => x.id))
  assert.deepEqual(laws,small.length ? [0,1] : bodies.length ? [1] : [])
  if (small.length === 1) assert.equal(ids.length === 1,bodies.every(x => x.equal))
}
console.log(counts)
JS
~~~

## 3.07. Выбор пробы по массе

29.12.2026 · [Доказательство](FOUNDATIONS.md#307-выбор-следующей-пробы-по-истории) · [Фиксированная зона](COUNTERMODELS.md#307-почему-одной-фиксированной-зоны-мало) · [Оценка новизны](../NOVELTY_REGISTRY.md#surk-ix--307)

В исходном опыте для цели «закон» достаточно остановиться после массы. Ниже приведены все реализуемые листья **отдельного** дерева с выбором зоны. Прочерк в первых двух столбцах после массы означает остановку без отбора. Остальные столбцы перечисляют номера строк [2.04](CONCEPT.md#204-когда-массы-и-образца-достаточно). Каждое вхождение номера под законом обозначает одну пару из $S_h$.

| $M$ | Зона | Показание | При $L_0$ | При $L_1$ |
|---:|---:|---:|---|---|
| 24 | — | — | 1 | 1 |
| 28 | — | — | — | 2 |
| 32 | 2 | 1 | 7 | 7 |
| 32 | 2 | 2 | 3 | 3 |
| 32 | 2 | 3 | — | 4 |
| 36 | — | — | — | 5, 8 |
| 40 | 3 | 1 | — | 10 |
| 40 | 3 | 2 | 9 | 9 |
| 40 | 3 | 3 | 6 | 6 |
| 44 | — | — | — | 11 |
| 48 | — | — | 12 | 12 |

**Сравнение.** Считаем тела, для которых по записи однозначно определяется закон. По одной массе их 4. С фиксированной зоной 1, 2 или 3 получаем соответственно 4, 5 и 5. С выбором по массе получаем 6. При 36 один лист содержит две пары с одним законом, поэтому число таких тел и число листьев с одним законом различны.

Всего есть $4^7$ правил — после каждой из семи масс остановиться или выбрать одну из трёх зон. Из них 1024 выделяют закон на шести телах. Действия при 32 и 40 у них совпадают, при остальных пяти массах произвольны. Ровно одно из этих правил берёт образец только при двух массах. Это дерево 3.07. Доказательство предела для произвольных продолжений истории и точного сброса ручное. Научный статус N0. Утверждения IX в Rocq не проверялись.

### Сверка дерева и перебор правил

Из корня на Node.js 22.23.5. Правило получает только $M$. Для всех 18 пар воспроизводим путь до остановки. Сверяем состав листьев, сопоставляем решение с полным знанием тела и проверяем свидетелей для каждой фиксированной зоны.

~~~bash
node --input-type=module <<'JS'
import { readFileSync } from 'node:fs'
import assert from 'node:assert/strict'
const numbers = s => (s.match(/\d+/g) ?? []).map(Number)
const table = (file, start, end) => readFileSync('SURK-IX-v1.0/'+file+'.md','utf8')
  .split(start)[1].split(end)[0].split('\n').filter(s => /^\| \d+ \|/.test(s))
const rows = table('CONCEPT','## 2.04.','## 2.05.').map(line => {
  const [id,a,b,c,M] = numbers(line)
  return {id,M,p:[null,a,b,c],equal:b === c}
})
const pairs = rows.flatMap(r => (r.equal ? [0,1] : [1]).map(law => ({...r,law})))
assert.equal(pairs.length,18)
const masses = [...new Set(rows.map(r => r.M))].sort((a,b) => a-b)
assert.deepEqual(masses,[24,28,32,36,40,44,48])
const choose = M => M === 32 ? 2 : M === 40 ? 3 : 0
const leaves = new Map()
for (const x of pairs) {
  const j = choose(x.M)
  const path = [[x.M],j ? [j] : [],j ? [x.p[j]] : []]
  const key = JSON.stringify(path)
  if (!leaves.has(key)) leaves.set(key,[...path,[],[]])
  leaves.get(key)[3+x.law].push(x.id)
}
const expected = table('VALIDATION','## 3.07.','### Сверка')
  .map(line => line.split('|').slice(1,-1).map(numbers))
const actual = [...leaves.values()].sort((a,b) => a[0][0]-b[0][0] || (a[2][0] ?? 0)-(b[2][0] ?? 0))
assert.deepEqual(actual,expected)
for (const [, , ,small,large] of actual) {
  for (const id of large) assert.equal(small.length > 0,rows[id-1].equal)
}
for (const [j,i,k,M,y] of [[1,3,4,32,4],[2,6,10,40,3],[3,7,4,32,1]]) {
  const a = rows[i-1], b = rows[k-1]
  assert.deepEqual([a.equal,b.equal,a.M,b.M,a.p[j],b.p[j]],[true,false,M,M,y,y])
}
const score = policy => rows.filter(x => {
  const j = policy(x.M)
  return !rows.some(w => w.equal && w.M === x.M && w.p[j] === x.p[j])
}).length
assert.deepEqual([0,1,2,3].map(j => score(() => j)),[4,4,5,5])
assert.equal(score(choose),6)
const counts = {}, shortest = []
for (let n=0; n<4**masses.length; n++) {
  const rule = masses.map((_,i) => Math.floor(n/4**i)%4)
  const policy = M => rule[masses.indexOf(M)]
  const k = score(policy)
  counts[k] = (counts[k] ?? 0)+1
  assert.equal(k === 6,policy(32) === 2 && policy(40) === 3)
  if (k === 6 && rule.filter(Boolean).length <= 2) shortest.push(rule)
}
assert.deepEqual(counts,{4:9216,5:6144,6:1024})
assert.deepEqual(shortest,[masses.map(choose)])
console.log(leaves.size,counts,shortest)
JS
~~~

## 3.08. Сверка прогнозов с отложенными показаниями

29.12.2026 · [Правило и прогнозы](FOUNDATIONS.md#308-проверка-по-отложенному-показанию) · [Контрмодели](COUNTERMODELS.md#308-подтверждение-и-опровержение-при-одной-массе) · [Оценка новизны](../NOVELTY_REGISTRY.md#surk-ix--308)

Прогнозы для девяти опытов зафиксированы до запуска сверки в [§ 3.08 снимка ff7c358](https://github.com/sidrlab/lsm-research/blob/ff7c358f99236108660cf500aae86c27f2d9016d/SURK-IX-v1.0/FOUNDATIONS.md#308-проверка-по-отложенному-показанию). Отложено показание **конкретного** тела. Возможные тройки известны при составлении прогноза. Это проверка на конечной модели, независимых физических измерений здесь нет.

Считаем записи $(M,j,y)$ по одному разу. Для первой зоны проверяем оба значения из $\{4,6\}$ при каждой массе, для двух выбранных ветвей — все значения из $\{1,2,3\}$. В третьем столбце единственный закон известен уже по массе. В четвёртом именно образец исключает $L_0$.

| Опыт | Остались оба | Только $L_1$ уже по массе | Только $L_1$ благодаря образцу | Отказ |
|---|---:|---:|---:|---:|
| $P_1$, семь масс | 6 | 4 | 0 | 4 |
| $P_2$ при 32 и $P_3$ при 40 | 4 | 0 | 2 | 0 |

При проверке по парам закона и тела получаем 18 прогонов для первой зоны и ещё 10 для двух выбранных ветвей. Фактический закон сохранился во всех 28 прогонах. Четыре невозможные записи из 2.06 проверены отдельно. Статус N0. Следствие из определения $S_h$ доказано вручную. Формализация и научная приёмка IX открыты.

### Сверка отложенных показаний

Из корня на Node.js 22.23.5. Читаем опубликованные прогнозы, строим тела прямо из диапазонов 2.04. Сначала по массе и протоколу выбираем зону, проверяемую гипотезу и оба прогноза. Затем раскрываем показание. Для проверки полноты сравниваем список законов с прямым отбором по двум показаниям, включая невозможные сочетания.

~~~bash
node --input-type=module <<'JS'
import { readFileSync } from 'node:fs'
import assert from 'node:assert/strict'
const section = readFileSync('SURK-IX-v1.0/FOUNDATIONS.md','utf8')
  .split('## 3.08.')[1].split('**Правило проверки.**')[0]
const forecasts = new Map()
for (const line of section.split('\n').filter(s => /^\| \d+ \|/.test(s))) {
  const [[M],[j],R0,R1] = line.split('|').slice(1,-1)
    .map(s => (s.match(/\d+/g) ?? []).map(Number))
  const key = [M,j].join()
  assert(!forecasts.has(key))
  forecasts.set(key,[R0,R1])
}
assert.equal(forecasts.size,9)
const pairs = []
for (const a of [4,6]) for (let b=1; b<=3; b++) for (let c=1; c<=b; c++) {
  for (const law of [0,1]) {
    if (law === 0 && b !== c) continue
    pairs.push({law,M:4*(a+b+c),p:[a,b,c]})
  }
}
assert.equal(pairs.length,18)
const prepare = (M,mode) => {
  const j = mode === 'first' ? 1 : M === 32 ? 2 : M === 40 ? 3 : 0
  if (!j) return null
  const R = forecasts.get([M,j].join())
  const prior = pairs.filter(x => x.M === M)
  const test = prior.some(x => x.law === 0) ? 0 : 1
  for (const i of [0,1]) {
    const possible = prior.filter(x => x.law === i).map(x => x.p[j-1])
    assert.deepEqual(R[i],[...new Set(possible)].sort((a,b) => a-b))
  }
  assert(R[test].length > 0)
  return {j,test,after:y => [0,1].filter(i => R[i].includes(y))}
}
for (const mode of ['first','choice']) {
  const counts = [0,0,0,0], refused = [], excluded = []
  let runs = 0
  for (const M of [24,28,32,36,40,44,48]) {
    const plan = prepare(M,mode)
    if (!plan) continue
    const {j,test,after} = plan
    for (const y of (j === 1 ? [4,6] : [1,2,3])) {
      const laws = after(y)
      const direct = pairs.filter(x => x.M === M && x.p[j-1] === y)
      assert.deepEqual(laws,[0,1].filter(i => direct.some(x => x.law === i)))
      if (laws.length === 2) counts[0]++
      else if (!laws.length) { counts[3]++; refused.push([M,j,y]) }
      else {
        assert.deepEqual(laws,[1])
        if (test === 1) counts[1]++
        else { counts[2]++; excluded.push([M,j,y]) }
      }
    }
    for (const x of pairs.filter(x => x.M === M)) {
      const y = x.p[j-1]
      assert(after(y).includes(x.law))
      runs++
    }
  }
  const first = mode === 'first'
  assert.deepEqual([counts,runs],first ? [[6,4,0,4],18] : [[4,0,2,0],10])
  assert.deepEqual(refused,first ? [[24,1,6],[28,1,6],[44,1,4],[48,1,4]] : [])
  assert.deepEqual(excluded,first ? [] : [[32,2,3],[40,3,1]])
  console.log(mode,counts,runs)
}
JS
~~~

## 3.09. Восстановление списков

30.12.2026 · [Правило 3.09](FOUNDATIONS.md#309-правило-и-остаточные-данные) проверено на всех семи массах. В таблице указаны номера строк для удобства сверки. Сравниваем сами тройки, включая порядок и число повторений.

| $M$ | $k$ | $z$ | До образца | При $P=4$ | При $P=6$ |
|---|---|---|---|---|---|
| 24 | 2 | 4 | 1 | 1 | — |
| 28 | 3 | 4 | 2 | 2 | — |
| 32 | 4 | 4 | 3, 4, 7 | 3, 4 | 7 |
| 36 | 5 | 4 | 5, 8 | 5 | 8 |
| 40 | 6 | 4 | 6, 9, 10 | 6 | 9, 10 |
| 44 | 5 | 6 | 11 | — | 11 |
| 48 | 6 | 6 | 12 | — | 12 |

Десять реализуемых пар дали восемь одиночных ответов и два списка по две тройки. Отдельно проверены отказы для $(24,6),(28,6),(44,4),(48,4)$. Если стереть $z$, совпадут записи масс 36 и 44, а также 40 и 48. В обеих парах [общая проба 6](COUNTERMODELS.md#309-одно-правило-при-двух-массах) требует разных ответов. Научный статус N0. Доказательство ручное, оценка расходов открыта.

### Сверка с исходными тройками

Из корня на Node.js 22.23.5. Команда перебора получает только $k,z,H$. Таблица 2.04 служит независимым эталоном. Для каждой массы дополнительно сверяем параметры и номера строк из таблицы выше.

~~~bash
node --input-type=module <<'JS'
import { readFileSync } from 'node:fs'
import assert from 'node:assert/strict'
const table = (file,start,end) => readFileSync('SURK-IX-v1.0/'+file+'.md','utf8')
  .split(start)[1].split(end)[0].split('\n').filter(s => /^\| \d+ \|/.test(s))
const numbers = s => (s.match(/\d+/g) ?? []).map(Number)
const rows = table('CONCEPT','## 2.04.','## 2.05.').map((line,i) => {
  const [id,a,b,c,M,P] = numbers(line)
  assert.deepEqual([id,M,P],[i+1,4*(a+b+c),a])
  return {id,M,P,t:[a,b,c]}
})
assert.equal(rows.length,12)
const prepare = M => {
  const z = M/4 <= 10 ? 4 : 6
  return {k:M/4-z,z}
}
function run({k,z},H) {
  const out = []
  for (const a of [4,6]) {
    if (a < z || !H.includes(a)) continue
    for (let b=1; b<=3; b++) {
      const c = k-(a-z)-b
      if (1 <= c && c <= b) out.push([a,b,c])
    }
  }
  return out
}
const masses = [24,28,32,36,40,44,48]
const published = table('VALIDATION','## 3.09.','### Сверка')
  .map(line => line.split('|').slice(1,-1).map(numbers))
const computed = [], sizes = [], refused = [], collisions = []
for (const M of masses) {
  const record = prepare(M)
  const {k,z} = record
  const check = H => {
    const direct = rows.filter(x => x.M === M && H.includes(x.P))
    assert.deepEqual(run(record,H),direct.map(x => x.t))
    return direct.map(x => x.id)
  }
  const first = check([4,6])
  assert.equal(z,rows[first[0]-1].P)
  assert.equal(4*(k+z),M)
  const second = [4,6].map(P => {
    const ids = check([P])
    if (ids.length) sizes.push(ids.length)
    else refused.push([M,P])
    return ids
  })
  computed.push([[M],[k],[z],first,...second])
  for (const N of masses) if (M < N && k === prepare(N).k) {
    const left = run(record,[6]), right = run(prepare(N),[6])
    assert(left.length && right.length)
    assert.notDeepEqual(left,right)
    collisions.push([M,N])
  }
}
assert.deepEqual(computed,published)
assert.deepEqual(sizes.sort(),[1,1,1,1,1,1,1,1,2,2])
assert.deepEqual(refused,[[24,6],[28,6],[44,4],[48,4]])
assert.deepEqual(collisions,[[36,44],[40,48]])
console.log(computed.length,sizes.length,refused,collisions)
JS
~~~

## 3.10. Сохранение ответа при продолжении

30.12.2026 · В [2.06](CONCEPT.md#206-сравнение-представлений-при-ограниченной-памяти) проверены все четыре подмножества показаний первой зоны для каждой массы. Сравниваем прямой отбор по столбцу $P$ с отбором по первой координате восстановленных троек. Все 28 сравнений совпали, включая пустое ограничение.

**Отдельное продолжение 3.10.** В десяти непустых ячейках двух последних столбцов таблицы 3.09 проверены оба сообщения $Q$. По исходному столбцу принадлежности к $W_0$ получены 12 одиночных ответов и восемь отказов. При $(32,4)$ сообщение выбирает между строками 3 и 4, при $(40,6)$ между 9 и 10. При четырёх невозможных парах опыт прекращается до сообщения.

Для каждой массы проверено, может ли одно сообщение после разных реализуемых показаний образца потребовать разных ответов. [Все три совпадения](COUNTERMODELS.md#310-потеря-уже-полученного-показания) воспроизведены. Довод [3.10](FOUNDATIONS.md#310-что-сохранить-до-будущего-наблюдения) ручной, статус N0. В Rocq проверены общие [V-T07 и V-T08](../SURK-V-v1.0/formal/Epistemic.v#L72). Формализация и приёмка IX открыты.

### Сверка продолжений

Из корня на Node.js 22.23.5. Используем записи из проверенной таблицы 3.09. Независимо строим строки по диапазонам плотностей в порядке 2.04. Для получения последнего ответа передаём запись с сохранённым выбором только там, где он нужен. Предыдущие ответы в эту функцию не поступают.

~~~bash
node --input-type=module <<'JS'
import { readFileSync } from 'node:fs'
import assert from 'node:assert/strict'
const table = (file,start,end) => readFileSync('SURK-IX-v1.0/'+file+'.md','utf8')
  .split(start)[1].split(end)[0].split('\n').filter(s => /^\| \d+ \|/.test(s))
const numbers = s => (s.match(/\d+/g) ?? []).map(Number)
const rows = table('CONCEPT','## 2.04.','## 2.05.').map(line => {
  const [id,a,b,c,M,P] = numbers(line)
  const Q = Number(line.includes('| да |'))
  assert.equal(Q,Number(b === c))
  return {id,M,P,Q,t:[a,b,c]}
})
const records = table('VALIDATION','## 3.09.','### Сверка').map(numbers)
assert.deepEqual(records.map(r => r[0]),[24,28,32,36,40,44,48])
function enumerate({k,z}) {
  const ts = []
  for (const a of [4,6]) for (let b=1; b<=3; b++) for (let c=1; c<=b; c++) {
    if (a >= z && b+c === k-(a-z)) ts.push([a,b,c])
  }
  return ts
}
function remember({k,z},P) {
  return z === 4 && k >= 4 ? {k,z,P} : {k,z}
}
function resume(record,Q) {
  const p = record.P ?? record.z
  return enumerate(record).filter(([a,b,c]) => a === p && Number(b === c) === Q)
}
let tests = 0, histories = 0, single = 0, refused = 0
const witnesses = []
for (const [M,k,z] of records) {
  const base = rows.filter(x => x.M === M)
  const record = {k,z}
  for (const H of [[],[4],[6],[4,6]]) {
    const expected = base.filter(x => H.includes(x.P)).map(x => x.t)
    assert.deepEqual(enumerate(record).filter(t => H.includes(t[0])),expected)
    tests++
  }
  for (const P of [4,6]) {
    const possible = base.filter(x => x.P === P)
    if (!possible.length) continue
    histories++
    const next = remember(record,P)
    assert.equal('P' in next,new Set(base.map(x => x.P)).size === 2)
    for (const Q of [0,1]) {
      const direct = possible.filter(x => x.Q === Q).map(x => x.t)
      assert.deepEqual(resume(next,Q),direct)
      if (direct.length) { assert.equal(direct.length,1); single++ }
      else refused++
    }
  }
  for (const Q of [0,1]) {
    const ids = P => base.filter(x => x.P === P && x.Q === Q).map(x => x.id)
    const left = ids(4), right = ids(6)
    if (!left.length || !right.length) continue
    assert.notDeepEqual(left,right)
    witnesses.push([M,Q,...left,...right])
  }
}
assert.deepEqual([tests,histories,single,refused],[28,10,12,8])
assert.deepEqual(witnesses,[[32,1,3,7],[36,0,5,8],[40,1,6,9]])
assert.deepEqual(witnesses,table('COUNTERMODELS','## 3.10.','При массе 32').map(numbers))
console.log(tests,histories,single,refused,witnesses)
JS
~~~
