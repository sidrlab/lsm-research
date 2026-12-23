// Контроль кода (раздел 4 постановки): числа заменены чётностью, автооткрытие и ограничение на число мин сняты.
// T37 обязан совпасть с прямым перебором всех 2^n раскладок. Любое расхождение завершает процесс с ошибкой.
import assert from 'node:assert/strict';
import * as L from './lib.mjs';
import { pool } from './pool.mjs';

const T37 = L.strategy('T37');
let rand;
const everything = n => { const a = new Int32Array(2 ** n); for (let i = 0; i < a.length; i++) a[i] = i; return a; };

function compare(B, layouts, theta, O0, withN, stat, total) {
  const G = L.makeGame(B, theta, { parity: true, auto: false, total });
  const fits = total ? layouts[G.total] : layouts.all;
  const start = L.filterLayouts(G, fits, L.cells(B, O0));
  const brute = (g, O) => L.commonKnowledge(g, L.filterLayouts(g, start, L.cells(B, O)));
  assert.deepEqual(T37(G, O0), brute(G, O0));
  const a = L.play(G, O0, T37), b = L.play(G, O0, brute);
  assert.deepEqual(a, b);
  stat.cases++;
  const fresh = L.pop(a.det & ~O0);
  stat.determined += fresh;
  if (fresh) stat.nontrivial++;
  if (withN && fresh) {
    const x = L.minOpenings(G, O0, a.det, T37), y = L.minOpenings(G, O0, a.det, null, start);
    assert.deepEqual(x, y);
    stat.comparedN += fresh;
    stat.maxN = Math.max(stat.maxN, ...x.N);
  }
}
const randomOpen = (B, t, p) => L.cells(B, B.full & ~t).reduce((m, c) => rand(100) < p ? m | B.bits[c] : m, 0);

const BLOCKS = [
  // Буквально по постановке: старт — одна клетка. Здесь одно показание ничего не определяет.
  ['3×4, все раскладки, все одиночные старты', 3, 4, (B, go, list) => {
    for (const t of list) for (let c = 0; c < B.n; c++) if (!(t >> c & 1)) go(t, 1 << c, true);
  }],
  // Непустой контроль: произвольные начальные множества открытых клеток.
  ['3×3, все раскладки, все начальные множества', 3, 3, (B, go, list) => {
    for (const t of list) for (const O of list) if (!(t & O)) go(t, O, true);
  }],
  ['4×4, случайные раскладки и множества', 4, 4, (B, go) => {
    for (let i = 0; i < 1500; i++) { const t = rand(2 ** 16); go(t, randomOpen(B, t, 30 + 20 * (i % 3)), true); }
  }],
  ...[0, 1, 2, 3].map(part => [`5×5, случайные раскладки и множества, часть ${part + 1}`, 5, 5, (B, go) => {
    for (let i = 0; i < 10; i++) { const t = L.randomLayout(B, 3 + i % 6, 12, rand); go(t, randomOpen(B, t, 60) | 1 << 12, i % 4 === 0); }
  }]),
];

if (process.argv.length > 2) {
  const i = +process.argv[2], total = process.argv[3] === 'total', [name, h, w, body] = BLOCKS[i];
  rand = L.rng(20261224 + 100 * i + total);
  const B = L.makeBoard(h, w), list = everything(B.n);
  const stat = { name, total, cases: 0, nontrivial: 0, determined: 0, comparedN: 0, maxN: 0 };
  const lists = total ? [0, 1].map(p => list.filter(t => L.pop(t) % 2 === p)) : { all: list };
  body(B, (t, O, withN) => compare(B, lists, t, O, withN, stat, total), list);
  console.log(JSON.stringify(stat));
} else {
  // Долгие части 5×5 идут первыми.
  const jobs = BLOCKS.flatMap((_, i) => [[`${i}`, 'free'], [`${i}`, 'total']]).reverse();
  const blocks = (await pool(import.meta.filename, jobs)).reverse();
  for (const s of blocks) if (!s.name.includes('одиночные')) assert.ok(s.nontrivial > 0 && s.comparedN > 0);
  console.log(JSON.stringify({ result: 'совпадение', node: process.version, blocks }, null, 1));
}
