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

## 3.11. Сверка расходов

30.12.2026 · [Расчёт 3.11](FOUNDATIONS.md#311-цена-списка-и-правила) · [Контрпример](COUNTERMODELS.md#311-короткая-запись-и-время-выдачи) · [Сопоставление с литературой](../NOVELTY_REGISTRY.md#surk-ix--311)

В таблицах $n,w$ — длины ответов в тройках, $u$ — число битовых чтений из долгой памяти, $t$ — такты за весь опыт. Пики активной и долгой памяти одинаковы на всех входах каждой программы, соответственно 110 и 656 бит для списка, 97 и 784 для правила. Записей в долгую память нет.

**Десять реализуемых пар.** На каждом входе обе программы выдали в точности два требуемых списка, включая порядок и завершители. Формулы числа команд совпали с исполнением по всем трём стадиям.

| $M$ | $P$ | $n$ | $w$ | $u_L$ | $t_L$ | $u_R$ | $t_R$ |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 24 | 4 | 1 | 1 | 1792 | 1922 | 1872 | 2013 |
| 28 | 4 | 1 | 1 | 1792 | 1922 | 1856 | 1996 |
| 32 | 4 | 3 | 2 | 2320 | 2498 | 2032 | 2198 |
| 32 | 6 | 3 | 1 | 2304 | 2476 | 1968 | 2125 |
| 36 | 4 | 2 | 1 | 2048 | 2199 | 1936 | 2086 |
| 36 | 6 | 2 | 1 | 2048 | 2199 | 1920 | 2069 |
| 40 | 4 | 3 | 1 | 2304 | 2476 | 2000 | 2159 |
| 40 | 6 | 3 | 2 | 2320 | 2498 | 2048 | 2215 |
| 44 | 6 | 1 | 1 | 1792 | 1922 | 1488 | 1605 |
| 48 | 6 | 1 | 1 | 1792 | 1922 | 1488 | 1605 |

**Четыре отказа.** Первый ответ сохраняется, во втором выходит только нулевое слово. Эти строки не участвуют в сравнении максимумов и окупаемости.

| $M$ | $P$ | $n$ | $w$ | $u_L$ | $t_L$ | $u_R$ | $t_R$ |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 24 | 6 | 1 | 0 | 1776 | 1900 | 1840 | 1974 |
| 28 | 6 | 1 | 0 | 1776 | 1900 | 1808 | 1940 |
| 44 | 4 | 1 | 0 | 1776 | 1900 | 1136 | 1226 |
| 48 | 4 | 1 | 0 | 1776 | 1900 | 1136 | 1226 |

### Программы и воспроизведение

Номер операции — позиция в `ops` от нуля. В слове `op,x,y,d` поля идут от старших битов к младшим. В тексте программ опускаем неиспользуемые поля, в коде они нулевые. Регистры нумеруем от 0 до 7, работаем с беззнаковыми байтами по модулю 256.

- `SET x d` и `INC x d` присваивают и прибавляют константу. `SUB x y` вычитает из регистра $x$ содержимое $y$. `SHR x y d` записывает в $x$ результат сдвига $y$ вправо на $d$.
- `GET x y d` читает в $x$ поле из $d$ бит записи с позиции, указанной в $y$. `PUT x y d` переносит туда младшие $d$ бит из $x$. `LOAD x y` читает в $x$ байт таблицы по индексу из $y$.
- `EQ`, `NE` и `LT` сравнивают регистры $x,y$ и при выполнении условия переходят на команду $d$. По умолчанию исполняется следующая команда.
- `IN x d` принимает $d$ бит в $x$, `OUT x d` выдаёт младшие $d$ бит $x$, начиная со старшего из них. `RESET d` обнуляет регистры, включая команду и счётчик тактов, и передаёт управление на $d$. На границе `ask` программа ждёт запроса. В опыте поступает один запрос после первого ответа.

Из корня на Node.js 22.23.5. Программы собираем в 16-битные слова до выбора входа. Модель считает такты по исполненным инструкциям и длинам передач. Трасса и прямой отбор по 2.04 доступны только проверяющей стороне. Контрольные значения берём из таблиц рукописи. Научный статус N0. Обоснование ручное с конечной проверкой, в Rocq для IX утверждений нет.

~~~bash
node --input-type=module <<'JS'
import assert from 'node:assert/strict'
import { readFileSync } from 'node:fs'
const ops = 'SET INC SUB SHR GET PUT LOAD EQ NE LT IN OUT RESET'.split(' ')
function assemble(source) {
  const labels = new Map(), lines = []
  for (const line of source.trim().split('\n')) {
    const parts = line.trim().split(/\s+/)
    if (parts[0].endsWith(':')) labels.set(parts.shift().slice(0,-1),lines.length)
    lines.push(parts)
  }
  assert(lines.length <= 64)
  return lines.map(([op,...args]) => {
    const code = ops.indexOf(op)
    const [x,y,d] = (op === 'RESET' ? [0,0,...args] :
      ['SUB','LOAD'].includes(op) ? [...args,0] :
      args.length === 2 ? [args[0],0,args[1]] : args).map(s => labels.get(s) ?? Number(s))
    assert(code >= 0 && x >= 0 && x < 8 && y >= 0 && y < 8 && d >= 0 && d < 64)
    return code<<12 | x<<9 | y<<6 | d
  })
}
const dispatch = tag => `RESET first
first: SET 0 2
EQ 0 0 start
ask: IN 0 1
start: GET 2 1 2
SET 3 ` + tag + `
NE 2 3 end`
const finish = `end: SET 1 0
OUT 1 5
RESET ask`
const L = assemble(`IN 0 3
SET 1 4
SET 2 12
scan: LOAD 3 4
SHR 5 3 5
NE 5 0 next
PUT 3 1 5
INC 1 5
INC 6 1
next: INC 4 1
LT 4 2 scan
SET 1 2
PUT 6 1 2
` + dispatch(0) + `
SET 1 2
GET 2 1 2
SET 1 4
SET 3 2
loop: GET 4 1 5
EQ 0 3 emit
SHR 5 4 4
NE 5 0 skip
emit: OUT 4 5
skip: INC 1 5
INC 6 1
LT 6 2 loop
` + finish)
const R = assemble(`IN 0 3
SET 2 1
PUT 2 1 2
SET 3 5
LT 0 3 small
SET 1 5
PUT 2 1 1
EQ 0 0 save
small: INC 0 2
save: SET 1 2
PUT 0 1 3
` + dispatch(1) + `
SET 1 2
GET 2 1 3
SET 1 5
GET 3 1 1
SET 1 0
SET 4 2
SET 7 4
outer: EQ 0 4 use
NE 3 0 next
use: SET 5 1
inner: SHR 6 2 0
SUB 6 5
EQ 6 1 skip
LT 5 6 skip
OUT 3 1
OUT 5 2
OUT 6 2
skip: INC 5 1
LT 5 7 inner
next: INC 3 1
SUB 2 4
LT 3 4 outer
` + finish)

const read = file => readFileSync('SURK-IX-v1.0/'+file+'.md','utf8')
const numbers = line => (line.match(/\d+/g) ?? []).map(Number)
const rows = section => section.split('\n').filter(s => /^\| \d+ \|/.test(s)).map(numbers)
const bodies = rows(read('CONCEPT').split('## 2.04.')[1].split('## 2.05.')[0])
assert.equal(bodies.length,12)
const table = bodies.map(([,a,b,c,M]) => (M/4-6)*32 + (a-4)*8 + 4*b+c)
const bits = (x,d) => x.toString(2).padStart(d,'0').slice(-d)
const encode = ts => ts.map(([,a,b,c]) => bits((a-4)/2,1)+bits(b,2)+bits(c,2)).join('')+'00000'

function run(code,size,m,p) {
  const r = new Uint8Array(8), phases = []
  let pc = 0, S = 0, used = 0, u = 0, t = 0
  for (const input of [[m,3],null,[p,1]]) {
    let count = 0, out = '', taken = false
    const start = t
    for (;;) {
      assert(pc < code.length && t < 9000)
      const word = code[pc++], op = ops[word>>12], x = word>>9&7, y = word>>6&7, d = word&63
      const pos = r[y]
      count++
      u += 16
      t += 17
      if (op === 'RESET') {
        r.fill(0)
        pc = d
        break
      }
      if (op === 'GET' || op === 'PUT') {
        assert(d > 0 && d <= 8 && pos+d <= size)
        used = Math.max(used,pos+d)
      }
      switch (op) {
        case 'SET': r[x] = d; break
        case 'INC': r[x] += d; break
        case 'SUB': r[x] -= r[y]; break
        case 'SHR': r[x] = r[y] >> d; break
        case 'GET': r[x] = S>>pos & (2**d-1); break
        case 'PUT': {
          const mask = 2**d-1
          S = (S & ~(mask<<pos)) | ((r[x]&mask)<<pos)
          break
        }
        case 'LOAD':
          assert(pos < table.length)
          r[x] = table[pos]
          u += 8
          t += 8
          break
        case 'EQ': if (r[x] === r[y]) pc = d; break
        case 'NE': if (r[x] !== r[y]) pc = d; break
        case 'LT': if (r[x] < r[y]) pc = d; break
        case 'IN':
          assert(input && !taken && input[1] === d)
          taken = true
          r[x] = input[0]
          t += d
          break
        case 'OUT': out += bits(r[x],d); t += d; break
        default: assert.fail(op)
      }
    }
    assert.equal(taken,!!input)
    phases.push({S,pc,count,out,time:t-start})
  }
  assert.equal(phases[1].pc,phases[2].pc)
  const a = 8*r.length+6+16+5+size, d = 8*table.length+16*code.length
  assert(a <= 110 && d <= 1120 && u <= 8192 && t <= 9000)
  return {phases,u,t,used,cost:[size,a,code.length,d,u,0,...phases.map(f=>f.time),t]}
}

const theory = read('FOUNDATIONS').split('## 3.11.')[1]
const [possible,impossible] = read('VALIDATION').split('## 3.11.')[1]
  .split('### Программы')[0].split('**Четыре отказа.**').map(rows)
const yes = [], no = [], thresholds = [], maxima = [[],[]]
for (let M=24; M<=48; M+=4) {
  const m = M/4-6, first = bodies.filter(row => row[4] === M), n = first.length
  const z = first[0][1], j = (z-4)/2, k = M/4-z, g = 2-j
  const list = first.reduce((v,[,a,b,c],i) => v + ((a-4)*8+4*b+c)*2**(4+5*i),4*n)
  const rule = 1+4*k+32*j
  const zero = s => Number(1 <= s && s <= 3)
  const e1 = zero(k)+(1-j)*zero(k-2)
  const gaps = []
  let F
  for (const P of [4,6]) {
    const p = (P-4)/2, q = Number(p>=j), e2 = q*zero(k-2*(p-j))
    const second = first.filter(row => row[5] === P), w = second.length
    const l = run(L,19,m,p), r = run(R,6,m,p)
    for (const [i,result] of [l,r].entries()) {
      const {phases,cost,u,t} = result
      const counts = i ? [9+2*j,15+23*g-e1+3*n,14+5*g+19*q-e2+3*w] :
                         [66+3*n,12+6*n,11+7*n+w]
      assert.deepEqual(phases.map(f=>f.count),counts)
      assert.equal(result.used,i ? 6 : 4+5*n)
      assert(phases.every(f=>f.S === (i ? rule : list)))
      assert.deepEqual(phases.map(f=>f.out),['',encode(first),encode(second)])
      const N = counts.reduce((a,b)=>a+b)
      assert.deepEqual([u,t],[16*N+(i?0:96),u+N+4+5*(n+w+2)])
      if (w) maxima[i] = cost.map((v,k) => Math.max(v,maxima[i][k] ?? 0))
    }
    const group = w ? yes : no
    group.push([M,P,n,w,l.u,l.t,r.u,r.t])
    if (!w) continue
    const B = r.phases[2].time-l.phases[2].time
    F ??= l.t-r.t+B
    assert(F > 0 && B > 0 && F-B === l.t-r.t)
    gaps.push(B)
  }
  const h = Math.ceil(F/Math.min(...gaps))
  assert((h-1)*Math.max(...gaps) < F && F < h*Math.min(...gaps))
  thresholds.push([M,F,...gaps,h])
}
assert.deepEqual([yes.length,no.length],[10,4])
assert.deepEqual([yes,no],[possible,impossible])
assert.deepEqual(thresholds,rows(theory))
const costs = theory.split('| Расход за опыт')[1].split('\n\n')[0].split('\n').slice(2)
assert.deepEqual(maxima,[0,1].map(i => costs.map(line=>numbers(line).slice(-2)[i])))
assert.equal(yes.filter(row=>row[7]<row[5]).length,8)
console.log(yes.length,no.length,maxima,thresholds)
JS
~~~

## 3.12. Проверка пересчёта

30.12.2026 · [Доказательство](FOUNDATIONS.md#312-пересчёт-по-сохранённой-массе) · [Контрпример](COUNTERMODELS.md#312-когда-список-не-помещается) · [Новизна](../NOVELTY_REGISTRY.md#surk-ix--312)

Проверяем на машине 3.11 общий предел $B_R=(97,784,2048,0,2215)$. До и после пробы указаны номера строк [2.04](CONCEPT.md#204-когда-массы-и-образца-достаточно). Программы выдают сами тройки. У $F$ на каждом входе заняты 96 бит активного поля и 672 бита долгой памяти, $v=0$. В последних столбцах приведены чтения и такты за весь опыт.

**Десять реализуемых пар.** Порядок и биты обоих ответов совпали с прямым отбором. Больше всего чтений и тактов потребовала пара $(40,6)$.

| $M$ | $P$ | До пробы | После пробы | $u_F$ | $t_F$ |
|---:|---:|---|---|---:|---:|
| 24 | 4 | 1 | 1 | 1744 | 1877 |
| 28 | 4 | 2 | 2 | 1728 | 1860 |
| 32 | 4 | 3, 4, 7 | 3, 4 | 1904 | 2062 |
| 32 | 6 | 3, 4, 7 | 7 | 1840 | 1989 |
| 36 | 4 | 5, 8 | 5 | 1808 | 1950 |
| 36 | 6 | 5, 8 | 8 | 1792 | 1933 |
| 40 | 4 | 6, 9, 10 | 6 | 1872 | 2023 |
| 40 | 6 | 6, 9, 10 | 9, 10 | 1920 | 2079 |
| 44 | 6 | 11 | 11 | 1360 | 1469 |
| 48 | 6 | 12 | 12 | 1360 | 1469 |

**Четыре отказа.** Первый ответ сохранён. Во втором выдано одно слово `00000`. В максимумы эти входы не входят.

| $M$ | $P$ | До пробы | После пробы | $u_F$ | $t_F$ |
|---:|---:|---|---|---:|---:|
| 24 | 6 | 1 | отказ | 1712 | 1838 |
| 28 | 6 | 2 | отказ | 1680 | 1804 |
| 44 | 4 | 11 | отказ | 1008 | 1090 |
| 48 | 4 | 12 | отказ | 1008 | 1090 |

### Программа и воспроизведение

Из корня на Node.js 22.23.5. Берём из [3.11](#311-сверка-расходов) сборщик, программы, таблицу, кодирование и исполнителя вплоть до конца `run`. Проверяем $S$ при каждом сбросе, выходные слова, разницу по стадиям и все пять ограничений. По десяти входам отдельно сравниваем максимумы. Статус N0, ручной довод с конечной проверкой. В Rocq для IX утверждений нет.

~~~bash
{
awk '/^## 3\.11\./ {section=1}
     section && /^import assert / {js=1}
     js && /^const theory =/ {exit}
     js {print}' SURK-IX-v1.0/VALIDATION.md
cat <<'JS'
const F = assemble(`IN 0 3
SET 1 2
PUT 1 2 2
PUT 0 1 3
RESET first
first: SET 0 2
EQ 0 0 start
ask: IN 0 1
start: GET 2 1 2
SET 4 2
NE 2 4 end
GET 2 4 3
SET 5 5
LT 2 5 small
SET 3 1
EQ 0 0 ready
small: INC 2 2
ready: SET 7 4
outer: EQ 0 4 use
NE 3 0 next
use: SET 5 1
inner: SHR 6 2 0
SUB 6 5
EQ 6 1 skip
LT 5 6 skip
OUT 3 1
OUT 5 2
OUT 6 2
skip: INC 5 1
LT 5 7 inner
next: INC 3 1
SUB 2 4
LT 3 4 outer
` + finish)

assert.deepEqual([F.length,R.length],[36,43])
const B = [97,784,2048,0,2215]
const fits = cost => cost.every((x,i) => x <= B[i])
const budget = ({cost,u,t}) => [cost[1],cost[3],u,cost[5],t]
const peak = runs => B.map((_,i) => Math.max(...runs.map(row => row[i])))
const ids = list => list.map(row => row[0])
const yes = [], no = [], oldCosts = [], ruleCosts = []
for (let m=0; m<7; m++) for (const p of [0,1]) {
  const M = 4*(m+6), P = 4+2*p
  const first = bodies.filter(row => row[4] === M)
  const second = first.filter(row => row[5] === P)
  const expected = ['',encode(first),encode(second)]
  const f = run(F,5,m,p), r = run(R,6,m,p)
  assert.equal(f.used,5)
  assert(f.phases.every(step => step.S === 2+4*m))
  assert.deepEqual(f.phases.map(step => step.pc),[5,7,7])
  for (const result of [f,r]) {
    assert.deepEqual(result.phases.map(step => step.out),expected)
    assert(fits(budget(result)))
  }
  const j = Number(m >= 5)
  assert.equal(f.phases[0].count,5)
  assert.deepEqual(r.phases.map((step,i) => step.count-f.phases[i].count),
                   [4+2*j,2-j,2-j])
  assert.deepEqual([r.u-f.u,r.t-f.t],[128,136])
  const N = f.phases.reduce((sum,step) => sum+step.count,0)
  assert.deepEqual([f.u,f.t],[16*N,17*N+4+expected.join('').length])
  const record = [[M],[P],ids(first),ids(second),[f.u],[f.t]]
  if (!second.length) {
    assert.equal(f.phases[2].out,'00000')
    no.push(record)
    continue
  }
  yes.push(record)
  oldCosts.push(budget(f))
  ruleCosts.push(budget(r))
}
assert.deepEqual([yes.length,no.length],[10,4])
const published = read('VALIDATION').split('## 3.12.')[1].split('### Программа')[0]
  .split('**Четыре отказа.**').map(part => part.split('\n')
    .filter(line => /^\| \d+ \|/.test(line))
    .map(line => line.split('|').slice(1,-1).map(numbers)))
assert.deepEqual([yes,no],published)
assert.deepEqual(peak(ruleCosts),B)
assert.deepEqual(peak(oldCosts),[96,672,1920,0,2079])
console.log(yes.length,no.length,peak(oldCosts),peak(ruleCosts))
JS
} | node --input-type=module
~~~

## 3.13. Сверка без доступа к записи

30.12.2026 · [Доказательство и итог группы Д](FOUNDATIONS.md#313-потеря-доступа-к-записи-между-пробами) · [Примеры](COUNTERMODELS.md#313-один-образец-при-разных-массах) · [Новизна](../NOVELTY_REGISTRY.md#surk-ix--313)

По [таблице 2.04](CONCEPT.md#204-когда-массы-и-образца-достаточно) получаем требуемые списки в порядке строк. В двух последних столбцах даны номера строк второго ответа у двух вариантов программы без доступа к $S$. Вариант А выдаёт $(P,1,1)$, вариант Б всегда выдаёт пустой список. Для каждого варианта проверены оба формата записи. Первый ответ везде совпал с эталоном.

**Десять реализуемых пар.** При фиксированном $P$ вход второй стадии одинаков для всех пяти масс. В эталоне на эти пять случаев приходятся пять разных непустых списков.

| $P$ | $M$ | Первый ответ | Требуется после пробы | А | Б |
|---:|---:|---|---|---|---|
| 4 | 24 | 1 | 1 | 1 | отказ |
| 4 | 28 | 2 | 2 | 1 | отказ |
| 4 | 32 | 3, 4, 7 | 3, 4 | 1 | отказ |
| 4 | 36 | 5, 8 | 5 | 1 | отказ |
| 4 | 40 | 6, 9, 10 | 6 | 1 | отказ |
| 6 | 32 | 3, 4, 7 | 7 | 7 | отказ |
| 6 | 36 | 5, 8 | 8 | 7 | отказ |
| 6 | 40 | 6, 9, 10 | 9, 10 | 7 | отказ |
| 6 | 44 | 11 | 11 | 7 | отказ |
| 6 | 48 | 12 | 12 | 7 | отказ |

**Четыре отказа.** Вариант Б верен во всех четырёх случаях, вариант А ошибается во всех четырёх. Эти пары в оценку по Д не входят.

| $P$ | $M$ | Первый ответ | Требуется после пробы | А | Б |
|---:|---:|---|---|---|---|
| 4 | 44 | 11 | отказ | 1 | отказ |
| 4 | 48 | 12 | отказ | 1 | отказ |
| 6 | 24 | 1 | отказ | 7 | отказ |
| 6 | 28 | 2 | отказ | 7 | отказ |

### Воспроизведение

Максимумы $(a,d,u,v,t)$ за весь опыт на десяти парах для варианта А равны $(96,672,1232,0,1343)$ у $F$ и $(97,784,1328,0,1445)$ у $R$. Для Б соответственно $(96,624,1184,0,1287)$ и $(97,736,1280,0,1389)$.

Из корня на Node.js 22.23.5. Берём из 3.11 и 3.12 тексты программ до сборки. В исполнителе проверяем обнуление регистров при входе на второй запрос и запрещаем обращения к записи с этого момента. Исходные $F,R$ после приёма $p$ пытаются прочесть метку. Остановку на запрещённом чтении проверяем отдельно, её нельзя засчитать за выдачу отказа.

Для вариантов А и Б оставляем построение и первый перебор. Убираем установку режима и проверку фильтра, переносим приём $p$ в конец программы. Оба варианта используют общий завершитель. Проверяем адрес входа, сохранность недоступных битов, порядок и код выхода, включая завершитель, и весь бюджет $B_R$. Статус N0. Довод для произвольной программы ручной. В Rocq для IX утверждений нет.

~~~bash
{
awk '/^## 3\.11\./ {section=1}
     section && /^import assert / {js=1}
     /^const theory =/ {js=0}
     /^const F = assemble/ {js=1}
     /^assert.deepEqual\(\[F.length/ {exit}
     js {
       if (/^const [RF] = assemble/) sub(/assemble/, "")
       if (/^    let count =/) print "    if (phases.length === 2) assert(r.every(x => x === 0))"
       if (/^        used = Math.max/) print "        assert(phases.length < 2, \"S unavailable\")"
       print
     }' SURK-IX-v1.0/VALIDATION.md
cat <<'JS'
function variant(source, emit) {
  const first = source.replace(/first: SET 0 2\nEQ 0 0 start\nask: IN 0 1\nstart:/, 'first:')
    .replace(/outer: EQ 0 4 use\nNE 3 0 next\nuse:/, 'outer:')
  const answer = emit ? 'OUT 0 1\nSET 2 5\nOUT 2 4\n' : ''
  return assemble(first + '\nask: IN 0 1\n' + answer + 'EQ 0 0 end')
}
const B = [97,784,2048,0,2215], yes = [], no = []
const ids = list => list.map(row => row[0])
const published = read('VALIDATION').split('## 3.13.')[1].split('### Воспроизведение')[0]
  .split('**Четыре отказа.**').map(part => part.split('\n')
    .filter(line => /^\| \d+ \|/.test(line))
    .map(line => line.split('|').slice(1,-1).map(numbers)))
for (const P of [4,6]) {
  const targets = new Set()
  for (let M=24; M<=48; M+=4) {
    const first = bodies.filter(row => row[4] === M)
    const second = first.filter(row => row[5] === P)
    const guess = bodies.filter(([,a,b,c]) => a === P && b === 1 && c === 1)
    if (second.length) targets.add(encode(second))
    const group = second.length ? yes : no
    group.push([[P],[M],ids(first),ids(second),ids(guess),[]])
  }
  assert.equal(targets.size,5)
}
assert.deepEqual([yes.length,no.length],[10,4])
assert.deepEqual([yes,no],published)
for (const [source,size] of [[F,5],[R,6]]) {
  const original = assemble(source)
  assert.throws(() => run(original,size,0,0), {message:'S unavailable'})
  for (const emit of [true,false]) {
    const code = variant(source,emit), peak = B.map(() => 0), hits = [0,0]
    const ask = code.length - (emit ? 5 : 2)
    assert.equal(code.length,original.length - (emit ? 0 : 3))
    for (const [[P],[M],before,after,a,b] of [...yes,...no]) {
      const m = M/4-6, p = (P-4)/2, j = Number(m >= 5)
      const record = size === 5 ? 2+4*m : 1+4*(m+2-2*j)+32*j
      const {phases,cost,u,t} = run(code,size,m,p)
      assert(phases.every(step => step.S === record))
      assert.deepEqual(phases.slice(1).map(step => step.pc),[ask,ask])
      const words = ns => encode(ns.map(i => bodies[i-1]))
      assert.deepEqual(phases.map(step => step.out),['',words(before),words(emit ? a : b)])
      const budget = [cost[1],cost[3],u,cost[5],t]
      assert(budget.every((v,i) => v <= B[i]))
      if (after.length) budget.forEach((v,i) => peak[i] = Math.max(peak[i],v))
      if (phases[2].out === words(after)) hits[after.length ? 0 : 1]++
    }
    assert.deepEqual(hits,emit ? [2,0] : [0,4])
    const expected = size === 5 ? [96,672,1232,0,1343] : [97,784,1328,0,1445]
    if (!emit) { expected[1] -= 48; expected[2] -= 48; expected[4] -= 56 }
    assert.deepEqual(peak,expected)
    console.log(size,emit,hits,peak)
  }
}
JS
} | node --input-type=module
~~~

## 3.14. Независимая проверка на малой модели

**31.12.2026 · Завершено.** Проверены 13 выводов в порядке от 3.13 до 3.01. Последние две сверки — [цена набора проб](#минимальная-цена-набора-проб-302) и [однозначность восстановления](#однозначность-восстановления-301). Записи об оставшихся случаях ниже относятся к датам отдельных проверок. [Итог и границы](#однозначность-восстановления-301) приведены в конце раздела.

### Граница 3.13

30.12.2026 · Научный аудит [максимума при закрытой записи](FOUNDATIONS.md#313-потеря-доступа-к-записи-между-пробами). Строим тройки по [2.04](CONCEPT.md#204-когда-массы-и-образца-достаточно) в лексикографическом порядке. Для каждой массы и каждой пары показаний собираем множества номеров прямым добавлением тел. Бит с номером $i-1$ означает строку $i$. Порядок выдачи фиксирован, поэтому каждая маска задаёт ровно один список. Таблицу 3.13 читаем только для сравнения.

**Проверка сброса.** В [исполнителе 3.11](#311-сверка-расходов) у RESET адрес берётся из команды. Поэтому существенно требование [фиксированного входа](FOUNDATIONS.md#общий-код-и-исполнитель) для каждого этапа. Одного обнуления регистров недостаточно. Для выбранной программы после первого ответа адрес один, регистры нулевые, слово и счётчик предыдущей команды больше не используются. В начале этапа выход пуст, флаг чтения снят. IN получает только бит образца. LOAD читает неизменную таблицу, GET и PUT запрещены, OUT не читает выход. Арифметика и переходы используют только регистры и константы. Ни журнал этапов, ни расход ресурсов недоступны командам. Превышение лимита исключает успех, прерванная выдача не считается отказом. Таким образом, при одном $P$ можно засчитать только один общий завершённый список. Для А и Б постоянство адреса и отсутствие обращений к записи проверяет также [прогон 3.13](#313-сверка-без-доступа-к-записи).

**Отрицательный случай.** При $P=4$ для массы 24 нужна строка 1, для 28 нужна строка 2. Даже правильная первая выдача в обоих случаях имеет одинаковую длину. Если разрешить два адреса входа по признаку $M=28$, можно различить эти случаи. Такое управление сохранило бы бит о массе вопреки [2.06](CONCEPT.md#206-сравнение-представлений-при-ограниченной-памяти).

**Команда из корня на Node.js 22.** Для верхней оценки считаем первую выдачу всегда правильной. Для каждого $P$ перебираем все вторые списки и группируем по числу совпадений на реализуемых и невозможных парах отдельно. Складываем оценки двух групп входов и перемножаем кратности. Так учитываются все $4096^2$ функции без предположения, что каждая помещается в бюджет.

~~~bash
node --input-type=module <<'JS'
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
const first = new Map(), second = new Map(), samples = [4,6]
let n = 0
for (const a of samples) for (let b=1; b<=3; b++) for (let c=1; c<=b; c++) {
  const m = 4*(a+b+c), bit = 1 << n++
  for (const [map,key] of [[first,m],[second,[m,a].join()]])
    map.set(key,(map.get(key) ?? 0) | bit)
}
assert.deepEqual([n,first.size,second.size],[12,7,10])
const target = (m,p) => second.get([m,p].join()) ?? 0
assert.deepEqual([target(24,4),target(28,4)],[1,2])
const rows = mask => Array.from({length:n},(_,i)=>i+1)
  .filter(i=>mask & (1 << (i-1))).join(', ') || 'отказ'
const yes = [], no = [], groups = []
for (const p of samples) {
  const answers = []
  for (const [m,before] of first) {
    const after = target(m,p)
    answers.push(after)
    const group = after ? yes : no
    group.push([String(p),String(m),rows(before),rows(after)])
  }
  const hist = new Map()
  for (let g=0; g<2**n; g++) {
    const hits = answers.filter(x=>x===g).length
    const key = g ? [hits,0].join() : [0,hits].join()
    hist.set(key,(hist.get(key) ?? 0)+1)
  }
  assert.deepEqual(Object.fromEntries(hist),{'0,2':1,'1,0':5,'0,0':4090})
  groups.push(hist)
}
const total = new Map()
for (const [left,x] of groups[0]) for (const [right,y] of groups[1]) {
  const [a,b] = left.split(',').map(Number), [c,d] = right.split(',').map(Number)
  const key = [a+c,b+d].join()
  total.set(key,(total.get(key) ?? 0)+x*y)
}
assert.deepEqual(Object.fromEntries(total),{
  '2,0':25,'1,2':10,'0,4':1,'1,0':40900,'0,2':8180,'0,0':4090**2
})
const doc = readFileSync('SURK-IX-v1.0/VALIDATION.md','utf8')
const section = doc.split('## 3.13.')[1].split('### Воспроизведение')[0]
const published = section.split('**Четыре отказа.**').map(part=>part.split('\n')
  .filter(line=>/^\| \d+ \|/.test(line)).map(line=>line.split('|').slice(1,5).map(s=>s.trim())))
assert.deepEqual([yes,no],published)
console.log(yes.length,no.length,Object.fromEntries(total))
JS
~~~

**Итог.** Все первые и вторые списки для десяти пар и четырёх отказов совпали с опубликованными. По каждому образцу пять списков дают по одному успеху, пустой даёт оба отказа, остальные 4090 не дают совпадений. Из всех функций 25 достигают двух успехов, больше двух нет. Только постоянный пустой ответ покрывает все четыре отказа и даёт ноль успехов на десяти парах. Для достижимости в обоих классах достаточно уже проверенного в бюджете $B_R$ варианта А с совпадениями на $(24,4)$ и $(32,6)$, для четырёх отказов — Б. Расхождений с 3.13 нет. Перебор проверяет границу по ответам, переход от машины к функциям обоснован вручную. Статус N0, без формализации IX.

### Сравнение расходов 3.12

30.12.2026 · Научный аудит [пересчёта по массе](FOUNDATIONS.md#312-пересчёт-по-сохранённой-массе) при доступной записи. Сравниваем только программы $F$ и $R$ на [машине 3.11](FOUNDATIONS.md#общий-код-и-исполнитель). Эталон строим по [2.04](CONCEPT.md#204-когда-массы-и-образца-достаточно) перебором всех троек. Из потока битов каждой программы восстанавливаем тройки и сверяем с эталоном в исходном порядке. Проверяем также оба завершителя, пустой выход при подготовке и содержимое записи на каждом сбросе.

**Независимый подсчёт.** Из 3.11 и 3.12 берём только тексты команд с метками. Обходим их напрямую без сборщика, функции `run` и формул числа проходов. На каждой стадии заводим нулевые регистры. Записываем адреса команд в порядке исполнения и считаем биты ввода и вывода. Каждая загрузка команды требует 16 чтений. Добавляем один такт на исполнение команды и по одному на каждый бит ввода и вывода. В обоих текстах нет `LOAD`, а `PUT` меняет только активную запись. Поэтому все чтения приходятся на команды и $v=0$. Хранение оплачиваем по числу всех команд и 12 байтам таблицы. К регистрам и управлению добавляем резерв записи по формату и проверяем границы обращений к нему.

**Команда из корня на Node.js 22.** Таблицы расходов используем только после исполнения для сверки строк.

~~~bash
node --input-type=module <<'JS'
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
const doc = readFileSync('SURK-IX-v1.0/VALIDATION.md','utf8')
const section = id => doc.split('## '+id+'.')[1].split('\n## ')[0]
const rule = section('3.11'), fact = section('3.12')
const finish = rule.split('const finish = `')[1].split('`')[0]
const dispatch = rule.split('const dispatch = tag => `')[1].split('`\nconst finish')[0]
  .replace('` + tag + `','1')
function listing(source, name) {
  const body = source.split('const '+name+' = assemble(`')[1].split('` + finish)')[0]
  const labels = new Map()
  const lines = (body.replace('` + dispatch(1) + `',dispatch)+finish).split('\n')
  const code = lines.map((line,i) => {
    const fields = line.split(' ')
    if (fields[0].endsWith(':')) labels.set(fields.shift().slice(0,-1),i)
    return fields
  })
  assert(code.length <= 64 && !code.some(([op])=>op==='LOAD'))
  return {code,labels}
}
const F = listing(fact,'F'), R = listing(rule,'R')
const bodies = []
for (const a of [4,6]) for (const b of [1,2,3]) for (const c of [1,2,3])
  if (c<=b) bodies.push([a,b,c])
assert.deepEqual([bodies.length,F.code.length,R.code.length],[12,36,43])

function decode(bits) {
  assert(bits.length % 5 === 0 && bits.endsWith('00000'))
  return bits.slice(0,-5).match(/.{5}/g)?.map(word =>
    [4+2*Number(word[0]),parseInt(word.slice(1,3),2),parseInt(word.slice(3),2)]) ?? []
}
function inspect({code,labels},size,m,p,record,before,after) {
  const S = Array(size).fill(0), visits = [], counts = []
  let pc = 0, io = 0
  for (const [input,expected,next] of [[[m,3],null,'first'],[null,before,'ask'],[[p,1],after,'ask']]) {
    const r = Array(8).fill(0), start = visits.length
    let taken = false, out = ''
    for (;;) {
      assert(pc < code.length && visits.length < 512)
      visits.push(pc)
      const [op,a,b,c] = code[pc++]
      const x = Number(a), y = Number(b), n = Number(c)
      if (op==='RESET') {
        assert.equal(a,next)
        pc = labels.get(a)
        break
      }
      if (op==='IN') {
        assert(input && !taken && y===input[1])
        r[x] = input[0]
        taken = true
        io += y
      } else if (op==='OUT') {
        for (let i=y-1; i>=0; i--) out += (r[x]>>i)&1
      } else if (op==='PUT' || op==='GET') {
        const pos = r[y]
        assert(pos+n<=size && n>0)
        if (op==='PUT') {
          assert(next==='first')
          for (let i=0; i<n; i++) S[pos+i] = (r[x]>>i)&1
        } else r[x] = S.slice(pos,pos+n).reduceRight((v,bit)=>2*v+bit,0)
      } else if (op==='SET') r[x] = y
      else if (op==='INC') r[x] = (r[x]+y)%256
      else if (op==='SUB') r[x] = (256+r[x]-r[y])%256
      else if (op==='SHR') r[x] = r[y]>>n
      else {
        assert(['EQ','NE','LT'].includes(op) && labels.has(c))
        const take = {LT:r[x]<r[y], EQ:r[x]===r[y], NE:r[x]!==r[y]}
        if (take[op]) pc = labels.get(c)
      }
    }
    assert.equal(taken,!!input)
    assert.equal(S.reduceRight((v,bit)=>2*v+bit,0),record)
    if (expected===null) assert.equal(out,'')
    else assert.deepEqual(decode(out),expected)
    io += out.length
    counts.push(visits.length-start)
  }
  const word = 4+3+3+6, u = word*visits.length
  const a = 8*8+6+word+5+size, d = bodies.length*8+word*code.length
  return {counts,cost:[a,d,u,0,u+visits.length+io]}
}

const yes = [], no = []
const diff = (r,f) => r.map((v,i)=>v-f[i])
for (let M=24; M<=48; M+=4) for (const P of [4,6]) {
  const before = bodies.filter(([a,b,c])=>4*(a+b+c)===M)
  const after = before.filter(([a])=>a===P)
  const m = M/4-6, p = (P-4)/2, z = before[0][0]
  const f = inspect(F,5,m,p,2+4*m,before,after)
  const r = inspect(R,6,m,p,1+4*(M/4-z)+32*((z-4)/2),before,after)
  assert.deepEqual(diff(r.counts,f.counts),z===4 ? [4,2,2] : [6,1,1])
  assert.deepEqual(diff(r.cost,f.cost),[1,112,128,0,136])
  const group = after.length ? yes : no
  group.push({M,P,before,after,F:f.cost,R:r.cost})
}
assert.deepEqual([yes.length,no.length],[10,4])
const ids = list => list.map(t=>bodies.indexOf(t)+1).join(', ') || 'отказ'
const published = source => source.split('### Программ')[0].split('**Четыре отказа.**')
  .map(part=>part.split('\n').filter(line=>/^\| \d+ \|/.test(line))
    .map(line=>line.split('|').slice(1,-1).map(s=>s.trim())))
const groups = [yes,no]
assert.deepEqual(groups.map(rows=>rows.map(({M,P,before,after,F})=>
  [M,P,ids(before),ids(after),F[2],F[4]].map(String))),published(fact))
assert.deepEqual(groups.map(rows=>rows.map(({M,P,before,after,R})=>
  [M,P,before.length,after.length,R[2],R[4]].map(String))),
  published(rule).map(rows=>rows.map(row=>row.slice(0,4).concat(row.slice(-2)))))
const peak = (rows,key) => rows[0][key].map((_,i)=>Math.max(...rows.map(row=>row[key][i])))
const BF = peak(yes,'F'), BR = peak(yes,'R')
assert.deepEqual(BF,[96,672,1920,0,2079])
assert.deepEqual(BR,[97,784,2048,0,2215])
assert.deepEqual(peak(no,'F'),[96,672,1712,0,1838])
assert.deepEqual(peak(no,'R'),[97,784,1840,0,1974])
const misses = (key,B) => yes.filter(row=>row[key].some((v,i)=>v>B[i])).map(({M,P})=>[M,P])
const tight = [...BR.slice(0,4),BR[4]-1]
assert.deepEqual(misses('R',tight),[[40,6]])
assert.deepEqual(misses('F',tight),[])
for (const rows of groups) console.log(rows.length,peak(rows,'F'),peak(rows,'R'))
JS
~~~

**Итог.** Оба ответа совпали с прямым отбором во всех 28 запусках. На четырёх невозможных парах вторая выдача состояла ровно из пяти нулевых битов. Расходы совпали с обеими таблицами. Ниже приведены покомпонентные максимумы $(a,d,u,v,t)$ за целый опыт.

| Входы | Пересчёт $F$ | Правило $R$ |
|---|---|---|
| Десять реализуемых пар | $(96,672,1920,0,2079)$ | $(97,784,2048,0,2215)$ |
| Четыре отказа отдельно | $(96,672,1712,0,1838)$ | $(97,784,1840,0,1974)$ |

На массах 24–40 разность числа команд $R-F$ по стадиям равна $(4,2,2)$, на массах 44 и 48 равна $(6,1,1)$. На каждой паре разность расходов равна $(1,112,128,0,136)$. Поэтому при любом бюджете, достаточном $R$ на десяти парах, одна и та же прежняя программа $F$ даёт оба ответа на всех десяти. Для этого вывода четыре отказа не нужны.

**Отрицательный случай.** Обратное включение бюджетов неверно. При $(97,784,2048,0,2214)$ программа $F$ проходит все десять пар, а $R$ на $(40,6)$ требует 2215 тактов. Последний сброс входит в опыт, даже если все слова уже выданы. Остальные девять пар проходят у обеих программ.

Расхождений с 3.12 нет. Статус N0. Проверка конечная, переход от сравнения расходов ко всем бюджетам ручной. Оптимальность $F$ и возможность выигрыша другого правила при иных ограничениях остаются открытыми. Формализации IX в Rocq нет.

### Окупаемость списка 3.11

30.12.2026 · Научный аудит [порога 3.11](FOUNDATIONS.md#когда-окупается-построение). Считаем разность полных затрат $\Delta=t_L-t_R$ в тактах. При $\Delta\le0$ список окупился. В [опыте 2.06](CONCEPT.md#206-сравнение-представлений-при-ограниченной-памяти) после первой выдачи ровно один запрос. Для проверки повторного использования сохраняем массу и базу неизменными. Каждый фильтр относится ко всему первому списку. Повторения разрешены, дополнительных физических проб нет.

**Способ проверки.** Из [3.11](#311-сверка-расходов) берём сборщик и тексты двух программ. Отдельный исполнитель разбирает двоичные слова и ведёт журнал тактов. В нём отмечены чтения команд и таблицы, исполнение, ввод и вывод. Входную таблицу строим перебором троек по [2.04](CONCEPT.md#204-когда-массы-и-образца-достаточно). Эталон получаем прямым отбором по массе и первой координате. Проверяем запись при каждом сбросе, декодируем все ответы вплоть до завершителей.

Для каждой массы начинаем с пустой серии и дописываем к каждой серии все фильтры с непустым эталоном. Исполняем обе программы от приёма массы до последнего сброса с одним построением на серию. Останавливаемся при первом изменении знака хотя бы на одной ветви и проверяем, что на этой глубине список уже строго быстрее на **всех** ветвях. Формулы числа команд, порог и экономию из рукописи для остановки не используем.

**Команда из корня на Node.js 22.** Таблицы чисел читаем для сравнения после перебора.

~~~bash
{
  awk '/^## 3[.]11[.]/ {source=1}
       source && /^const ops = / {copy=1}
       copy && /^const read = / {exit}
       copy' SURK-IX-v1.0/VALIDATION.md
  cat <<'JS'
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
const triples = []
for (const a of [4,6]) for (let b=1; b<=3; b++) for (let c=1; c<=b; c++)
  triples.push([a,b,c])
const mass = ([a,b,c]) => 4*(a+b+c)
const binary = (x,n) => x.toString(2).padStart(n,'0').slice(-n)
const word = ([a,b,c]) => binary((a-4)/2,1)+binary(b,2)+binary(c,2)
const table = triples.map(t=>binary(mass(t)/4-6,3)+word(t))
assert.deepEqual([table.length,L.length,R.length],[12,35,43])

function trace(code,M,filters) {
  const first = triples.filter(t=>mass(t)===M), z = first[0][0]
  const size = code===L ? 19 : 6
  const record = code===L ? first.toReversed().map(word).join('')+binary(first.length,2)+'00'
    : binary((z-4)/2,1)+binary(M/4-z,3)+'01'
  const S = Array(size).fill('0'), stages = [], ticks = []
  let pc = 0, used = 0
  function read(bits) {
    for (const bit of bits) ticks.push('read')
    return parseInt(bits,2)
  }
  for (const P of ['build','all',...filters]) {
    const start = ticks.length, reg = new Uint8Array(8)
    let input = P==='build' ? binary(M/4-6,3) : P==='all' ? '' : binary((P-4)/2,1)
    let output = ''
    for (;;) {
      assert(pc<code.length && ticks.length<9000)
      const bits = binary(code[pc++],16)
      read(bits)
      const op = parseInt(bits.slice(0,4),2), x = parseInt(bits.slice(4,7),2)
      const y = parseInt(bits.slice(7,10),2), d = parseInt(bits.slice(10),2)
      const pos = reg[y]
      ticks.push('execute')
      if (op===12) { pc=d; break }
      if (op===4 || op===5) {
        used = Math.max(used,pos+d)
        assert(d>0 && d<=8 && used<=size)
      }
      switch (op) {
        case 0: reg[x]=d; break
        case 1: reg[x]+=d; break
        case 2: reg[x]-=reg[y]; break
        case 3: reg[x]=pos>>d; break
        case 4: reg[x]=parseInt(S.slice(pos,pos+d).reverse().join(''),2); break
        case 5:
          assert.equal(P,'build')
          S.splice(pos,d,...binary(reg[x],d).split('').reverse())
          break
        case 6: reg[x]=read(table[pos]); break
        case 7: if (reg[x]===pos) pc=d; break
        case 8: if (reg[x]!==pos) pc=d; break
        case 9: if (reg[x]<pos) pc=d; break
        case 10:
          assert(d>0 && d===input.length)
          for (const bit of input) ticks.push('in')
          reg[x]=parseInt(input,2)
          input=''
          break
        case 11:
          for (const bit of binary(reg[x],d)) { ticks.push('out'); output+=bit }
          break
        default: assert.fail(op)
      }
    }
    assert.equal(input,'')
    if (P!=='build') assert.equal(used,record.length)
    assert.equal(S.toReversed().join(''),record.padStart(size,'0'))
    if (P==='build') assert.equal(output,'')
    else {
      assert(output.endsWith('00000') && output.length%5===0)
      const answer = []
      for (let i=0; i<output.length-5; i+=5) {
        const v = parseInt(output.slice(i,i+5),2)
        answer.push([4+2*(v>>4),v>>2&3,v&3])
      }
      assert.deepEqual(answer,first.filter(([a])=>P==='all' || a===P))
    }
    stages.push(ticks.length-start)
    const [firstPC,askPC] = code===L ? [14,16] : [12,14]
    assert.equal(pc,P==='build' ? firstPC : askPC)
  }
  const u = ticks.filter(t=>t==='read').length, t = ticks.length
  return {stages,u,t,cost:[size,64+6+16+5+size,code.length,
    16*code.length+8*table.length,u,0,...stages,t]}
}

const yes = [], no = [], thresholds = [], limits = [], costs = []
let series = 0
for (let M=24; M<=48; M+=4) {
  const first = triples.filter(t=>mass(t)===M)
  const valid = [], savings = [], query = new Map()
  const initial = [L,R].map(code=>trace(code,M,[]))
  const F = initial[0].t-initial[1].t
  assert(F>0)
  for (const P of [4,6]) {
    const w = first.filter(([a])=>a===P).length
    const l = trace(L,M,[P]), r = trace(R,M,[P])
    const group = w ? yes : no
    group.push([M,P,first.length,w,l.u,l.t,r.u,r.t])
    query.set(P,[l.stages[2],r.stages[2]])
    if (w) {
      valid.push(P)
      costs.push([l.cost,r.cost])
      assert(l.stages[2]<r.stages[2])
      savings.push(r.stages[2]-l.stages[2])
    } else savings.push('—')
  }
  let level = [[]], prev
  for (;;) {
    const h = level[0].length
    const gaps = level.map(seq=>{
      const [l,r] = [L,R].map((code,i)=>{
        const run = trace(code,M,seq)
        assert.deepEqual(run.stages,[...initial[i].stages,...seq.map(P=>query.get(P)[i])])
        return run.t
      })
      series++
      return l-r
    })
    if (Math.min(...gaps)<=0) {
      assert(prev>0 && Math.max(...gaps)<0)
      thresholds.push([M,F,...savings,h])
      limits.push([M,h,prev,Math.max(...gaps)])
      break
    }
    prev = Math.min(...gaps)
    level = level.flatMap(seq=>valid.map(P=>[...seq,P]))
  }
}
// Отдельная проверка за границей допустимых серий.
const gap = seq => trace(L,44,seq).t-trace(R,44,seq).t
assert.deepEqual([gap([6]),gap([6,6]),gap([6,4])],[317,-57,300])
const doc = file => readFileSync('SURK-IX-v1.0/'+file+'.md','utf8')
const section = file => doc(file).split('## 3.11.')[1].split('\n## ')[0]
const rows = text => text.split('\n').filter(line=>/^\| \d+ \|/.test(line))
  .map(line=>line.split('|').slice(1,-1).map(s=>s.trim()==='—'?'—':Number(s.replace('−','-'))))
const theory = section('FOUNDATIONS')
const bodies = doc('CONCEPT').split('## 2.04.')[1].split('## 2.05.')[0]
  .split('\n').filter(line=>/^\| \d+ \|/.test(line)).map(line=>line.match(/\d+/g).map(Number))
assert.deepEqual(bodies,triples.map((t,i)=>[i+1,...t,mass(t),t[0]]))
assert.deepEqual([yes,no],section('VALIDATION').split('### Программы')[0]
  .split('**Четыре отказа.**').map(rows))
assert.deepEqual(thresholds,rows(theory))
const peaks = theory.split('| Расход за опыт')[1].split('\n\n')[0].split('\n').slice(2)
  .map(line=>line.split('|').slice(-3,-1).map(Number))
assert.deepEqual(costs[0][0].map((_,i)=>[0,1].map(k=>Math.max(...costs.map(c=>c[k][i])))),peaks)
assert.deepEqual([yes.length,no.length,yes.filter(row=>row[7]<row[5]).length],[10,4,8])
const result = doc('VALIDATION').split('\n### Окупаемость списка 3.11')[1]
  .split('\n~~~\n')[1].split('\n##')[0]
assert.equal(series,47)
assert.deepEqual(limits,rows(result))
console.log(series,limits)
JS
} | node --input-type=module
~~~

**Результат.** На десяти реализуемых парах и отдельно на четырёх отказах совпали оба ответа и все строки расходов 3.11. У отказов второй ответ состоит из одного нулевого слова. В опыте 2.06 правило быстрее на восьми парах, список быстрее на $(24,4)$ и $(28,4)$ на 91 и 74 такта соответственно.

Для повторного использования проверены 47 серий, включая семь пустых. В таблице приведены наименьшее отставание списка за один запрос до порога и наибольшая разность на самом пороге. Оба столбца учитывают построение и первую выдачу.

| Масса $M$ | Порог $h$ | $\min\Delta$ при $h-1$ | $\max\Delta$ при $h$ |
|---:|---:|---:|---:|
| 24 | 1 | 351 | −91 |
| 28 | 1 | 368 | −74 |
| 32 | 3 | 45 | −57 |
| 36 | 2 | 113 | −193 |
| 40 | 3 | 28 | −125 |
| 44 | 2 | 317 | −57 |
| 48 | 2 | 317 | −57 |

При $M=32$ даже два фильтра $4,4$ оставляют списку 45 тактов отставания. Уже три наименее выгодных фильтра $6,6,6$ дают ему 57 тактов выигрыша. Во всех строках до порога список строго дороже, на пороге строго дешевле. После сброса адрес входа в запрос фиксирован, регистры обнулены, запись и база неизменны. Поэтому каждый следующий допустимый фильтр стоит столько же, сколько при отдельном запуске с той же записью. На всех десяти парах такой запрос к списку дешевле. Следовательно, разность и дальше строго убывает. Порог не зависит от выбора и порядка допустимых фильтров.

**Отрицательный случай.** Если включить отказы, порог уже нельзя переносить на все серии. При массе 44 два запроса $6,6$ дают $\Delta=-57$. Заменим второй фильтр на невозможный при этой массе $4$. Обе программы верно откажут, но на запросе с отказом список сэкономит всего 17 тактов. Теперь $\Delta=691-374-17=300$, и двух запросов для окупаемости мало.

Расхождений с 3.11 нет. Оценка N0 сохраняется. Сверка конечная, вывод о дальнейших запросах ручной. Сравнение относится к тактам двух данных программ. Формализации IX в Rocq нет.

**Осталось в 3.14.** По одному выводу за сессию проверить 3.10 и 3.09 (сохранение данных), 3.08–3.06 (прогнозы, выбор пробы и закона), 3.05–3.04 (окружение), 3.03–3.01 (погрешность, цена и однозначность).

### Сохранение показания 3.10

30.12.2026 · В [продолжении 3.10](FOUNDATIONS.md#310-что-сохранить-до-будущего-наблюдения) при неизменной записи $(r_k,z)$ нужно помнить выбор $P$ ровно при массах **32, 36 и 40**. В [опыте 2.06](CONCEPT.md#206-сравнение-представлений-при-ограниченной-памяти) образец поступает ко второму ответу и на этом опыт заканчивается. Здесь после него приходит ещё одно сообщение о теле до отбора образца. Оно сообщает, равны ли внешние плотности. Перечитать прежние входы и ответы нельзя.

**Прямой отбор.** Строим все тройки [2.04](CONCEPT.md#204-когда-массы-и-образца-достаточно) по диапазонам плотностей. Для каждой тройки вычисляем массу, показание первой зоны и признак равенства двух внешних плотностей. В таблице стоят номера отобранных строк. Прочерк означает отказ после получения сообщения.

| Масса | $P$ | $Q=0$ | $Q=1$ |
|---:|---:|---:|---:|
| 24 | 4 | — | 1 |
| 28 | 4 | 2 | — |
| 32 | 4 | 4 | 3 |
| 32 | 6 | — | 7 |
| 36 | 4 | 5 | — |
| 36 | 6 | 8 | — |
| 40 | 4 | — | 6 |
| 40 | 6 | 10 | 9 |
| 44 | 6 | 11 | — |
| 48 | 6 | — | 12 |

У десяти историй проверены оба продолжения. В 12 случаях остаётся одна тройка, в восьми требуется отказ. На парах $(24,6),(28,6),(44,4),(48,4)$ отказ наступает раньше, до $Q$.

**Проверка необходимости.** Перебираем все $2^7$ подмножеств масс, для которых сохраняем выбор $P$. Вне выбранного подмножества остаётся только $(r_k,z)$. Проверяем, совпадают ли в каждой группе с одинаковой записью оба столбца ответов, включая отказы. Это необходимо для детерминированной выдачи и достаточно для однозначного выбора ответа по записи и $Q$. Подходят 16 подмножеств. Их пересечение $\{32,36,40\}$ само подходит. Для него отдельно проверяем исполнение правила с одним битом выбора на этих трёх массах и без него на остальных четырёх.

**Отрицательный случай.** При массе 36 запись $(r_5,4)$ одна и та же. При $Q=1$ в обеих историях следует отказ, так что проверка только этого столбца пропустила бы потерю $P$. При $Q=0$ нужны разные одиночные ответы, строка 5 для $P=4$ и строка 8 для $P=6$. Выдача обеих строк ошибочна в каждой истории. При 32 и 40 общее допустимое сообщение $Q=1$ также требует разных строк. Все три пары совпали с [контрпримерами](COUNTERMODELS.md#310-потеря-уже-полученного-показания).

Из корня на Node.js 22.23.5 выполняем блок отдельно от [сверки 3.10](#сверка-продолжений). Эталон и допустимые подмножества строим до чтения таблиц.

~~~bash
node --input-type=module <<'JS'
import assert from 'node:assert/strict'
import { readFileSync } from 'node:fs'
const masses = [24,28,32,36,40,44,48]
const bodies = []
for (const a of [4,6]) for (const b of [1,2,3]) for (const c of [1,2,3]) {
  if (b >= c) bodies.push({id:bodies.length+1,t:[a,b,c],M:4*(a+b+c),P:a,Q:+(b===c)})
}
const direct = [], early = [], common = [], records = []
for (const M of masses) {
  const base = bodies.filter(w => w.M === M)
  const z = Math.min(...base.map(w => w.P)), k = M/4-z
  records.push([M,k,z])
  const histories = []
  for (const P of [4,6]) {
    const rows = base.filter(w => w.P === P)
    if (!rows.length) { early.push([M,P]); continue }
    const answers = [0,1].map(Q => rows.filter(w => w.Q === Q))
    histories.push(answers)
    direct.push({M,k,z,P,answers})
  }
  if (histories.length === 2) for (const Q of [0,1]) {
    const [left,right] = histories.map(h => h[Q].map(w => w.id))
    if (left.length && right.length) {
      assert.notDeepEqual(left,right)
      common.push([M,Q,...left,...right])
    }
  }
}
assert.deepEqual(early,[[24,6],[28,6],[44,4],[48,4]])
const sizes = direct.flatMap(h => h.answers.map(a => a.length))
assert.deepEqual([direct.length,sizes.filter(n=>n===1).length,sizes.filter(n=>n===0).length],
                 [10,12,8])

// Одна запись допускает только одну пару ответов при Q=0 и Q=1.
function consistent(keep) {
  const seen = new Map()
  for (const {M,k,z,P,answers} of direct) {
    const key = JSON.stringify([k,z,keep.includes(M) ? P : null])
    const value = JSON.stringify(answers.map(rows => rows.map(w => w.id)))
    if (seen.has(key) && seen.get(key) !== value) return false
    seen.set(key,value)
  }
  return true
}
const valid = []
for (let mask=0; mask<2**masses.length; mask++) {
  const keep = masses.filter((M,i) => mask & (1<<i))
  if (consistent(keep)) valid.push(keep)
}
const necessary = masses.filter(M => valid.every(s => s.includes(M)))
assert.ok(consistent(necessary))
assert.equal(valid.length,2**(masses.length-necessary.length))
assert.deepEqual(necessary,[32,36,40])

// Восстановление по записи и новому сообщению без доступа к истории.
function resume({k,z,bit},Q) {
  const a = bit === undefined ? z : 4+2*bit
  const out = []
  for (let b=1; b<=3; b++) {
    const c = k-(a-z)-b
    if (1<=c && c<=b && +(b===c)===Q) out.push([a,b,c])
  }
  return out
}
for (const {M,k,z,P,answers} of direct) {
  const record = {k,z}
  if (z===4 && k>=4) record.bit = (P-4)/2
  assert.equal('bit' in record,necessary.includes(M))
  for (const Q of [0,1]) assert.deepEqual(resume(record,Q),answers[Q].map(w => w.t))
}

// Опубликованные данные используем только после расчёта.
function table(file,heading) {
  return readFileSync('SURK-IX-v1.0/'+file+'.md','utf8')
    .split('\n'+heading)[1].split('\n\n').find(s => s.startsWith('| '))
    .split('\n').slice(2).map(s => s.split('|').slice(1,-1).map(x => x.trim()))
}
assert.deepEqual(table('CONCEPT','## 2.04.'),
  bodies.map(({id,t,M,P,Q}) => [String(id),'$('+t+')$',Q?'да':'нет',String(M),String(P)]))
assert.deepEqual(table('VALIDATION','## 3.09.').map(r => r.slice(0,3).map(Number)),records)
assert.deepEqual(table('COUNTERMODELS','## 3.10.').map(r => r.map(Number)),common)
assert.deepEqual(table('VALIDATION','### Сохранение показания 3.10'),
  direct.map(({M,P,answers}) => [String(M),String(P),
    ...answers.map(rows => rows.map(w => w.id).join(', ') || '—')]))
console.log({early,common,necessary,valid:valid.length})
JS
~~~

Расхождений с 3.10 нет. Вывод относится к неизменной записи и заданному сообщению. Минимальная стоимость произвольного формата отсюда не следует. Статус N0, обоснование ручное с конечной проверкой. Формализации IX в Rocq нет.

### Восстановление списков 3.09

30.12.2026 · Независимая проверка [правила 3.09](FOUNDATIONS.md#309-правило-и-остаточные-данные). Строим класс из диапазонов плотностей [2.04](CONCEPT.md#204-когда-массы-и-образца-достаточно) и сверяем его построчно с таблицей. Эталон получаем прямым отбором по массе и показанию. Для независимого исполнения правила находим границы второй плотности при заданной внешней сумме $u=k+z-a$. Из $1\le u-b\le b\le3$ получаем

$$
\lceil u/2\rceil\le b\le\min(3,u-1).
$$

Все целые $b$ в этом интервале годятся. Перечисляем их по возрастанию внутри каждой группы $a$. Исполнитель получает только запись и фильтр. Списки сравниваем целиком до любой сортировки или удаления повторов.

**Что теряется без $z$.** Для каждой из 21 пары масс проверяем оба показания. В таблице все случаи общей команды и общего допустимого показания. Числа в двух последних столбцах — номера строк 2.04.

| Массы | Команда | $P$ | Ответ при меньшей массе | Ответ при большей массе |
|---|---|---|---|---|
| 36 и 44 | $r_5$ | 6 | 8 | 11 |
| 40 и 48 | $r_6$ | 6 | 9, 10 | 12 |

Во второй паре теряется даже длина списка. При $P=4$ в каждой паре большая масса требует отказа, так что общего допустимого показания 4 здесь нет.

Из корня на Node.js 22.23.5.

~~~bash
node --input-type=module <<'JS'
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
const samples = [4,6], rows = []
for (const a of samples) for (let b=1; b<=3; b++) for (let c=1; c<=b; c++)
  rows.push([rows.length+1,a,b,c,4*(a+b+c),a])
const section = readFileSync('SURK-IX-v1.0/CONCEPT.md','utf8')
  .split('## 2.04.')[1].split('## 2.05.')[0]
assert.deepEqual(section.split('\n').filter(line => /^\| \d+ \|/.test(line))
  .map(line => line.match(/\d+/g).map(Number)),rows)

function decode({k,z},H) {
  const list = []
  for (const a of H) if (a >= z) {
    const u = k+z-a
    for (let b=Math.ceil(u/2); b<=Math.min(3,u-1); b++)
      list.push([a,b,u-b])
  }
  return list.length ? list : null
}

const records = [], refusals = [], shared = []
let successes = 0, pairs = 0
for (let M=24; M<=48; M+=4) {
  const z = M <= 40 ? 4 : 6, k = M/4-z
  function check(H) {
    const direct = rows.filter(r => r[4] === M && H.includes(r[5]))
    const result = decode({k,z},H)
    assert.deepEqual(result,direct.length ? direct.map(r => r.slice(1,4)) : null)
    if (result) assert.equal(new Set(result.map(String)).size,result.length)
    return direct.map(r => r[0])
  }
  const first = check(samples)
  assert(first.length > 0)
  assert.equal(rows[first[0]-1][1],z)
  const second = new Map()
  for (const P of samples) {
    const ids = check([P])
    if (ids.length) { second.set(P,ids); successes++ }
    else refusals.push([M,P])
  }
  for (const prev of records) {
    pairs++
    assert(!first.some(id => prev.first.includes(id)))
    assert.notDeepEqual([prev.k,prev.z],[k,z])
    for (const P of samples) {
      if (prev.k !== k || !prev.second.has(P) || !second.has(P)) continue
      assert.notDeepEqual(prev.second.get(P),second.get(P))
      shared.push([prev.M,M,k,P,prev.second.get(P),second.get(P)])
    }
  }
  records.push({M,k,z,first,second})
}
assert.deepEqual([records.length,successes,pairs],[7,10,21])
assert.deepEqual(refusals,[[24,6],[28,6],[44,4],[48,4]])
assert.deepEqual(shared,[[36,44,5,6,[8],[11]],[40,48,6,6,[9,10],[12]]])
console.log(JSON.stringify({first:records.length,successes,refusals,pairs,shared}))
JS
~~~

**Итог.** Совпали семь первых списков и десять вторых, включая порядок. Повторов нет. Отказы получены ровно для $(24,6),(28,6),(44,4),(48,4)$. Первые списки непусты и попарно не пересекаются. При общей базе детерминированному исполнителю нужны семь различимых записей. Удаление $z$ при сохранении только команды нарушает это условие. Хранить именно $z$ необязательно, поскольку по массе восстанавливаются оба параметра. Оптимальность формата не установлена. Расхождений с 3.09 нет. Статус N0, ручной вывод с конечной проверкой, без формализации IX в Rocq.

**Осталось в 3.14.** По одному выводу за сессию проверить 3.08–3.06 (прогнозы, выбор пробы и закона), 3.05–3.04 (окружение), 3.03–3.01 (погрешность, цена и однозначность).

### Отложенные показания 3.08

31.12.2026 · Независимая сверка [девяти прогнозов](https://github.com/sidrlab/lsm-research/blob/ff7c358f99236108660cf500aae86c27f2d9016d/SURK-IX-v1.0/FOUNDATIONS.md#308-проверка-по-отложенному-показанию). Берём строки из [таблицы 2.04](CONCEPT.md#204-когда-массы-и-образца-достаточно). Для $L_1$ доступны все строки, для $L_0$ — только отмеченные «да». Для каждой записи ищем номера строк, в которых одновременно совпали масса и плотность выбранной зоны. По непустым ответам восстанавливаем прогноз для каждого закона и сравниваем с опубликованным.

| Масса | Зона | Оба закона | Только $L_1$ по массе | Только $L_1$ после образца | Отказ |
|---:|---:|---|---|---|---|
| 24 | 1 | 4 | — | — | 6 |
| 28 | 1 | — | 4 | — | 6 |
| 32 | 1 | 4, 6 | — | — | — |
| 36 | 1 | — | 4, 6 | — | — |
| 40 | 1 | 4, 6 | — | — | — |
| 44 | 1 | — | 6 | — | 4 |
| 48 | 1 | 6 | — | — | 4 |
| 32 | 2 | 1, 2 | — | 3 | — |
| 40 | 3 | 2, 3 | — | 1 | — |

В ячейках указаны показания $y$. Прочерк означает отсутствие такого исхода. При 28 масса оставляет один закон, но $P_1=6$ исключает и его. Поэтому четыре отказа считаем отдельно от четырёх совместимых записей, где для выбора закона достаточно массы.

**Отрицательный случай.** При 32 и $P_2=2$ остаётся одна строка 3, общая для двух законов. Совпадение с прогнозом $L_0$ не устанавливает обязательность равенства внешних плотностей. При тех же 32 и $P_2=3$ остаётся только строка 4, а при 40 и $P_3=1$ — только строка 10. Обе лежат вне $W_0$.

Из корня на Node.js 22.23.4. Для воспроизведения достаточно текущих файлов. При аудите начало раздела 3.08 до правила проверки сверено с исходным снимком побайтно.

~~~bash
node --input-type=module <<'JS'
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
function table(file,section) {
  return readFileSync('SURK-IX-v1.0/'+file+'.md','utf8')
    .split('## '+section+'.')[1].split('\n## ')[0].split('\n')
    .filter(line => /^\| \d+ \|/.test(line))
    .map(line => line.split('|').slice(1,-1).map(cell => cell.trim()))
}
const rows = table('CONCEPT','2.04').map(([id,triple,flag,mass,sample],i) => {
  const p = triple.match(/\d+/g).map(Number)
  const [a,b,c] = p
  assert.equal(+id,i+1)
  assert.equal(+mass,4*(a+b+c))
  assert.equal(+sample,a)
  assert.equal(flag,b === c ? 'да' : 'нет')
  return {id:+id,p,mass:+mass,common:flag === 'да'}
})
const classes = [rows.filter(r => r.common),rows]
assert.deepEqual(classes.map(C => C.length),[6,12])
const forecasts = table('FOUNDATIONS','3.08')
assert.deepEqual(forecasts.map(([M,j]) => [+M,+j]),
  [[24,1],[28,1],[32,1],[36,1],[40,1],[44,1],[48,1],[32,2],[40,3]])
const both = [], massOnly = [], sampleOnly = [], refused = []
let runs = 0
for (const [M,j,...published] of forecasts) {
  const prior = classes.map(C => C.filter(r => r.mass === +M))
  const predicted = [[],[]]
  for (const y of (+j === 1 ? [4,6] : [1,2,3])) {
    const key = [+M,+j,y]
    const ids = prior.map(C => C.filter(r => r.p[j-1] === y).map(r => r.id))
    const [w0,w1] = ids
    assert(w0.every(id => w1.includes(id)))
    ids.forEach((list,i) => {
      if (list.length) predicted[i].push(y)
      runs += list.length
    })
    if (!w1.length) refused.push(key)
    else if (w0.length) both.push(key)
    else if (!prior[0].length) massOnly.push(key)
    else sampleOnly.push([...key,w1])
    if (+M === 32 && +j === 2 && y === 2) assert.deepEqual(ids,[[3],[3]])
  }
  assert.deepEqual(predicted,published.map(s => s === '—' ? [] : s.match(/\d+/g).map(Number)))
}
assert.deepEqual(massOnly,[[28,1,4],[36,1,4],[36,1,6],[44,1,6]])
assert.deepEqual(sampleOnly,[[32,2,3,[4]],[40,3,1,[10]]])
assert.deepEqual(refused,[[24,1,6],[28,1,6],[44,1,4],[48,1,4]])
assert.deepEqual([both.length,runs],[10,28])
console.log(JSON.stringify({both:both.length,massOnly,sampleOnly,refused,runs}))
JS
~~~

**Итог.** Из 20 записей десять сохраняют оба закона, четыре подтверждают единственного кандидата по массе, две выделяют $L_1$ благодаря образцу, четыре несовместимы с моделью. Если считать каждую совместимую пару закона и тела в каждом опыте отдельно, получаем 28 прогонов. Расхождений с [первой сверкой 3.08](#308-сверка-прогнозов-с-отложенными-показаниями) нет. Вывод ограничен заданными классами и точными данными. Статус N0, ручное обоснование и конечная проверка без формализации IX в Rocq.

**Осталось в 3.14.** По одному выводу за сессию проверить 3.07–3.06 (выбор пробы и определимость закона), 3.05–3.04 (окружение), 3.03–3.01 (погрешность, цена и однозначность).

### Выбор зоны по массе 3.07

31.12.2026 · [Условия опыта](FOUNDATIONS.md#307-выбор-следующей-пробы-по-истории) · [Контрпример](COUNTERMODELS.md#307-почему-одной-фиксированной-зоны-мало) · [Исходный перебор](#307-выбор-пробы-по-массе)

**Что максимизируем.** Считаем тела из $W_1$, для которых запись выделяет ровно один закон. Каждое тело учитываем один раз. В отдельном опыте 3.07 до выбора известна только точная масса исходного тела. Для всех тел одной массы правило задаёт одно и то же действие. Можно остановиться или взять один образец в одной из трёх зон. Среди правил с наибольшим числом успехов ищем те, которые требуют отбора при наименьшем числе значений массы. Частоты тел не заданы.

**Подсчёт по одной массе.** Построим тройки из диапазонов [2.04](CONCEPT.md#204-когда-массы-и-образца-достаточно). Для каждого действия разделим тела данной массы по показанию, при остановке оставим одну группу. Каждую группу допускает $L_1$. Если в ней есть хотя бы одна тройка с $\rho_2=\rho_3$, то всю запись допускает и $L_0$. Иначе засчитываем все тела группы. В таблице указано число засчитанных тел.

| Масса | Стоп | $P_1$ | $P_2$ | $P_3$ |
|---:|---:|---:|---:|---:|
| 24 | 0 | 0 | 0 | 0 |
| 28 | 1 | 1 | 1 | 1 |
| 32 | 0 | 0 | 1 | 0 |
| 36 | 2 | 2 | 2 | 2 |
| 40 | 0 | 0 | 0 | 1 |
| 44 | 1 | 1 | 1 | 1 |
| 48 | 0 | 0 | 0 | 0 |

**Оптимальность.** Каждое тело входит ровно в одну строку, а выбор в одной строке не ограничивает выбор в другой. Поэтому можно одновременно достичь максимумов всех строк и сложить их. Четыре тела засчитываются всегда. При 32 ещё одно тело даёт только $P_2$, при 40 — только $P_3$. Шесть общих тел не позволяют различить законы даже по полной тройке.

В каждой из двух решающих строк одно действие даёт выигрыш, три остальных дают ноль. В остальных пяти строках можно выбрать любое из четырёх действий. Поэтому на четырёх, пяти и шести телах закон определяют соответственно $3^2\cdot4^5=9216$, $2\cdot3\cdot4^5=6144$ и $4^5=1024$ правила. Это все $4^7=16384$ правила. **Среди 1024 оптимальных ровно одно требует образца лишь при двух массах** — оно останавливается во всех пяти свободных строках. В одном опыте нужен максимум один образец.

У этого правила 11 реализуемых листьев. В пяти из них закон единственен. Один из пяти, остановка при 36, охватывает сразу два тела (строки 5 и 8). Если дополнительно взять при 36 образец $P_1$, число однозначных листьев вырастет до шести, закон по-прежнему будет известен на тех же шести телах.

**Отрицательный случай.** Даже если после массы разрешено отказаться от заранее выбранной зоны, остановка нигде не улучшает её результат. Для $P_1,P_2,P_3$ пределы равны 4, 5 и 5. Например, $P_2$ при 40 даёт 3 и на $(4,3,3)$, и на $(6,3,1)$. Из этих двух троек только вторая исключает $L_0$. При 32 аналогичная потеря у $P_3$ на $(6,1,1)$ и $(4,3,1)$.

**Воспроизведение из корня на Node.js 22.23.4.** Для сравнения выполните также [прямой перебор из 3.07](#сверка-дерева-и-перебор-правил). Блок ниже строит тройки без чтения исходной таблицы тел, сверяет 28 ячеек выше и суммирует кратности по строкам. При каждом добавлении массы распределяем прежние правила по четырём действиям, учитывая число тел и число масс с отбором.

~~~bash
node --input-type=module <<'JS'
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
const bodies = []
for (const a of [4,6]) for (let b=1;b<=3;b++) for (let c=1;c<=b;c++)
  bodies.push({mass:4*(a+b+c), outcome:[0,a,b,c], common:b===c})
const masses = [...new Set(bodies.map(w => w.mass))].sort((a,b) => a-b)
const actions = [0,1,2,3]
function cell(m,j) {
  const groups = Object.values(Object.groupBy(bodies.filter(w => w.mass===m),
    w => w.outcome[j]))
  const unique = groups.filter(g => g.every(w => !w.common))
  return {score:unique.flat().length, leaves:groups.length, unique:unique.length}
}
const grid = masses.map(m => actions.map(j => cell(m,j)))
const scores = grid.map(row => row.map(c => c.score))
const published = readFileSync('SURK-IX-v1.0/VALIDATION.md','utf8')
  .split('### Выбор зоны по массе 3.07')[1].split('**Оптимальность.**')[0]
  .split('\n').filter(s => /^\| \d+ \|/.test(s)).map(s => s.match(/\d+/g).map(Number))
assert.deepEqual(scores.map((row,i) => [masses[i],...row]),published)
const best = scores.map(row => actions.filter(j => row[j]===Math.max(...row)))
const forced = best.flatMap((js,i) => js.length===4 ? [] : [[masses[i],js]])
assert.deepEqual(forced,[[32,[2]],[40,[3]]])
assert.deepEqual(actions.map(j => scores.reduce((s,row) => s+Math.max(row[0],row[j]),0)),
  [4,4,5,5])
let counts = {0:[1]}
for (const row of scores) {
  const next = {}
  for (const [k,ways] of Object.entries(counts)) ways.forEach((n,t) => {
    for (const j of actions) {
      const bucket = next[+k+row[j]] ??= []
      const sampledMasses = t+Number(j!==0)
      bucket[sampledMasses] = (bucket[sampledMasses] ?? 0)+n
    }
  })
  counts = next
}
const totals = Object.fromEntries(Object.entries(counts).map(([k,ways]) =>
  [k,ways.reduce((s,n) => s+n,0)]))
assert.deepEqual(totals,{4:9216,5:6144,6:1024})
assert.deepEqual(Array.from(counts[6],n => n ?? 0),[0,0,1,15,90,270,405,243])
function tree(extra) {
  const chosen = grid.map((row,i) => row[masses[i]===36 ? extra : best[i][0]])
  return ['leaves','unique','score'].map(key => chosen.reduce((s,c) => s+c[key],0))
}
assert.deepEqual(tree(0),[11,5,6])
assert.deepEqual(tree(1),[12,6,6])
console.log(totals,forced,tree(0),tree(1))
JS
~~~

**Итог.** Состав оптимальных правил, их число и единственный минимум по числу масс с отбором совпали с полным перебором 3.07. Расхождений нет. В исходной библиотеке после массы доступен только $P_1$. Он нигде не увеличивает число тел с однозначным законом. Предел для произвольной длины истории и точного сброса обоснован вручную в 3.07.

**Осталось в 3.14.** По одному выводу за сессию проверить 3.06 (закон и тройка), 3.05–3.04 (окружение), 3.03–3.01 (погрешность, цена и однозначность).

### Закон и тройка по одной истории 3.06

31.12.2026 · [Постановка](FOUNDATIONS.md#306-что-остаётся-неизвестным-о-законе-при-известных-параметрах-тела) · [Контрпример](COUNTERMODELS.md#306-одно-тело-при-двух-законах) · [Прямой перебор](#306-законы-и-тройки-по-одной-истории)

**Вопрос.** Когда точный образец $P=\rho_1$ из первой зоны сокращает множество троек после измерения массы? Исключает ли он при этом какой-либо закон? В известном окружении оба показания относятся к одному исходному телу. Сравниваем только $L_0$ и $L_1$ из [2.05](CONCEPT.md#205-неизвестный-закон-и-пересмотр-вывода), без дополнительных свидетельств.

**Обратный расчёт.** Для каждой массы из [2.04](CONCEPT.md#204-когда-массы-и-образца-достаточно) и каждого $P\in\{4,6\}$ положим $s=M/4-P$ и найдём разность $d=\rho_2-\rho_3$. Поскольку $\rho_2=(s+d)/2$ и $\rho_3=(s-d)/2$, целочисленность и границы $1\le\rho_3\le\rho_2\le3$ равносильны условиям

$$
d\in\mathbb Z,\qquad 0\le d\le\min(s-2,6-s),\qquad d\equiv s\pmod 2.
$$

Каждое решение даёт ровно одну тройку при $L_1$. При $L_0$ допустимо только $d=0$. Когда известна одна масса, объединяем решения для обоих $P$. Эти множества троек не пересекаются, поскольку различаются первые координаты.

- Хотя бы одно решение есть ровно при $2\le s\le6$. Значит, для $P=4$ возможны $6\le M/4\le10$, для $P=6$ возможны $8\le M/4\le12$. Только в пересечении, при **32, 36 и 40**, каждое из двух показаний строго сокращает множество троек.
- Для любого совместимого $P$ нулевая разность допустима ровно при чётном $M/4$. Поэтому **на всех десяти реализуемых записях множество законов сохраняется**. При 28, 36 и 44 остаётся только $L_1$, при 24, 32, 40 и 48 остаются оба.
- Два решения $d=0$ и $d=2$ существуют только при $s=4$. В этих двух историях при расширении класса появляется вторая тройка. Из шести записей, возможных при $L_0$, остальные четыре сохраняют единственную тройку.

| Что однозначно известно после образца | Записи $(M,P)$ |
|---|---|
| И закон, и тройка | $(28,4)$, $(36,4)$, $(36,6)$, $(44,6)$ |
| Только тройка | $(24,4)$, $(32,6)$, $(40,4)$, $(48,6)$ |
| Ни закон, ни тройка | $(32,4)$, $(40,6)$ |
| Отказ от обоих выводов из-за несовместимости | $(24,6)$, $(28,6)$, $(44,4)$, $(48,4)$ |

**Отрицательный случай.** При $(32,6)$ имеем $s=2$, $d=0$. Единственная тройка $(6,1,1)$ совместима с обоими законами. При той же массе и $P=4$ получаем $(4,2,2)$ при обоих законах и $(4,3,1)$ только при $L_1$. Всего три пары закона и тела. Произвольное сочетание двух списков ответов добавило бы невозможную пару $(L_0,(4,3,1))$.

**Воспроизведение из корня на Node.js 22.23.4.** Решаем ограничения на $d$ без перебора исходных 18 пар. Из таблицы 2.04 берём только соответствие троек номерам строк. Сверяем оба множества ответов для семи масс и 14 пар показаний с таблицей 3.06, включая прочерки при отказе.

~~~bash
node --input-type=module <<'JS'
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
function table(file,section) {
  return readFileSync('SURK-IX-v1.0/'+file+'.md','utf8')
    .split('## '+section+'.')[1].split('\n###')[0].split('\n## ')[0]
    .split('\n').filter(line => /^\| \d+ \|/.test(line))
    .map(line => line.split('|').slice(1,-1).map(x => x.trim()))
}
const ids = new Map(table('CONCEPT','2.04').map(([id,t]) => [t,+id]))
assert.equal(ids.size,12)
function solve(M,P) {
  const s = M/4-P, pairs = []
  for (let d=s%2; d<=Math.min(s-2,6-s); d+=2) {
    const id = ids.get('$('+[P,(s+d)/2,(s-d)/2].join(',')+')$')
    assert.ok(id)
    if (d===0) pairs.push([0,id])
    pairs.push([1,id])
  }
  return pairs
}
function answers(pairs) {
  const column = i => [...new Set(pairs.map(pair => pair[i]))].sort((a,b) => a-b)
  const laws = column(0), bodies = column(1)
  return [laws.length ? '$'+laws.map(i => 'L_'+i).join(',')+'$' : '—',
    bodies.join(', ') || '—']
}
const rows = [], refined = [], refused = []
const both = [], bodyOnly = [], neither = []
for (let M=24;M<=48;M+=4) {
  const branches = [4,6].map(P => solve(M,P))
  const mass = answers(branches.flat())
  const row = [String(M),...mass]
  for (const [i,pairs] of branches.entries()) {
    const key = [M,[4,6][i]]
    const after = answers(pairs)
    row.push(...after)
    if (!pairs.length) { refused.push(key); continue }
    assert.equal(after[0],mass[0])
    if (after[1]!==mass[1]) refined.push(key)
    const laws = new Set(pairs.map(([law]) => law)).size
    const bodies = new Set(pairs.map(([,id]) => id)).size
    if (laws===1) {
      assert.equal(bodies,1)
      both.push(key)
    } else if (bodies===1) bodyOnly.push(key)
    else neither.push(key)
  }
  rows.push(row)
}
assert.deepEqual(rows,table('VALIDATION','3.06'))
assert.deepEqual(refined,[[32,4],[32,6],[36,4],[36,6],[40,4],[40,6]])
assert.deepEqual(refused,[[24,6],[28,6],[44,4],[48,4]])
assert.deepEqual(both,[[28,4],[36,4],[36,6],[44,6]])
assert.deepEqual(bodyOnly,[[24,4],[32,6],[40,4],[48,6]])
assert.deepEqual(neither,[[32,4],[40,6]])
assert.deepEqual(solve(32,6),[[0,7],[1,7]])
assert.deepEqual(solve(32,4),[[0,3],[1,3],[1,4]])
assert.deepEqual(solve(40,6),[[0,9],[1,9],[1,10]])
const summary = readFileSync('SURK-IX-v1.0/VALIDATION.md','utf8')
  .split('### Закон и тройка по одной истории 3.06')[1].split('**Отрицательный случай.**')[0]
  .split('\n').filter(line => line.startsWith('| ')).slice(1)
  .map(line => line.split('|')[2].trim())
assert.deepEqual(summary,[both,bodyOnly,neither,refused].map(group =>
  group.map(key => '$('+key.join(',')+')$').join(', ')))
console.log({refined,refused,both,bodyOnly,neither})
JS
~~~

**Итог.** Расхождений с 3.06 нет. На шести записях из десяти множество троек строго сокращается. На четырёх из этих шести оно становится одноэлементным. Вывод о законах относится к реализуемым показаниям первой зоны. В [отдельном опыте 3.07](#выбор-зоны-по-массе-307) образцы из других зон могут исключить $L_0$.

**Осталось в 3.14.** По одному выводу за сессию проверить 3.05–3.04 (окружение) и 3.03–3.01 (погрешность, цена и однозначность).

### Совпадение показаний в неизвестном окружении 3.05

31.12.2026 · [Условия опыта](FOUNDATIONS.md#305-внутренняя-проба-и-неизвестное-окружение) · [Два мира с одной записью](COUNTERMODELS.md#305-одна-запись-при-разных-массах) · [Исходный перебор](#305-внутренняя-проба-и-неизвестное-окружение)

**Что должно совпасть.** В одной точке сравниваем полный вектор поля и точный образец из первой зоны. Для двух разных тел с одинаковым $P$ равенство записей равносильно
$$
\mathbf b'-\mathbf b=(M-M')\mathbf u.
$$
Здесь каждый вклад должен быть допустим для соответствующего тела. Поперечные составляющие обязаны совпасть. Например, при массах 24 и 32 вклады $(8,1,0)$ и $(0,0,0)$ в координатах с первой осью вдоль $\mathbf u$ уравнивают первые координаты показаний, но векторы остаются разными.

**Известное окружение.** Общий известный вклад вычитается. При фиксированном $P$ в $X_0$ получаем три разные массы $4P+8,4P+16,4P+24$. В $X_1$ к $4P$ прибавляются $8,12,16,16,20,24$. Повтор 16 даёт по одной неразличимой паре при каждом $P$ — строки 3 и 4, 9 и 10 из [2.04](CONCEPT.md#204-когда-массы-и-образца-достаточно).

**Неизвестный радиальный вклад.** Пусть каждое тело допускает одно и то же непустое множество $D$ вкладов вдоль $\mathbf u$. В двух возможных мирах вклады могут различаться. Тогда пара с равным $P$ имеет общую запись ровно при наличии в $D$ двух значений с разностью по модулю $|M-M'|$. Для нулевой разности достаточно одного значения. В $X_0$ разность 8 скрывает четыре пары строк $(1,3),(3,6),(7,9),(9,12)$, а 16 — ещё две пары $(1,6),(7,12)$. В $X_1$ две пары равной массы сохраняются при любом таком $D$.

| Разности из числа 8 и 16, встречающиеся в $D$ | Пар тел с общей записью в $X_0$ | Наборов из 511 |
|---|---:|---:|
| Ни одной | 0 | 77 |
| Только 8 | 4 | 122 |
| Только 16 | 2 | 48 |
| Обе | 6 | 264 |

**Независимый подсчёт 77 наборов.** Разобьём девять вкладов исходного перебора на группы, внутри которых разности кратны 8. Между группами запрещённых разностей нет.

- В ряду $-16,-8,0,8,16,24$ между выбранными позициями нужно оставлять как минимум две свободные. Можно не брать ни одной позиции, выбрать одну шестью способами или две шестью способами (три пары с расстоянием 3, две с расстоянием 4 и одна с расстоянием 5). Три позиции не помещаются. Всего 13 вариантов.
- Из $-0{,}5$ и $7{,}5$ можно взять не более одного значения. Получаем три варианта.
- Вклад 4 можно включить или пропустить.

Исключив полностью пустой выбор, получаем $13\cdot3\cdot2-1=77$ наборов, на которых поле и образец гарантируют восстановление в $X_0$. Это число относится только к указанным девяти вкладам.

**Отрицательный случай.** При $D=\{0,8\}$ запись $(32,4)$ дают строка 1 с вкладом 8 и строка 3 с вкладом 0. Если вклад известен, в каждом случае остаётся одна тройка. При $D=\{0,24\}$ поле $z=48$ допускает массы 24 и 48, но у этих тел разные образцы. Величина разброса вкладов сама по себе не решает вопрос о восстановлении.

**Воспроизведение из корня на Node.js 22.23.4.** Строим тела из диапазонов плотностей. Для каждой неупорядоченной пары напрямую сравниваем показания при всех допустимых сочетаниях вкладов до первого совпадения. Сверяем с критерием для каждой пары отдельно и с числом пар в восьми строках 3.05. Чтобы работать с целыми числами, удваиваем массы и вклады.

~~~bash
node --input-type=module <<'JS'
import {readFileSync} from 'node:fs'
import assert from 'node:assert/strict'
const text = readFileSync('SURK-IX-v1.0/VALIDATION.md','utf8')
const original = text.split('\n## 3.05.')[1].split('\n## 3.06.')[0]
const values = JSON.parse(original.match(/^const values = (\[.*\])$/m)[1]).map(b => 2*b)
assert.deepEqual(values,[-32,-16,-1,0,8,15,16,32,48])
const bodies = []
for (const P of [4,6]) for (let b=1;b<=3;b++) for (let c=1;c<=b;c++)
  bodies.push({id:bodies.length+1,P,m:8*(P+b+c),small:b===c})
const classes = [bodies.filter(x => x.small),bodies]
assert.deepEqual(classes.map(xs => xs.length),[6,12])
function direct(x,y,D) {
  if (x.P!==y.P) return false
  for (const b of D) for (const c of D) if (x.m+b===y.m+c) return true
  return false
}
function compare(xs,D,gaps) {
  const hits = []
  for (const [i,x] of xs.entries()) for (const y of xs.slice(i+1)) {
    const hit = direct(x,y,D)
    assert.equal(hit,x.P===y.P && gaps.has(Math.abs(x.m-y.m)))
    if (hit) hits.push([x.id,y.id])
  }
  return hits
}
const histogram = [0,0,0,0], counts = new Map()
for (let mask=1;mask<2**values.length;mask++) {
  const D = values.filter((_,i) => mask & (1<<i))
  const gaps = new Set(D.flatMap(b => D.map(c => Math.abs(b-c))))
  const [small,large] = classes.map(xs => compare(xs,D,gaps))
  const index = Number(gaps.has(16))+2*Number(gaps.has(32))
  assert.equal(small.length,[0,4,2,6][index])
  assert.ok(large.length>=2)
  if (D.length===1) assert.deepEqual(large,[[3,4],[9,10]])
  if (index===1) assert.deepEqual(small,[[1,3],[3,6],[7,9],[9,12]])
  if (index===2) assert.deepEqual(small,[[1,6],[7,12]])
  histogram[index]++
  counts.set(D.map(b => b/2).join(','),[small.length,large.length])
}
assert.deepEqual(histogram,[77,122,48,264])
const summary = text.split('\n### Совпадение показаний в неизвестном окружении 3.05')[1]
  .split('**Независимый подсчёт')[0].split('\n').filter(line => /^\| [^|]+ \| \d+ \|/.test(line))
assert.deepEqual(summary.map(line => line.split('|').slice(2,4).map(Number)),
  histogram.map((n,i) => [[0,4,2,6][i],n]))
const published = original.split('\n').filter(s => s.startsWith('| $X_'))
assert.equal(published.length,8)
for (const [k,line] of published.entries()) {
  const [label,set,,,joint] = line.split('|').slice(1).map(s => s.trim())
  const i = Math.floor(k/4), key = ['0','0,8','0,16','0,24'][k%4]
  assert.equal(label,'$X_'+i+'$')
  assert.equal(set,'$\\{'+key+'\\}$')
  assert.equal(joint,String(counts.get(key)[i]))
}
function answers(z,P,D) {
  return classes[0].filter(x => x.P===P && D.some(b => x.m+2*b===2*z)).map(x => x.id)
}
assert.deepEqual(answers(32,4,[8]),[1])
assert.deepEqual(answers(32,4,[0]),[3])
assert.deepEqual(answers(32,4,[0,8]),[1,3])
assert.deepEqual(answers(48,4,[0,24]),[1])
assert.deepEqual(answers(48,6,[0,24]),[12])
console.log({histogram,sets:counts.size})
JS
~~~

**Итог.** Критерий совпал с прямым сравнением на всех 511 наборах в обоих классах. Расхождений с 3.05 нет. Вывод о разностях 8 и 16 требует общего радиального набора для всех тел $X_0$. Доказательство для произвольного такого множества и условие для векторов остаются ручными.

**Осталось в 3.14.** По одному выводу за сессию проверить 3.04 (внешний отклик при известном окружении) и 3.03–3.01 (погрешность, цена и однозначность).

### Свойства по внешнему полю 3.04

31.12.2026 · [Постановка](FOUNDATIONS.md#304-что-определяет-внешний-отклик-при-известном-окружении) · [Контрпример](COUNTERMODELS.md#304-разные-тела-с-одним-внешним-полем) · [Исходный перебор](#304-что-определяет-внешний-отклик-при-известном-окружении)

**Граница проверки.** Принимаем условия 3.04. Сферическая симметрия задана, окружение известно, его вклад вычтен. В точке с известным $r>R$ модуль поля равен $GM/r^2$, поэтому точное показание и масса определяют друг друга. Образца нет. Проверяем, какие сведения о тройке можно получить в каждом из двух классов [2.04](CONCEPT.md#204-когда-массы-и-образца-достаточно).

**От показания к ответу.** Перечислим все таблицы двоичных ответов наблюдателя, задавая по биту на каждую реализуемую массу. Каждая таблица задаёт свойство тел подстановкой их масс. Две разные таблицы расходятся хотя бы на одном теле, поскольку каждая включённая масса реализуется. Для сравнения переберём все свойства на телах и для каждого найдём массы, при которых встречаются оба ответа. Проверим для каждого свойства, что подходящая таблица существует ровно тогда, когда список неоднозначных масс пуст.

| Класс | Всего свойств | Нет неоднозначных масс | Одна | Две | Три |
|---|---:|---:|---:|---:|---:|
| $W_0$ | 64 | 16 | 32 | 16 | 0 |
| $W_1$ | 4096 | 128 | 896 | 1920 | 1152 |

Проверим числа независимо. В группе из $n$ тел одной массы два назначения битов постоянны, остальные $2^n-2$ дают неоднозначность. Вклад группы запишем как $2+(2^n-2)t$. При перемножении вкладов коэффициент при $t^k$ считает свойства с ровно $k$ неоднозначными массами. В $W_0$ размеры групп равны $1,2,2,1$, в $W_1$ — $1,1,3,2,3,1,1$ в порядке возрастания массы. Отсюда получаем $16(1+t)^2$ и $128(1+t)(1+3t)^2$. Свободные члены дают числа свойств, определимых на всём классе.

**Отдельное показание.** Единственная тройка остаётся в $W_0$ при 24 и 48, в $W_1$ при 24, 28, 44 и 48. При 36 в $W_1$ возможны $(4,3,2)$ и $(6,2,1)$. Ни одну координату нельзя установить точно, но разность $d=\rho_2-\rho_3$ равна 1 у обоих тел. Вопрос «равна ли $d$ единице?» разрешим на всём $W_1$. Ответ положителен при 28, 36 и 44. В $W_0$ эти массы невозможны, а $d$ всегда равна нулю.

**Отрицательный случай.** При 32 тройки $(4,2,2)$ и $(6,1,1)$ принадлежат обоим классам и различаются во всех координатах. В $W_1$ дополнительно допустима $(4,3,1)$. Поэтому по полю нельзя гарантировать даже ответ на вопрос «равны ли две внешние плотности?» в $W_1$. Он неоднозначен ровно при 32 и 40, где возможны $d=0$ и $d=2$.

**Линейные свойства.** Для независимой проверки возьмём группу массы 40. В обоих классах разность троек $(6,2,2)-(4,3,3)=(2,-1,-1)$ требует $2a=b+c$ для определимости $a\rho_1+b\rho_2+c\rho_3$. В $W_1$ разность $(6,3,1)-(6,2,2)=(0,1,-1)$ требует ещё $b=c$. В $W_0$ из первого условия и $\rho_2=\rho_3$ следует значение $aM/4$. В $W_1$ оба условия дают $a=b=c$ и то же значение. Это доказывает достаточность на всех массах для произвольных вещественных коэффициентов.

**Воспроизведение из корня на Node.js 22.23.4.** Строим тела из диапазонов плотностей в порядке 2.04. Номер строки служит только для сверки. Битовые маски нумеруют таблицы на массах и свойства на телах отдельно. Сравниваем также состав групп и разности с таблицей 3.04.

~~~bash
node --input-type=module <<'JS'
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
const text = readFileSync('SURK-IX-v1.0/VALIDATION.md','utf8')
const bodies = []
for (const a of [4,6]) for (let b=1;b<=3;b++) for (let c=1;c<=b;c++)
  bodies.push({id:bodies.length+1, p:[a,b,c], m:4*(a+b+c), d:b-c})
const classes = [bodies.filter(x => x.d===0),bodies]
const values = xs => [...new Set(xs)].sort((a,b) => a-b)
const group = (xs,m) => xs.filter(x => x.m===m)
const masses = xs => values(xs.map(x => x.m))
const format = xs => xs.join(', ') || '—'
const rows = masses(bodies).map(m => [String(m),
  ...classes.map(xs => format(group(xs,m).map(x => x.id))),
  format(values(group(bodies,m).map(x => x.d)))])
const original = text.split('\n## 3.04.')[1].split('\n### ')[0]
const cells = line => line.split('|').slice(1,-1).map(x => x.trim())
assert.deepEqual(rows,original.split('\n').filter(s => /^\| \d+ \|/.test(s)).map(cells))
const summary = []
for (const [i,xs] of classes.entries()) {
  const ms = masses(xs)
  const byMass = new Set()
  for (let table=0;table<2**ms.length;table++) {
    let property = 0
    for (const [j,x] of xs.entries())
      if (table & (1<<ms.indexOf(x.m))) property |= 1<<j
    byMass.add(property)
  }
  assert.equal(byMass.size,2**ms.length)
  const hist = [0,0,0,0]
  for (let f=0;f<2**xs.length;f++) {
    const yes = new Set(), no = new Set()
    xs.forEach((x,j) => (f & (1<<j) ? yes : no).add(x.m))
    const k = [...yes].filter(m => no.has(m)).length
    assert.equal(byMass.has(f),k===0)
    assert.ok(k<hist.length)
    hist[k]++
  }
  assert.deepEqual(hist,i===0 ? [16,32,16,0] : [128,896,1920,1152])
  summary.push(['$W_'+i+'$',String(2**xs.length),...hist.map(String)])
  const ambiguous = f => ms.filter(m => values(group(xs,m).map(f)).length>1)
  assert.deepEqual(ms.filter(m => group(xs,m).length===1),i===0 ? [24,48] : [24,28,44,48])
  for (const j of [0,1,2])
    assert.deepEqual(ambiguous(x => x.p[j]),i===0 ? [32,40] : [32,36,40])
  assert.deepEqual(ambiguous(x => x.d),i===0 ? [] : [32,40])
  assert.deepEqual(ambiguous(x => x.d===0),i===0 ? [] : [32,40])
  assert.deepEqual(ambiguous(x => x.d===1),[])
  assert.deepEqual(masses(xs.filter(x => x.d===1)),i===0 ? [] : [28,36,44])
}
const section = text.split('\n### Свойства по внешнему полю 3.04')[1].split('\n~~~bash')[0]
assert.deepEqual(summary,section.split('\n').filter(s => s.startsWith('| $W_')).map(cells))
console.log(summary)
JS
~~~

**Итог.** Для всех 4160 двоичных свойств двух классов наличие таблицы ответов по массе совпало с постоянством при равной массе. Расхождений с 3.04 нет. Переход от поля к массе и вывод для вещественных коэффициентов обоснованы вручную. Проверка ограничена статическим полем в известном окружении.

**Осталось в 3.14.** По одному выводу за сессию проверить 3.03–3.01 (погрешность, цена и однозначность).

### Границы погрешности одной пробы 3.03

31.12.2026 · [Условия опыта](FOUNDATIONS.md#303-устойчивость-к-погрешности-одной-пробы) · [Контрпримеры на границе](COUNTERMODELS.md#303-общие-записи-на-границе) · [Исходная сверка](#303-устойчивость-к-погрешности-одной-пробы)

**Независимое восстановление.** В $W_0$ тройка имеет вид $(P,t,t)$, где $P\in\{4,6\}$, $t\in\{1,2,3\}$ и $M=4P+8t$. Рассмотрим два отдельных опыта. Одна проба точна, для другой допустимы все вещественные показания в замкнутом интервале заданной погрешности. Требуется точная тройка для каждой реализуемой записи.

- При точном $P$ число $(\widehat M-4P)/8$ отличается от целого $t$ не более чем на $\varepsilon_M/8$. Если $\varepsilon_M<4$, ближайшее целое единственно и равно $t$.
- При точном $M$ число $(\widehat P-4)/2$ отличается от бита $(P-4)/2$ не более чем на $\varepsilon_P/2$. Если $\varepsilon_P<1$, ближайшее целое восстанавливает этот бит. Получаем $P$, затем $t=(M-4P)/8$.

**Почему неравенства строгие.** При $\varepsilon_M=4$ запись $(28,4)$ оставляет $t=1$ и $t=2$. При $\varepsilon_P=1$ запись $(32,5)$ оставляет $(4,2,2)$ и $(6,1,1)$. Показание 5 разрешено, хотя истинная плотность образца не бывает равна 5. При любом большем допуске те же записи остаются возможными. В то же время $(24,4)$ в $W_0$ остаётся однозначной на обеих границах. В $W_1$ уже при нулевой ошибке неоднозначны $(32,4)$ и $(40,6)$.

**Прямая проверка по показаниям.** Зафиксируем точное показание. Для каждого тела отметим начало и конец интервала второй пробы. В каждой отмеченной точке и между соседними точками отберём все допустимые тела. На открытом промежутке состав ответов постоянен, вне крайних точек он пуст. Концы включены, поэтому проверяем и совпадение в единственной точке. Для каждого допуска берём наибольшее число разных троек на одной записи.

| Класс | Проба с ошибкой | Допуски, начиная с нуля | Максимум троек соответственно |
|---|---|---|---|
| $W_0$ | $M$ | 0, 4, 8 | 1, 2, 3 |
| $W_0$ | $P$ | 0, 1 | 1, 2 |
| $W_1$ | $M$ | 0, 2, 4, 6, 8 | 2, 3, 4, 5, 6 |
| $W_1$ | $P$ | 0, 1 | 2, 3 |

Между указанными допусками действует значение у левого конца, после последнего — последнее значение. Действительно, порядок концов может измениться только при встрече правого конца одного интервала с левым концом другого. Это происходит при половине расстояния между их центрами. В момент встречи общая точка уже допустима и при дальнейшем расширении сохраняется. При нулевом допуске отдельно учитываются совпадающие центры.

**Воспроизведение из корня на Node.js 22.23.4.** Строим тела в порядке [2.04](CONCEPT.md#204-когда-массы-и-образца-достаточно). В каждом опыте проверяем все значения допуска из таблицы, по одному представителю каждого промежутка и одно значение выше последней границы. Сверяем все первые совпадения из 3.03 и знаки ошибок в обеих контрмоделях. В вычислениях используются только целые числа и точно представимые двоичные дроби.

~~~bash
node --input-type=module <<'JS'
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
const text = readFileSync('SURK-IX-v1.0/VALIDATION.md','utf8')
const bodies = []
for (const P of [4,6]) for (let b=1;b<=3;b++) for (let c=1;c<=b;c++)
  bodies.push({id:bodies.length+1,M:4*(P+b+c),P,small:b===c})
const classes = [bodies.filter(x => x.small),bodies]
const unique = xs => [...new Set(xs)].sort((a,b) => a-b)
const cells = xs => xs.flatMap((x,i) => i ? [(xs[i-1]+x)/2,x] : [x])
function scan(groups,q,e) {
  const shared = []
  let max = 0
  for (const [r,group] of groups) {
    const ends = unique(group.flatMap(x => [x[q]-e,x[q]+e]))
    for (const z of cells(ends)) {
      const ids = group.filter(x => Math.abs(x[q]-z)<=e).map(x => x.id)
      max = Math.max(max,ids.length)
      if (ids.length>1) shared.push([ids,q==='M' ? [z,r] : [r,z]])
    }
  }
  return {max,shared}
}
const original = text.split('\n## 3.03.')[1].split('\n### ')[0]
const published = original.split('\n').filter(s => /^\| (Масса|Плотность образца) \|/.test(s))
assert.equal(published.length,2)
const examples = readFileSync('SURK-IX-v1.0/COUNTERMODELS.md','utf8')
  .split('\n## 3.03.')[1].split('\n## 3.04.')[0].split('\n')
  .filter(line => line.startsWith('| Точн')).map(line => line.split('|').map(s => s.trim()))
assert.equal(examples.length,4)
const summary = []
for (const [i,xs] of classes.entries()) for (const q of ['M','P']) {
  const exact = q==='M' ? 'P' : 'M'
  const groups = Map.groupBy(xs,x => x[exact])
  const cuts = unique([...groups.values()].flatMap(g =>
    g.flatMap(x => g.map(y => Math.abs(x[q]-y[q])/2))))
  const maxima = cuts.map(e => scan(groups,q,e).max)
  summary.push(['$W_'+i+'$','$'+q+'$',cuts.join(', '),maxima.join(', ')])
  const limit = cuts[maxima.findIndex(n => n>1)]
  for (const e of [...cells(cuts),cuts.at(-1)+1]) {
    const {max} = scan(groups,q,e)
    assert.equal(max,maxima[cuts.findLastIndex(t => t<=e)])
    assert.equal(max===1,i===0 && e<(q==='M' ? 4 : 1))
  }
  const hits = scan(groups,q,limit).shared.sort(([a],[b]) => a[0]-b[0])
  if (i===1) {
    assert.equal(limit,0)
    assert.deepEqual(hits,[[[3,4],[32,4]],[[9,10],[40,6]]])
    continue
  }
  const row = published[q==='M' ? 0 : 1].split('|').map(s => s.trim())
  assert.equal(row[2],'$'+exact+'$')
  assert.equal(row[5],'$\\varepsilon_'+q+'<'+limit+'$')
  assert.equal(row[6],hits.map(([ids,pair]) =>
    ids.join(' и ')+' при $('+pair.join(',')+')$').join(', '))
  const label = q==='M' ? 'Точный образец' : 'Точная масса'
  const witnesses = examples.filter(row => row[1]===label)
  assert.deepEqual(witnesses.map(row => +row[2]),hits[0][0])
  for (const [, ,id,triple,truth,error,observed] of witnesses) {
    const x = xs.find(w => w.id===+id)
    const t = (x.M-4*x.P)/8
    assert.equal(triple,'$('+[x.P,t,t].join(',')+')$')
    assert.equal(truth,'$('+[x.M,x.P].join(',')+')$')
    const delta = hits[0][1][q==='M' ? 0 : 1]-x[q]
    assert.equal(Math.abs(delta),limit)
    assert.equal(error,'$'+(delta>0 ? '+' : '')+delta+'$ по '+(q==='M' ? 'массе' : 'плотности'))
    assert.equal(observed,'$('+hits[0][1].join(',')+')$')
  }
  const record = {M:24,P:4}
  const candidates = groups.get(record[exact]).filter(x => Math.abs(x[q]-record[q])<=limit)
  assert.deepEqual(candidates.map(x => x.id),[1])
}
const section = text.split('\n### Границы погрешности одной пробы 3.03')[1].split('\n~~~bash')[0]
const table = section.split('\n').filter(line => line.startsWith('| $W_'))
  .map(line => line.split('|').slice(1,-1).map(s => s.trim()))
assert.deepEqual(summary,table)
console.log(summary)
JS
~~~

**Итог.** Расхождений с 3.03 нет. В $W_0$ на границе ошибки массы получены четыре общие записи, на границе ошибки образца — две. Пороги относятся к раздельным опытам на конечных классах. Одновременные ошибки не рассмотрены. Обоснование для вещественных допусков ручное.

**Осталось в 3.14.** По одному выводу за сессию проверить 3.02 (цена и достаточность набора) и 3.01 (однозначность восстановления).

### Минимальная цена набора проб 3.02

31.12.2026 · [Условия выбора](FOUNDATIONS.md#302-самый-дешёвый-достаточный-набор-проб) · [Минимальность и цена](COUNTERMODELS.md#302-минимальность-и-цена) · [Исходный перебор](#302-самый-дешёвый-достаточный-набор-проб)

**Независимый подсчёт.** Выбираем один набор точных проб до наблюдения. На [телах 2.04](CONCEPT.md#204-когда-массы-и-образца-достаточно) все требуемые тройки различны. Если несколько тел дают одну запись, единственный ответ на ней будет верен максимум для одного из них. Этот предел достижим, если для каждой записи выбрать любое из совместимых тел. Число записей равно числу тел ровно тогда, когда восстановление гарантировано. Для каждого набора посчитаем записи без перебора пар.

| Набор | Цена | Записей в $W_0$ на 6 телах | В $W_1$ на 12 телах | На строках 1 и 7 |
|---|---:|---:|---:|---:|
| $\varnothing$ | 0 | 1 | 1 | 1 |
| $\{M\}$ | 1 | 4 | 7 | 2 |
| $\{P\}$ | 2 | 2 | 2 | 2 |
| $\{M,P\}$ | 3 | 6 | 10 | 2 |

Без проб запись одна. В $W_0$ при каждом $P$ масса принимает три значения $4P+8t$ для $t=1,2,3$. Два ряда вместе дают четыре разные массы, а с указанием $P$ получаем шесть записей. В $W_1$ при каждом $P$ сумма двух внешних плотностей принимает пять значений от 2 до 6. Получаем семь разных масс и десять совместных записей.

**Цена и допустимость.** Внутренняя проба занимает $1/12<1/10$ объёма. Если выбраны обе пробы, массу измеряем до отбора. В $W_0$ только обе пробы вместе дают шесть записей. Минимум равен $1+2=3$. При бюджете 2 решение отсутствует, хотя нет одной пары, пропущенной всеми доступными наборами. Такая пара имела бы одинаковые $M$ и $P$ и осталась бы неразличимой при бюджете 3. В $W_1$ уже полная библиотека даёт меньше записей, чем тел. Удаление пробы не увеличит число записей, поэтому повышение бюджета не поможет.

**Отрицательный случай.** На строках 1 и 7 и массы, и показания образца различны. Оба одиночных набора минимальны по включению. Только масса даёт минимальную цену 1. Необходимость каждого элемента внутри набора не исключает более дешёвой замены.

**Воспроизведение из корня на Node.js 22.23.4.** Строим тройки из диапазонов 2.04. Для каждой записи с $n$ телами добавляем $n(n-1)/2$ пропущенных пар и сверяем сумму с таблицей 3.02. Достаточность проверяем по числу записей до ограничения бюджета.

~~~bash
node --input-type=module <<'JS'
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
const text = readFileSync('SURK-IX-v1.0/VALIDATION.md','utf8')
const bodies = []
for (const P of [4,6]) for (let b=1;b<=3;b++) for (let c=1;c<=b;c++)
  bodies.push({id:bodies.length+1,M:4*(P+b+c),P,small:b===c})
const classes = [bodies.filter(x => x.small),bodies,bodies.filter(x => [1,7].includes(x.id))]
assert.deepEqual(classes.map(xs => xs.length),[6,12,2])
const costs = {M:1,P:2}
const options = ['','M','P','MP'].map(name => {
  const probes = [...name]
  const cost = probes.reduce((s,q) => s+costs[q],0)
  const volume = Number(probes.includes('P'))
  assert.ok(10*volume<=12)
  const stats = classes.map(xs => {
    const groups = Map.groupBy(xs,x => probes.map(q => x[q]).join(','))
    const missed = [...groups.values()].reduce((s,g) => s+g.length*(g.length-1)/2,0)
    return {size:groups.size,missed,ok:groups.size===xs.length}
  })
  const label = name ? '$\\{'+probes.join(',')+'\\}$' : '$\\varnothing$'
  return {name,probes,cost,volume,stats,label}
})
const table = part => part.split('\n').filter(s => s.startsWith('| $\\'))
  .map(s => s.split('|').slice(1,-1).map(x => x.trim()))
const old = text.split('\n## 3.02.')[1].split('\n### ')[0]
const audit = text.split('\n### Минимальная цена набора проб 3.02')[1].split('\n~~~bash')[0]
assert.deepEqual(table(old),options.map(o =>
  [o.label,String(o.cost),o.volume ? '$1/12$' : '0',...o.stats.map(s => String(s.missed))]))
assert.deepEqual(table(audit),options.map(o =>
  [o.label,String(o.cost),...o.stats.map(s => String(s.size))]))
function choices(i,B) {
  const good = options.filter(o => o.stats[i].ok && o.cost<=B)
  const minimal = good.filter(o => !good.some(t =>
    t!==o && t.probes.every(q => o.probes.includes(q))))
  const best = good.filter(o => good.every(t => o.cost<=t.cost))
  return [minimal.map(o => o.name),best.map(o => [o.name,o.cost])]
}
assert.deepEqual(choices(0,2),[[],[]])
assert.deepEqual(choices(0,3),[['MP'],[['MP',3]]])
assert.deepEqual(choices(1,Infinity),[[],[]])
assert.deepEqual(choices(2,3),[['M','P'],[['M',1]]])
console.log(options.map(o => [o.name,o.cost,...o.stats.map(s => s.size)]))
JS
~~~

**Итог.** Число пропущенных пар совпало с перебором во всех 12 случаях. Расхождений с 3.02 нет. Вывод о цене ограничен библиотекой из двух проб и ценами 2.04.

### Однозначность восстановления 3.01

31.12.2026 · [Критерий](FOUNDATIONS.md#301-однозначность-восстановления-при-известном-законе) · [Два разных ответа](COUNTERMODELS.md#301-два-тела-с-одной-массой-и-одинаковым-образцом) · [Исходная сверка](#301-однозначность-восстановления-при-известном-законе)

**Проверка критерия.** Рассмотрим отношение из пар $(O(w),T(w))$. Если показания определяют ответ, две пары с одним первым компонентом обязаны иметь одинаковый второй. Обратно, при этом условии отношение задаёт функцию на образе $O$, поскольку у каждой реализуемой записи есть хотя бы один прообраз. Разные миры с одним ответом допустимы. Вне образа ответов нет. Это согласуется с [invariant_value](../SURK-III-v1.0/formal/surk/Reconstruction.v#L31). Для вычисления единственного ответа требуется способ его извлечения.

**Обратная задача для 2.04.** По записи $(M,P)$ восстанавливаем все тройки без поиска по таблице. Для $P\in\{4,6\}$ положим $s=M/4-P$. Если $s$ не целое, запись невозможна. Из $1\le\rho_3\le\rho_2\le3$ и $\rho_2=s-\rho_3$ получаем точные границы

$$
\max(1,s-3)\le\rho_3\le\lfloor s/2\rfloor.
$$

Каждое целое $c$ в этих границах даёт допустимую тройку $(P,s-c,c)$ в $W_1$, и каждая такая тройка получается ровно один раз. В $W_0$ дополнительно требуется $2c=s$, что даёт формулу $c=(M-4P)/8$ только при допустимом целом $c$. Пустой диапазон, отсутствие подходящего $c$ или недопустимое $P$ означают отказ.

| Класс | Записей без ответа | С одной тройкой | С двумя тройками |
|---|---:|---:|---:|
| $W_0$ | 8 | 6 | 0 |
| $W_1$ | 4 | 8 | 2 |

Здесь проверены семь масс от 24 до 48 с шагом 4 и оба значения $P$ в каждом классе. В $W_0$ при каждом $P$ подходят только суммы 2, 4 и 6. В $W_1$ для сумм от 2 до 6 число ответов равно соответственно 1, 1, 2, 1, 1.

**Отрицательный случай.** При $(32,4)$ и $(40,6)$ сумма равна 4. В $W_1$ совместимы $(P,2,2)$ и $(P,3,1)$. Выбор первого совпадения зависит от порядка просмотра и не гарантирует правильного ответа. В $W_0$ при тех же показаниях остаётся только $(P,2,2)$. При $(28,4)$ в $W_0$ требуется отказ, хотя в $W_1$ единственный ответ равен $(4,2,1)$.

**Воспроизведение из корня на Node.js 22.23.4.** Для каждой записи сравниваем все решения неравенств с прямым отбором строк [2.04](CONCEPT.md#204-когда-массы-и-образца-достаточно). Дополнительно сравниваем первый ответ в прямом и обратном порядке просмотра и сверяем состав неоднозначных пар с 3.01.

~~~bash
node --input-type=module <<'JS'
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
const read = name => readFileSync('SURK-IX-v1.0/'+name+'.md','utf8')
const cells = line => line.split('|').slice(1,-1).map(x => x.trim())
const rows = read('CONCEPT').split('\n## 2.04.')[1].split('\n## 2.05.')[0]
  .split('\n').filter(line => /^\| \d+ \|/.test(line)).map(cells)
  .map(([id,triple,flag,M,P]) => ({id:+id,triple,small:flag==='да',M:+M,P:+P}))
function solve(M,P,small) {
  const s = M/4-P
  if (![4,6].includes(P) || !Number.isInteger(s)) return []
  const answers = []
  for (let c=Math.max(1,s-3);c<=Math.floor(s/2);c++)
    if (!small || 2*c===s) answers.push('$('+[P,s-c,c].join(',')+')$')
  return answers
}
const summary = [], audit = []
for (const [i,xs] of [rows.filter(x => x.small),rows].entries()) {
  const counts = [0,0,0], conflicts = []
  let seen = 0
  for (let M=24;M<=48;M+=4) for (const P of [4,6]) {
    const answers = solve(M,P,i===0)
    const matches = xs.filter(x => x.M===M && x.P===P)
    assert.deepEqual(answers.sort(),matches.map(x => x.triple).sort())
    assert.ok(answers.length<=2)
    counts[answers.length]++
    seen += matches.length
    if (!answers.length) continue
    const first = xs.find(x => x.M===M && x.P===P)
    const last = xs.findLast(x => x.M===M && x.P===P)
    assert.equal(first.triple===last.triple,answers.length===1)
    if (answers.length===2)
      conflicts.push(first.id+' и '+last.id+' при $('+M+','+P+')$')
    if (i===0) {
      const t = (M-4*P)/8
      assert.deepEqual(answers,['$('+[P,t,t].join(',')+')$'])
    }
  }
  assert.equal(seen,xs.length)
  assert.deepEqual(counts,i===0 ? [8,6,0] : [4,8,2])
  const label = '$W_'+i+'$'
  audit.push([label,...counts.map(String)])
  summary.push([label,String(xs.length*(xs.length-1)/2),String(counts[1]+counts[2]),
    String(counts[1]),conflicts.join(', ') || 'нет'])
}
const text = read('VALIDATION')
const published = part => part.split('\n').filter(s => s.startsWith('| $W_')).map(cells)
assert.deepEqual(summary,published(text.split('\n## 3.01.')[1].split('\n~~~bash')[0]))
assert.deepEqual(audit,published(text.split('\n### Однозначность восстановления 3.01')[1]
  .split('\n~~~bash')[0]))
console.log(audit)
JS
~~~

**Итог.** Все множества ответов совпали с прямым отбором. Расхождений с 3.01 нет. В $W_0$ на каждой реализуемой записи можно вернуть первую совместимую тройку. В $W_1$ это правило не даёт гарантии на всём классе.

**Итог 3.14.** Завершены независимые проверки 3.01–3.13 на малой модели. Для 3.02 и 3.01 оценка N0 сохраняется. Доказательства IX остаются ручными с отдельными конечными проверками. [Заключение 3.15](../research/plan/03-research.md) и решение об объёме формализации открыты.

## Выборочный профиль Rocq после 3.15

[Решение автора и архитектура](PROOF_PLAN.md) · [Статусы и SHA](OBLIGATIONS.md) · [Подстановки](REUSE_AUDIT.md). Все пометки выше об отсутствии формализации относятся к моменту ручной проверки.

### I. Отбор и предел различения

| Утверждение | Типы в [Laws.v](formal/Laws.v) | Интерпретация и предел |
|---|---|---|
| I.1 · 2.05, 3.06 | initial_candidates, next_candidates, one_trajectory | Для E = Law × World, law = fst, x = начальное состояние пары. Поэлементные эквивалентности дают совпадение на каждом шаге и при квантификации по паре. Один исходный мир объясняет всю историю. Свидетельства не меняют исходную пару. |
| I.2 · 3.08 | retain_actual | Действительная пара в B, прежний путь верен, проба разрешена, модель предсказывает фактическое показание. Для однозначного ответа v из unique и этой пары следует v = T(e). Проверки адекватности физической модели здесь нет. |
| I.3 · 3.07–3.08 | predicted_iff, exclusion_iff, sole_law, informative_rejection | Прогноз берётся до измерения по всем доступным состояниям закона. Критерий работает и при ранее исключённом законе. Для прироста знания требуется прежний кандидат и оставшаяся пара. Для опыта по протоколу действие должно быть доступно всем оставшимся парам. |
| I.4, I.6 · 3.06 | resolved_iff, no_empty_answer, alternatives_exclusive, finite_cases | Различать D = S, image fst S и image T S. Единственность значения содержит свидетельство. Отсутствие ответа по одному вопросу не переносится на другой. Для произвольного D нет обещания разрешить трихотомию. |
| I.5 · 3.07 | adaptive_agreement, no_identification | Взять a = (L₀,w), b = (L₁,w), R = равенство, оба случая допустимы после общего префикса. Каждый конечный успешный вывод строится через ask и stop. Один и тот же выбор по общей истории, совпадение показаний и сохранение R исключают два правильных вывода. Незавершение гарантии не даёт. Сброс допустим при сохранении R. |

[Таблица 2.04 в Bodies.v](formal/Bodies.v) перечислена в порядке рукописи. Статические функции описывают показания **до** изъятия. При (32,6) остаётся одна тройка при двух законах (object_without_law), при 36 один закон при двух тройках (law_without_object). При (36,4) остаётся единственная пара (single_explanation). Для (28,6) оба показания по отдельности допускают L₁, вместе — пустота (incompatible_readings). При 32 и показании 3 во второй зоне остаётся только (L₁, строка 4) (held_out_second). В toggle_history инверсия состояния после шага исключает повтор прежнего бита. [Сценарий](checks/finite.mjs) строит тела из диапазонов независимо от литерала Rocq.

Без истинности сообщения применима [контрмодель c02](../SURK-V-v1.0/formal/Countermodels.v). При исключении фактической пары самим B её не вернёт никакая фильтрация. Если проба на общем теле возвращает сам закон, оба закона различаются за шаг. При одинаковом первом ответе, но переходе в состояние с меткой закона, различение возможно на втором шаге. Это ручные границы I.5, формализация оптимального дерева не заявляется.

<details>
<summary>Полные типы Rocq · Laws и Bodies · Check @ без сокращения параметров секций</summary>

~~~text
@initial_candidates
     : forall (E S Q Y : Type) (allowed : E -> S -> Q -> Prop) (readout : E -> S -> Q -> Y)
         (step : E -> S -> Q -> S) (B : E -> Prop) (x : E -> S),
       Epistemic.same (candidates allowed readout step B x nil) B
@one_trajectory
     : forall (E S Q Y : Type) (allowed : E -> S -> Q -> Prop) (readout : E -> S -> Q -> Y)
         (step : E -> S -> Q -> S) (B : E -> Prop) (x : E -> S) (h : list (Q * Y))
         (e : E),
       candidates allowed readout step B x h e <-> B e /\ path allowed readout step e (x e) h
@conditions_next
     : forall (E S Q Y : Type) (allowed : E -> S -> Q -> Prop) (readout : E -> S -> Q -> Y)
         (step : E -> S -> Q -> S) (x : E -> S) (h : list (Q * Y))
         (q : Q) (y : Y),
       conditions allowed readout step x (h ++ (q, y) :: nil) =
       (conditions allowed readout step x h ++
        test allowed readout (current step x h) q y :: nil)%list
@next_candidates
     : forall (E S Q Y : Type) (allowed : E -> S -> Q -> Prop) (readout : E -> S -> Q -> Y)
         (step : E -> S -> Q -> S) (B : E -> Prop) (x : E -> S) (h : list (Q * Y))
         (q : Q) (y : Y),
       Epistemic.same (candidates allowed readout step B x (h ++ (q, y) :: nil))
         (Epistemic.upd (candidates allowed readout step B x h)
            (test allowed readout (current step x h) q y))
@retain_actual
     : forall (E S Q Y : Type) (allowed : E -> S -> Q -> Prop) (readout : E -> S -> Q -> Y)
         (step : E -> S -> Q -> S) (B : E -> Prop) (x : E -> S) (h : list (Q * Y))
         (q : Q) (y : Y) (e : E),
       B e ->
       path allowed readout step e (x e) h ->
       allowed e (current step x h e) q ->
       readout e (current step x h e) q = y ->
       candidates allowed readout step B x (h ++ (q, y) :: nil) e
@predicted_iff
     : forall (E S Q Y : Type) (allowed : E -> S -> Q -> Prop) (readout : E -> S -> Q -> Y)
         (step : E -> S -> Q -> S) (B : E -> Prop) (L : Type) (law : E -> L)
         (x : E -> S) (h : list (Q * Y)) (q : Q) (y : Y) (l : L),
       Epistemic.image law (candidates allowed readout step B x (h ++ (q, y) :: nil)) l <->
       forecast allowed readout step B law x h q l y
@exclusion_iff
     : forall (E S Q Y : Type) (allowed : E -> S -> Q -> Prop) (readout : E -> S -> Q -> Y)
         (step : E -> S -> Q -> S) (B : E -> Prop) (L : Type) (law : E -> L)
         (x : E -> S) (h : list (Q * Y)) (q : Q) (y : Y) (l : L),
       ~ Epistemic.image law (candidates allowed readout step B x (h ++ (q, y) :: nil)) l <->
       ~ forecast allowed readout step B law x h q l y
@informative_rejection
     : forall (E S Q Y : Type) (allowed : E -> S -> Q -> Prop) (readout : E -> S -> Q -> Y)
         (step : E -> S -> Q -> S) (B : E -> Prop) (L : Type) (law : E -> L)
         (x : E -> S) (h : list (Q * Y)) (q : Q) (y : Y) (l : L) (e : E),
       Epistemic.image law (candidates allowed readout step B x h) l ->
       ~ forecast allowed readout step B law x h q l y ->
       candidates allowed readout step B x (h ++ (q, y) :: nil) e ->
       exists P : L -> Prop,
         Epistemic.knows law (candidates allowed readout step B x (h ++ (q, y) :: nil)) P /\
         ~ Epistemic.knows law (candidates allowed readout step B x h) P /\ P (law e)
@sole_law
     : forall (E S Q Y : Type) (allowed : E -> S -> Q -> Prop) (readout : E -> S -> Q -> Y)
         (step : E -> S -> Q -> S) (B : E -> Prop) (L : Type) (law : E -> L)
         (x : E -> S) (h : list (Q * Y)) (q : Q) (y : Y) (l : L),
       unique (Epistemic.image law (candidates allowed readout step B x (h ++ (q, y) :: nil)))
         l <->
       forecast allowed readout step B law x h q l y /\
       (forall k : L, forecast allowed readout step B law x h q k y -> l = k)
@adaptive_agreement
     : forall (E S Q Y : Type) (allowed : E -> S -> Q -> Prop) (readout : E -> S -> Q -> Y)
         (step : E -> S -> Q -> S) (L : Type) (policy : Z1.Strategy Q Y L)
         (a b : E) (R : S -> S -> Prop),
       (forall (s t : S) (q : Q),
        R s t ->
        allowed a s q ->
        allowed b t q -> readout a s q = readout b t q /\ R (step a s q) (step b t q)) ->
       forall (s t : S) (h : list (Q * Y)) (l k : L),
       R s t ->
       concludes allowed readout step policy a s h l ->
       concludes allowed readout step policy b t h k -> l = k
@no_identification
     : forall (E S Q Y : Type) (allowed : E -> S -> Q -> Prop) (readout : E -> S -> Q -> Y)
         (step : E -> S -> Q -> S) (L : Type) (law : E -> L) (policy : Z1.Strategy Q Y L)
         (a b : E) (R : S -> S -> Prop),
       (forall (s t : S) (q : Q),
        R s t ->
        allowed a s q ->
        allowed b t q -> readout a s q = readout b t q /\ R (step a s q) (step b t q)) ->
       forall (s t : S) (h : list (Q * Y)),
       R s t ->
       law a <> law b ->
       ~
       (concludes allowed readout step policy a s h (law a) /\
        concludes allowed readout step policy b t h (law b))
@no_empty_answer
     : forall (E : Type) (D : E -> Prop) (T : Type) (target : E -> T),
       empty_case D -> ~ resolves D target
@alternatives_exclusive
     : forall (E : Type) (D : E -> Prop),
       (empty_case D -> ~ (exists ! e : E, D e) /\ ~ several D) /\
       ((exists ! e : E, D e) -> ~ several D)
@finite_cases
     : forall (E : Type) (D : E -> Prop) (xs : list E),
       (forall e : E, D e -> List.In e xs) ->
       (forall e : E, D e \/ ~ D e) ->
       (forall e f : E, e = f \/ e <> f) -> empty_case D \/ (exists ! e : E, D e) \/ several D
@resolved_iff
     : forall (E : Type) (D : E -> Prop) (T : Type) (target : E -> T),
       resolves D target <->
       (exists e : E, D e) /\ (forall a b : E, D a -> D b -> target a = target b)
fits_record
     : forall (l : Law) (w : Body) (m p : nat),
       survivors (recordMP m p) (l, w) <-> prior (l, w) /\ mass w = m /\ sample w = p
object_without_law
     : let D := survivors (recordMP 32 6) in
       unique (Epistemic.image snd D) (6, 1, 1) /\
       several (Epistemic.image fst D) /\ ~ resolves D fst
mass_only
     : forall (l : Law) (w : Body) (m : nat),
       survivors ((Weigh, m) :: nil) (l, w) <-> prior (l, w) /\ mass w = m
law_without_object
     : let D := survivors ((Weigh, 36) :: nil) in
       unique (Epistemic.image fst D) L1 /\
       several (Epistemic.image snd D) /\ ~ resolves D snd
single_explanation
     : unique (survivors (recordMP 36 4)) (L1, (4, 3, 2))
incompatible_readings
     : Epistemic.image fst (survivors ((Weigh, 28) :: nil)) L1 /\
       Epistemic.image fst (survivors ((First, 6) :: nil)) L1 /\
       empty_case (survivors (recordMP 28 6))
held_out_second
     : unique (survivors ((Weigh, 32) :: (Second, 3) :: nil)) (L1, (4, 3, 1))
toggle_history
     : let D :=
         candidates (fun (_ : unit) (_ : bool) (_ : unit) => True)
           (fun (_ : unit) (s : bool) (_ : unit) => s)
           (fun (_ : unit) (s : bool) (_ : unit) => negb s) (fun _ : unit => True)
           (fun _ : unit => false)
         in
       D ((tt, false) :: (tt, true) :: nil)%list tt /\
       ~ D ((tt, false) :: (tt, false) :: nil)%list tt
~~~

</details>

### II. Сохранение будущих ответов

**Интерфейс.** История имеет тип H, продолжение C, требуемый ответ A. Допустимая область задана предикатом legal на H × C. Для ограничений на будущее это может быть вся область, включая случаи, требующие отказа. В профиле 3.13 оцениваются только десять реализуемых входов. Исполнитель d получает пару (mem h, c). Память M содержит весь доступный след прошлого. Наблюдатель заранее выбирает общую программу и неизменяемую базу. Представление меняет функция encode из M в N.

| Цель | Формальные результаты | Что проверять в LSM-S |
|---|---|---|
| II.1 · 3.10 | [Memory](formal/Memory.v), future_profile. [Reset](formal/Reset.v), future_sample, sample_list, answer_projection | Для произвольных множеств миров после двух историй V-T08 применяется ко всем предикатам на значении пробы. В таблице цель — исходная тройка, проба — первая плотность. Фильтр равенства образцу даёт в точности элементы второго списка, совпадающие с проекцией пар направления I. |
| II.1 · порядок | ordered_filter, order_matters | Совпадение принадлежности даёт равные списки при фильтрации одной таблицы по значениям. Даже два разных порядка одних и тех же двух значений уже опровергают перенос без такой конвенции. |
| II.2 | agreement_iff, correct_sufficient, must_distinguish, lost_bit | Если общее допустимое продолжение требует разных ответов, стирание различия несовместимо с правильной выдачей. Хранение одного забытого бита в управлении меняет mem. |
| II.3 | unique_answers, merge_criterion, transport_decoder, irreversible_safe | Сравнить прежние ответы на каждой паре, которую объединит преобразование. Обратимость на достижимых записях достаточна для переноса старого декодера. Если ответ зависит только от продолжения, допустимо необратимо стереть всё прошлое. |
| II.3 · получение ответа | finite_decoder_iff, search_exact | При точном конечном перечислении допустимых входов, разрешимом равенстве ключей и запасном значении можно построить новый декодер поиском по списку. Требования на ответ вне образа этим не задаются. |
| II.4 | state_bound | В списке без повторов каждая пара либо равна, либо имеет свидетельство различия. Для различных историй достаточно своего общего продолжения на каждую пару. Отсюда NoDup списка состояний и нижняя граница длины любого его покрытия. |
| II.5 · 3.10 | keep_sample | При массах 32, 36, 40 различаются истории с образцами 4 и 6. Общее сообщение о равенстве внешних плотностей соответственно истинно, ложно, истинно. Это отдельное продолжение. Реализация с одним полем и её цена остаются в ручном профиле. |
| II.5 · 3.13 | ten_inputs, membership, distinct_answers, five_masses, common_sample, five_states | Из 12 троек получены десять разных пар. Любая тройка непустого ответа восстанавливает вход. При каждом P из 4 и 6 допустимы пять масс. Успех на всех входах требует пяти различимых состояний до поступления P. Не доказана достаточность пяти состояний для иных требований. |
| II.5 · 3.13 | reset_bound, two_of_ten | При единственном доступном состоянии успешные входы инъективно проецируются на P. Список таких входов без повторов имеет длину не более двух. Первый ответ дополнительно ограничивает успех, поэтому оценка сохраняется для двух правильных выдач. |

**Что именно даёт сжатие.** Информационная достаточность — функциональность цели по ключу на допустимой области. unique_answers даёт единственное значение в Prop для каждого достижимого ключа. Это слабее предоставления функции в Type. В конечном профиле существование функции в Prop доказано отдельно от определения search в Type. В общем профиле [V, image_decoder_iff](../SURK-V-v1.0/formal/Revision.v) требует дополнительный оператор описания для декодера на образе, а [VI, representative_decoder_exact](../SURK-VI-v1.0/formal/Profiles.v) использует предоставленного представителя. Глобальный выбор не вводился. Вычисление search требует исполнимых данных, сравнения, функций памяти и цели. Конечный список для поиска должен быть общим для всех входов. Стоимость его подготовки, доступа и перебора не оценена. При ограничении ресурсов нужен отдельный анализ.

**Граница сброса.** В two_of_ten отношение output имеет только аргументы P и второй список. Оно однозначно там, где определено. Сведения о массе не поступают через запись или её остаток, часы, длительность вычисления, остатки бюджета, регистры, управляющее состояние, адрес возврата, журнал, изменяемую базу, выбор участка, повторный вход, длину или содержание прежнего вывода. Исчерпание ресурсов может сорвать исполнение без сигнала, меняющего ответ. Из этих условий и детерминизма в [3.13](FOUNDATIONS.md#313-потеря-доступа-к-записи-между-пробами) вручную следует однозначность output. Это граница между семантикой машины и теоремой. Если доступен хотя бы прежний список, его первый элемент возвращает массу. Тогда можно вычислить required для всех десяти пар. Достижимость двух успехов с конкретными тактами, включая контроль расходов, остаётся в прежней проверке. Доля совпадений не задаёт вероятность.

**Контроль соответствия.** Сценарий [finite.mjs](checks/finite.mjs) строит 18 пар закона и тела, проверяет пять свидетельств первой сессии, десять входов, по пять непустых различных списков для двух образцов и три конфликта для Q. Рукопись, контрмодели и все 26 прежних блоков сохранены без повторения аудита 3.14.

<details>
<summary>Полные типы Rocq · Memory и Reset · Check @ без сокращения параметров секций</summary>

~~~text
@future_profile
     : forall (H W T F : Type) (after : H -> W -> Prop) (target : W -> T)
         (probe : W -> F) (h k : H),
       Epistemic.same (Epistemic.image (Epistemic.joint target probe) (after h))
         (Epistemic.image (Epistemic.joint target probe) (after k)) <->
       (forall test : F -> Prop,
        Epistemic.same (answers after target probe h test) (answers after target probe k test))
@ordered_filter
     : forall (T : Type) (table : list T) (f g : T -> bool),
       (forall t : T, List.In t (List.filter f table) <-> List.In t (List.filter g table)) ->
       List.filter f table = List.filter g table
order_matters
     : (forall b : bool, List.In b (true :: false :: nil) <-> List.In b (false :: true :: nil)) /\
       (true :: false :: nil)%list <> (false :: true :: nil)%list
@agreement_iff
     : forall (H C A M : Type) (legal : H * C -> Prop) (goal : H * C -> A) (mem : H -> M),
       sufficient legal goal mem <->
       (forall (h k : H) (c : C),
        legal (h, c) -> legal (k, c) -> mem h = mem k -> goal (h, c) = goal (k, c))
@correct_sufficient
     : forall (H C A M : Type) (legal : H * C -> Prop) (goal : H * C -> A)
         (mem : H -> M) (d : M * C -> A),
       correct legal goal mem d -> sufficient legal goal mem
@unique_answers
     : forall (H C A M : Type) (legal : H * C -> Prop) (goal : H * C -> A) (mem : H -> M),
       sufficient legal goal mem <->
       (forall z : M * C,
        Profiles.observed (past mem) snd legal z ->
        exists ! a : A, Joint.graph (past mem) snd goal legal z a)
@must_distinguish
     : forall (H C A M : Type) (legal : H * C -> Prop) (goal : H * C -> A)
         (mem : H -> M) (d : M * C -> A) (h k : H),
       correct legal goal mem d -> separates legal goal h k -> mem h <> mem k
@state_bound
     : forall (H C A M : Type) (legal : H * C -> Prop) (goal : H * C -> A)
         (mem : H -> M) (d : M * C -> A) (hs : list H),
       correct legal goal mem d ->
       List.NoDup hs ->
       (forall h k : H, List.In h hs -> List.In k hs -> h = k \/ separates legal goal h k) ->
       List.NoDup (ListDef.map mem hs) /\
       (forall states : list M,
        List.incl (ListDef.map mem hs) states -> length hs <= length states)
@search_exact
     : forall (H C A M : Type) (legal : H * C -> Prop) (goal : H * C -> A)
         (mem : H -> M) (eqkey : forall x y : M * C, {x = y} + {x <> y})
         (fallback : A) (xs : list (H * C)),
       (forall x : H * C, List.In x xs <-> legal x) ->
       sufficient legal goal mem -> correct legal goal mem (search goal mem eqkey fallback xs)
@finite_decoder_iff
     : forall (H C A M : Type) (legal : H * C -> Prop) (goal : H * C -> A) (mem : H -> M),
       (forall x y : M * C, {x = y} + {x <> y}) ->
       A ->
       forall xs : list (H * C),
       (forall x : H * C, List.In x xs <-> legal x) ->
       sufficient legal goal mem <-> exists d : M * C -> A, correct legal goal mem d
@transport_decoder
     : forall (H C A M N : Type) (legal : H * C -> Prop) (goal : H * C -> A)
         (mem : H -> M) (encode : M -> N) (recover : N -> M) (d : M * C -> A),
       (forall (h : H) (c : C), legal (h, c) -> recover (transformed mem encode h) = mem h) ->
       correct legal goal mem d ->
       correct legal goal (transformed mem encode)
         (fun z : N * C => d (recover (fst z), snd z))
@merge_criterion
     : forall (H C A M N : Type) (legal : H * C -> Prop) (goal : H * C -> A)
         (mem : H -> M) (encode : M -> N) (d : M * C -> A),
       correct legal goal mem d ->
       sufficient legal goal (transformed mem encode) <->
       (forall (h k : H) (c : C),
        legal (h, c) ->
        legal (k, c) ->
        transformed mem encode h = transformed mem encode k -> d (mem h, c) = d (mem k, c))
@reset_bound
     : forall (H C A : Type) (goal : H * C -> A) (output : C -> A -> Prop)
         (successes : list (H * C)) (continuations : list C),
       List.NoDup successes ->
       List.incl (ListDef.map snd successes) continuations ->
       (forall (c : C) (a b : A), output c a -> output c b -> a = b) ->
       (forall x : H * C, List.In x successes -> output (snd x) (goal x)) ->
       (forall x y : H * C,
        List.In x successes ->
        List.In y successes -> snd x = snd y -> goal x = goal y -> x = y) ->
       length successes <= length continuations
lost_bit
     : let D := fun _ : bool * unit => True in
       let g := fst in
       ~ (exists d : unit * unit -> bool, correct D g (fun _ : bool => tt) d) /\
       correct D g (fun h : bool => h) fst
irreversible_safe
     : correct (fun _ : bool * bool => True) snd (fun _ : bool => tt) snd /\
       ~ exists recover : unit -> bool, forall b : bool, recover tt = b
input_eq
     : forall x y : nat * nat, {x = y} + {x <> y}
ten_inputs
     : List.NoDup trials /\
       trials =
       ((24, 4)
        :: (28, 4)
           :: (32, 4)
              :: (36, 4)
                 :: (40, 4) :: (32, 6) :: (36, 6) :: (40, 6) :: (44, 6) :: (48, 6) :: nil)%list
membership
     : forall (w : Bodies.Body) (x : nat * nat),
       List.In w (required x) <-> List.In w Bodies.bodies /\ input w = x
answer_projection
     : forall (m p : nat) (w : Bodies.Body),
       List.In w (required (m, p)) <->
       Epistemic.image snd (Bodies.survivors (Bodies.recordMP m p)) w
distinct_answers
     : forall x y : nat * nat, valid x -> required x = required y -> x = y
five_masses
     : forall p : nat, List.In p (4 :: 6 :: nil) -> length (masses p) = 5
common_sample
     : forall m p : nat, List.In m (masses p) -> valid (m, p)
@five_states
     : forall (M : Type) (mem : nat -> M) (d : M * nat -> list Bodies.Body) (p : nat),
       List.In p (4 :: 6 :: nil) ->
       correct valid required mem d ->
       List.NoDup (ListDef.map mem (masses p)) /\
       (forall states : list M,
        List.incl (ListDef.map mem (masses p)) states -> 5 <= length states)
two_of_ten
     : forall (output : nat -> list Bodies.Body -> Prop) (successes : list (nat * nat)),
       List.NoDup successes ->
       List.incl successes trials ->
       (forall (p : nat) (a b : list Bodies.Body), output p a -> output p b -> a = b) ->
       (forall x : nat * nat, List.In x successes -> output (snd x) (required x)) ->
       length successes <= 2
@keep_sample
     : forall (M : Type) (mem : nat * nat -> M) (d : M * bool -> list (nat * nat * nat))
         (m : nat),
       correct possible_extra extra mem d ->
       List.In m (32 :: 36 :: 40 :: nil) -> mem (m, 4) <> mem (m, 6)
future_sample
     : forall m n : nat,
       Epistemic.same
         (Epistemic.image (Epistemic.joint (fun w : Bodies.Body => w) Bodies.sample)
            (after_mass m))
         (Epistemic.image (Epistemic.joint (fun w : Bodies.Body => w) Bodies.sample)
            (after_mass n)) <->
       (forall test : nat -> Prop,
        Epistemic.same (answers after_mass (fun w : Bodies.Body => w) Bodies.sample m test)
          (answers after_mass (fun w : Bodies.Body => w) Bodies.sample n test))
sample_list
     : forall (m p : nat) (w : Bodies.Body),
       answers after_mass (fun v : Bodies.Body => v) Bodies.sample m (fun y : nat => y = p) w <->
       List.In w (required (m, p))
~~~

</details>
