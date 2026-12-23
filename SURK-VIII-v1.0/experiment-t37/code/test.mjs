// Малые примеры, посчитанные вручную, и перекрёстные проверки двух точных решателей.
import test from 'node:test';
import assert from 'node:assert/strict';
import * as L from './lib.mjs';

const m = (...cs) => cs.reduce((a, c) => a | 1 << c, 0);
const run = (cs, n, name) => { const K = L.deduce(cs, (1 << n) - 1, 0, name); return [K.safe, K.mines]; };

test('x+y=1, y+z=1, x+z+w=1: w=1 выводит T37, но не S2', () => {
  const cs = [[m(0, 1), 1], [m(1, 2), 1], [m(0, 2, 3), 1]];
  assert.deepEqual(run(cs, 4, 'S2'), [0, 0]);
  assert.deepEqual(run(cs, 4, 'T37'), [0, m(3)]);
});
test('число 2 с двумя закрытыми соседями: обе мины выводит S1, но не T37', () => {
  assert.deepEqual(run([[m(0, 1), 2]], 2, 'S1'), [0, m(0, 1)]);
  assert.deepEqual(run([[m(0, 1), 2]], 2, 'T37'), [0, 0]);
});
test('вложенные числа: S2 выводит разность, S1 нет', () => {
  const eq = [[m(0, 1), 1], [m(0, 1, 2), 1]], two = [[m(0, 1), 1], [m(0, 1, 2, 3), 3]];
  assert.deepEqual(run(eq, 3, 'S1'), [0, 0]);
  assert.deepEqual(run(eq, 3, 'S2'), [m(2), 0]);
  assert.deepEqual(run(two, 4, 'S2'), [0, m(2, 3)]);
});
test('S2+T37 чередует правила', () => { // T37 даёт w=1, затем S1: x=z=0, y=1 и u=v=0
  const cs = [[m(0, 1), 1], [m(1, 2), 1], [m(0, 2, 3), 1], [m(3, 4, 5), 1]];
  assert.deepEqual(run(cs, 6, 'T37'), [0, m(3)]);
  assert.deepEqual(run(cs, 6, 'S2+T37'), [m(0, 2, 4, 5), m(1, 3)]);
});
test('поле 3×3, мина в углу 0, старт 8: автооткрытие оставляет одну клетку', () => {
  const B = L.makeBoard(3, 3), G = L.makeGame(B, m(0));
  assert.deepEqual(G.num, [0, 1, 0, 1, 1, 0, 0, 0, 0]);
  const O = L.open(G, 0, 8);
  assert.equal(O, B.full & ~1);
  for (const s of ['S1', 'S2', 'T37']) assert.equal(L.play(G, O, L.strategy(s)).det, B.full);
});
test('поле 1×5, мина 3, старт 0: ручной N', () => {
  // Открываются 0,1 (нули) и 2 (число 1). Мина 3 выводится сразу, 4 безопасна по общему числу.
  const B = L.makeBoard(1, 5), G = L.makeGame(B, m(3)), O = L.open(G, 0, 0);
  assert.equal(O, m(0, 1, 2));
  assert.deepEqual(L.minOpenings(G, O, B.full, L.strategy('S1')).N, [-1, -1, -1, 0, 0]);
});
test('поле 1×6 без автооткрытия и общего числа, мина 4, старт 0: N = 0,1,2,3', () => {
  const B = L.makeBoard(1, 6), G = L.makeGame(B, m(4), { auto: false, total: false });
  const r = L.play(G, 1, L.strategy('T37'));
  assert.equal(r.det, m(0, 1, 2, 3, 4)); // мина 4 непроходима, клетка 5 неизвестна
  assert.deepEqual(L.minOpenings(G, 1, r.det, L.strategy('T37')).N, [-1, 0, 1, 2, 3, -1]);
});
test('BigInt и Number дают один ответ', () => {
  const B = L.makeBoard(5, 5), rand = L.rng(11), big = x => BigInt(x);
  const C = { ...B, big: true, zero: 0n, full: big(B.full), bits: B.bits.map(big), nbr: B.nbr.map(big) };
  for (let i = 0; i < 300; i++) {
    const t = L.randomLayout(B, 2 + i % 5, 12, rand), G = L.makeGame(B, t), H = L.makeGame(C, big(t));
    for (const s in L.STRATEGIES) {
      const a = L.play(G, L.open(G, 0, 12), L.strategy(s)), b = L.play(H, L.open(H, 0n, 12), L.strategy(s));
      assert.equal(big(a.O), b.O); assert.equal(big(a.det), b.det);
    }
  }
});
test('перебор по компонентам равен прямому перебору на произвольных открытых множествах', () => {
  const B = L.makeBoard(5, 5), rand = L.rng(12);
  for (let k = 1; k <= 6; k++) {
    const all = L.combos(B, k), brute = L.bruteForce(all);
    for (let i = 0; i < 60; i++) {
      const t = all[rand(all.length)], G = L.makeGame(B, t);
      let O = 0;
      for (const c of L.cells(B, B.full & ~t)) if (rand(3) < 1 + i % 2) O |= B.bits[c];
      assert.deepEqual(L.exactComponents(G, O), brute(G, O));
    }
  }
});
test('орбиты: сумма весов и одинаковый ответ на образах', () => {
  const B = L.makeBoard(5, 5);
  for (const [k, total] of [[1, 24], [2, 276], [3, 2024], [4, 10626], [5, 42504]])
    assert.equal(L.orbits(B, k, 12).reduce((s, o) => s + o[1], 0), total);
  const all = L.combos(B, 2, B.bits[12]), layouts = all;
  const total = list => {
    const s = {};
    for (const [t, w] of list) {
      const G = L.makeGame(B, t), O = L.open(G, 0, 12);
      for (const [name, know, lay] of [['T37', L.strategy('T37'), null], ['S2', L.strategy('S2'), null], ['E', L.bruteForce(layouts), layouts]]) {
        const { N } = L.minOpenings(G, O, L.play(G, O, know).det, know, lay);
        for (const x of N) s[name + x] = (s[name + x] ?? 0) + w;
      }
    }
    return s;
  };
  assert.deepEqual(total(L.orbits(B, 2, 12)), total([...all].map(t => [t, 1])));
});
test('генератор: число мин, старт, повторяемость, равномерность', () => {
  const B = L.makeBoard(9, 9), a = L.rng(5), b = L.rng(5), f = Array(81).fill(0);
  for (let i = 0; i < 8000; i++) {
    const t = L.randomLayout(B, 10, 40, a);
    assert.equal(t, L.randomLayout(B, 10, 40, b));
    assert.equal(L.pop(t), 10);
    for (const c of L.cells(B, t)) f[c]++;
  }
  assert.equal(f[40], 0); // ожидание 1000, σ ≈ 30
  assert.ok(f.every((x, c) => c === 40 || Math.abs(x - 1000) < 160));
});
