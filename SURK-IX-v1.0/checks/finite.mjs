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

const trials = [...new Set(bodies.map(w => JSON.stringify([mass(w), w[0]])))].map(s => JSON.parse(s));
const answers = (m, p) => bodies.filter(w => mass(w) === m && w[0] === p);
const groups = [4, 6].map(p => trials.filter(([, q]) => q === p).map(([m]) => answers(m, p)));
assert.equal(trials.length, 10);
for (const lists of groups) {
  assert.equal(lists.length, 5);
  assert(lists.every(list => list.length > 0));
  assert.equal(new Set(lists.map(list => JSON.stringify(list))).size, 5);
}
const conflicts = [...new Set(bodies.map(mass))].filter(m =>
  [true, false].some(q => [4, 6].every(p => answers(m, p).some(([, b, c]) => (b === c) === q))));
assert.deepEqual(conflicts, [32, 36, 40]);
console.log(JSON.stringify({ pairs: prior.length, witnesses, trials, conflicts }, null, 2));
