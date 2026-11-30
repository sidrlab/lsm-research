import assert from 'node:assert/strict';

const worldCount = 4;
const masks = Array.from({ length: 1 << worldCount }, (_, index) => index);
const worlds = Array.from({ length: worldCount }, (_, index) => index);
const bit = (mask, index) => (mask >> index) & 1;

function profiles(tests) {
  return worlds.map(world => tests.reduce(
    (profile, test, index) => profile | (bit(test, world) << index), 0,
  ));
}

function finiteQuestions(names, arity) {
  const questions = new Set();
  for (let table = 0; table < (1 << (1 << arity)); table++) {
    questions.add(names.reduce(
      (question, name, world) => question | (bit(table, name) << world), 0,
    ));
  }
  return questions;
}

function constantOnFibers(question, names) {
  return worlds.every(left => worlds.every(right =>
    names[left] !== names[right] || bit(question, left) === bit(question, right),
  ));
}

let preserved = 0;
let grew = 0;
let compared = 0;
for (const a of masks) {
  for (const b of masks) {
    const oldNames = profiles([a, b]);
    const oldQuestions = finiteQuestions(oldNames, 2);
    for (const q of masks) {
      const extendedNames = profiles([a, b, q]);
      const extendedQuestions = finiteQuestions(extendedNames, 3);
      assert([...oldQuestions].every(question => extendedQuestions.has(question)));
      const equal = oldQuestions.size === extendedQuestions.size;
      assert.equal(equal, oldQuestions.has(q));
      if (equal) preserved++;
      else grew++;
      for (const question of masks) {
        assert.equal(oldQuestions.has(question), constantOnFibers(question, oldNames));
        assert.equal(extendedQuestions.has(question), constantOnFibers(question, extendedNames));
        compared++;
      }
    }
  }
}

console.log(JSON.stringify({ triples: preserved + grew, compared, preserved, grew, mismatches: 0 }, null, 2));
