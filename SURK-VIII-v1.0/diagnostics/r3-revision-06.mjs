// Диагностика И1 и И2 из экспертизы SURK-VIII 0.5. Не является доказательством.
import assert from 'node:assert/strict';

const parity = (x) => { let p = 0; for (; x; x &= x - 1) p ^= 1; return p; };
function independent(rows) {
  const basis = [];
  for (let x of rows) {
    for (const b of basis) x = Math.min(x, x ^ b);
    if (!x) return false;
    basis.push(x);
  }
  return true;
}

// И1: для каждого кандидата t есть политика, верная на всех целях и короткая на t.
function shortLeaf(n, installed) {
  const all = Array.from({ length: 2 ** n - 1 }, (_, i) => i + 1);
  const goals = all.filter((t) => !installed.has(t));
  assert(goals.length > 2 ** (n - 1));
  for (const t of goals) {
    const base = [];
    for (const y of all) if (!parity(y & t) && independent([...base, y])) base.push(y);
    assert.equal(base.length, n - 1);
    const extra = all.find((y) => parity(y & t));
    const leaves = new Map();
    let worst = 0;
    for (const g of goals) {
      const log = base.map((y) => parity(y & g));
      if (log.includes(1)) log.push(parity(extra & g));
      const key = log.join('');
      assert(!leaves.has(key), 'лист должен определять цель');
      leaves.set(key, g);
      worst = Math.max(worst, log.length);
      if (g === t) assert.equal(log.length, n - 1);
    }
    assert.equal(worst, n); // для той же политики трудна другая цель
  }
  return goals.length;
}

// И2: одинаковая игра с точным и приближённым обновлением.
const next = { i0: 'm0', i1: 'm0', m0: 'g', m1: 'g' };
function wins(cell, left, abstract) {
  if (left === 1 && cell.size < 2) return false; // H в средней фазе
  if (left === 0) return [...cell].every((w) => w === 'g');
  const image = new Set([...cell].map((w) => next[w]));
  if (abstract && image.has('m0')) image.add('m1');
  return wins(image, left - 1, abstract);
}

const i1 = [];
for (const n of [4, 5, 6]) {
  const installed = new Set(Array.from({ length: n }, (_, i) => 1 << i));
  i1.push({ n, candidates: shortLeaf(n, installed), shortReads: n - 1, worstReads: n });
}
const start = new Set(['i0', 'i1']);
const i2 = { exact: wins(start, 2, false), abstract: wins(start, 2, true) };
assert.deepEqual(i2, { exact: false, abstract: true });
console.log(JSON.stringify({ i1, i2 }, null, 2));
