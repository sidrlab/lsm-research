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
