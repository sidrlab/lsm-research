// Regression tests for universe entailment (PD-FINAL-R2, RV-R1-02).
// Run: node --test SURK-VIII-v1.0/tools/universe-graph.test.mjs
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { parseGraph, entails, localEdges, graphDiff } from './universe-graph.mjs';

const G = parseGraph(['a <= b', 'b < c', 'c <= d', 'e = f', 'p <= q'].join('\n'));
test('<= : direct, reflexive, Set bottom', () => {
  assert.ok(entails(G, null, 'a <= b'));
  assert.ok(entails(G, null, 'a <= a'));
  assert.ok(entails(G, null, 'Set <= z'));
  assert.ok(!entails(G, null, 'b <= a'));
});
test('< : needs a strict edge on the path', () => {
  assert.ok(entails(G, null, 'b < c'));
  assert.ok(entails(G, null, 'a < c'));
  assert.ok(entails(G, null, 'a < d'));
  assert.ok(!entails(G, null, 'a < b'));
  assert.ok(!entails(G, null, 'a < a'));
  assert.ok(!entails(G, null, 'Set < z'));
});
test('transitivity across mixed edges', () => {
  assert.ok(entails(G, null, 'a <= d'));
  assert.ok(!entails(G, null, 'd <= a'));
});
test('= requires two opposite non-strict paths', () => {
  assert.ok(entails(G, null, 'e = f'));
  assert.ok(entails(G, null, 'f = e'));
  assert.ok(entails(G, null, 'x = x'));
  // one-way path only: the R1 defect accepted these
  assert.ok(!entails(G, null, 'p = q'));
  assert.ok(!entails(G, null, 'a = d'));
  assert.ok(!entails(G, null, 'a = b'));
});
test('= with the reverse path supplied locally', () => {
  assert.ok(entails(G, localEdges(['q <= p']), 'p = q'));
});
test('continuation-line parsing', () => {
  const H = parseGraph(['u0 <= v0', '   < w0', 'Long.Name.u1', '<= v0'].join('\n'));
  assert.equal(H.skipped, 0);
  assert.ok(entails(H, null, 'u0 < w0'));
  assert.ok(entails(H, null, 'Long.Name.u1 <= v0'));
});
test('graphDiff detects a constraint present in one env only', () => {
  const A = parseGraph('s1 <= s2\nD.u0 <= s1'), B = parseGraph('s1 <= s2\ns2 <= s1\nD.u3 <= s2');
  const d = graphDiff(A, B, (x) => x.startsWith('D.'));
  assert.equal(d.shared_nonlocal, 2);
  assert.equal(d.a_in_b.not_entailed, 0);
  assert.equal(d.b_in_a.not_entailed, 1);
});
