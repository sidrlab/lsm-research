# 4.04 · Конечная проверка переноса

[Карта](MAP.md#404-перенос-по-аналогии) · [Условия применения](ISSUES.md#а06-границы-сертификата-аналогии) · Снимок `7c085b1a37d86e803f51531908c680b5f2d441eb`, Node.js 22.23.5. Дополнительные проверки воспроизводятся из корня отдельно от девяти штатных сценариев.

## Что проверяет перебор III

В [штатном сценарии](../../SURK-III-v1.0/checks/surk-iii.mjs) для 18 графов на одной или двух вершинах проверяются 1124 отображения. В части III-T09 берутся две цели одинакового размера. Для каждой независимо ищется первый гомоморфизм. При отсутствии хотя бы одного проверка данной пары пропускается. Счётчик 42 601 учитывает успешные проверки обеих целей для истинной в источнике формулы и оценки из тестового набора. Он не измеряет долю покрытых целей. III-C02 проверяется отдельно.

Контроль к [4.04а](MAP.md#404-перенос-по-аналогии). У источника одна вершина с петлёй, у каждой цели две вершины. В первой цели петля только в 0, во второй только в 1. Подходящие образы различны. Добавление цели без петель разрушает покрытие и опровергает перенос утверждения о существовании петли на расширенное семейство.

~~~bash
node --input-type=module <<'JS'
import assert from 'node:assert/strict'
const images = loops => [0,1].filter(x => loops.includes(x))
const family = [[0],[1]]
assert.ok(family.every(h => images(h).length > 0))
assert.ok(![0,1].some(x => family.every(h => images(h).includes(x))))
assert.ok(![...family,[]].every(h => images(h).length > 0))
JS
~~~

## Один свидетель для двух показаний

По [литералу Bodies.v](../../SURK-IX-v1.0/formal/Bodies.v#L8) строим два графа [4.04б](MAP.md#404-перенос-по-аналогии). Для каждой пары меток ищем все вершины с обоими рёбрами. Сверяем их номера с отбором по [таблице 2.04](../../SURK-IX-v1.0/CONCEPT.md#204-когда-массы-и-образца-достаточно). Для каждого закона сверяем непустоту результата с принадлежностью показания прогнозу после массы. Включение рёбер проверяем до выбора массы, зоны и показания.

Единица счёта — тройка $(m,j,y)$. Для семи масс проверены два значения $P_1$ и по три для $P_2,P_3$. Каждая проверка относится к отдельному опыту, даже если две зоны дают одинаковое число. Вторая строка таблицы входит в первую.

| Охват | Оба закона | Только $L_1$ уже по массе | Только $L_1$ благодаря образцу | Пусто | Всего |
|---|---:|---:|---:|---:|---:|
| Все три варианта зоны после каждой массы в 3.07 | 18 | 12 | 2 | 24 | 56 |
| Девять опытов 3.08 | 10 | 4 | 2 | 4 | 20 |

В обеих строках два новых исключения $L_0$ при сохранении $L_1$ получаются для $(32,2,3)$ и $(40,3,1)$. Для них формула о наличии общего свидетеля истинна только в большем графе. Если считать всякое отсутствие $L_0$ после пробы новым опровержением, в 3.08 к этим двум случаям ошибочно добавятся четыре прежних исключения и четыре пустые записи.

~~~bash
node --input-type=module <<'JS'
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
const read = file => readFileSync('SURK-IX-v1.0/' + file, 'utf8')

// Строки рукописи задают допустимость и ответы прямого отбора.
const rows = read('CONCEPT.md').split('## 2.04.')[1].split('## 2.05.')[0]
  .split('\n').filter(s => /^\| \d+ \|/.test(s)).map(line => {
    const [id,a,b,c,m,p] = line.match(/\d+/g).map(Number)
    assert.equal(p,a)
    return {id, w:[a,b,c], m, in0:line.includes('| да |')}
  })
const base = rows.flatMap(r => (r.in0 ? [0,1] : [1]).map(l => ({l,r})))
assert.equal(base.length,18)

// Рёбра строим из троек Bodies.v до выбора опыта.
const literal = read('formal/Bodies.v').split('Definition bodies')[1].split('Definition mass')[0]
const bodies = [...literal.matchAll(/\((\d+),(\d+),(\d+)\)/g)].map(m => m.slice(1).map(Number))
assert.equal(bodies.length,12)
assert.deepEqual(bodies,rows.map(r => r.w))
const edges = [new Map(),new Map()]
for (const [i,[a,b,c]] of bodies.entries()) {
  assert.equal(rows[i].id,i+1)
  const values = new Set(['M/'+4*(a+b+c),'P1/'+a,'P2/'+b,'P3/'+c])
  if (b === c) edges[0].set(i+1,values)
  edges[1].set(i+1,values)
}
for (const [id,vs] of edges[0]) for (const v of vs) assert.ok(edges[1].get(id).has(v))
const masses = [...new Set(rows.map(r => r.m))].sort((a,b) => a-b)
const tests = [], held = [], rejected = []
for (const m of masses) for (const j of [1,2,3]) {
  const before = base.filter(({r}) => r.m === m)
  const forecast = [0,1].map(l => new Set(before.filter(e => e.l === l).map(e => e.r.w[j-1])))
  for (const y of (j === 1 ? [4,6] : [1,2,3])) {
    const possible = edges.map((graph,l) => {
      const ids = [...graph].filter(([,vs]) => vs.has('M/'+m) && vs.has('P'+j+'/'+y))
        .map(([id]) => id)
      const direct = base.filter(e => e.l === l && e.r.m === m && e.r.w[j-1] === y)
      assert.deepEqual(ids,direct.map(e => e.r.id))
      assert.equal(ids.length > 0,forecast[l].has(y))
      return ids.length > 0
    })
    const [a,b] = possible
    assert.ok(!a || b)
    const status = !b ? 'empty' : a ? 'both' : forecast[0].size ? 'new' : 'old'
    tests.push(status)
    if (j === 1 || (m === 32 && j === 2) || (m === 40 && j === 3)) {
      held.push(status)
      if (status === 'new') rejected.push([m,j,y])
    }
  }
}
const counts = xs => ['both','old','new','empty'].map(k => xs.filter(x => x === k).length)
assert.deepEqual(counts(tests),[18,12,2,24])
assert.deepEqual(counts(held),[10,4,2,4])
assert.deepEqual(rejected,[[32,2,3],[40,3,1]])
console.log('all',counts(tests),'held',counts(held),'new',rejected)
JS
~~~

## Повтор проверок IX-В

Три исходных блока [3.06–3.08](../../SURK-IX-v1.0/VALIDATION.md#306-законы-и-тройки-по-одной-истории) и три [независимые сверки 3.14](../../SURK-IX-v1.0/VALIDATION.md#отложенные-показания-308) проверяют в том числе 4096 общих ограничений на тело, $4^7$ правил выбора зоны и опубликованные прогнозы. Из 16 384 правил 1024 выделяют закон на всех шести телах с различными внешними плотностями. Из них одно берёт образец только при двух массах. Сравнение с произвольной длительностью опыта опирается на [аргумент об общей истории](MAP.md#404-перенос-по-аналогии).

~~~bash
set -eo pipefail
awk '/^## 3[.]06[.]/,/^## 3[.]09[.]/; /^### Отложенные показания 3[.]08/,/^### Совпадение показаний в неизвестном окружении 3[.]05/' SURK-IX-v1.0/VALIDATION.md |
  awk '/^~~~bash$/ {show=1; n++; next} /^~~~$/ {show=0} show; END {if (n!=6) exit 1}' |
  bash -e
~~~
