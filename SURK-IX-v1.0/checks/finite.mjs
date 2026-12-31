// Independent enumeration of the formal witnesses from the bounds in 2.04.
import assert from 'node:assert/strict';

const bodies = [];
for (const a of [4, 6]) {
  for (let b = 1; b <= 3; ++b) {
    for (let c = 1; c <= b; ++c) bodies.push([a, b, c]);
  }
}
const mass = ([a, b, c]) => 4 * (a + b + c);
const prior = bodies.flatMap(w => (w[1] === w[2] ? [0, 1] : [1]).map(l => [l, w]));
const after = (m, p, zone = 0) => prior.filter(([, w]) => mass(w) === m)
  .filter(([, w]) => p === undefined || w[zone] === p);
const witnesses = [after(32, 6), after(36), after(36, 4), after(28, 6), after(32, 3, 1)];
assert.equal(prior.length, 18);
assert.deepEqual(witnesses.map(rows => rows.map(([l, w]) => [l, bodies.indexOf(w) + 1])),
  [[[0, 7], [1, 7]], [[1, 5], [1, 8]], [[1, 5]], [], [[1, 4]]]);
console.log(JSON.stringify({ pairs: prior.length, witnesses }, null, 2));
