// Universe graph utilities for tools/universe-audit.mjs (PD-FINAL-R2).
// Edges: a<=b weight 0, a<b weight 1, a=b as two weight-0 edges.
// Global graph (Print Universes after Require of all drafts): edges
// a<=b weight 0, a<b weight 1, a=b both ways. Set is the bottom level.
export function parseGraph(text) {
  const E = new Map(); let last = null, n = 0, skipped = 0;
  const add = (a, b, w) => { if (!E.has(a)) E.set(a, []); E.get(a).push([b, w]); n++; };
  for (const line of text.split('\n')) {
    let m = line.match(/^\s*(\S+)\s+(<=|<|=)\s+(\S+?)\s*;?\s*$/), a, op, b;
    if (m && !/^(<=|<|=)$/.test(m[1])) { [, a, op, b] = m; last = a; }
    else if ((m = line.match(/^\s*(<=|<|=)\s+(\S+?)\s*;?\s*$/)) && last) { a = last; [, op, b] = m; }
    else if ((m = line.match(/^\s*([^\s<=]+)\s*$/))) { last = m[1]; continue; } // long name on its own line
    else { if (line.trim()) skipped++; continue; }
    if (op === '=') { add(a, b, 0); add(b, a, 0); } else add(a, b, op === '<' ? 1 : 0);
  }
  return { E, edges: n, skipped };
}
// Does the graph G plus local edges `extra` entail constraint c?
//  x <= y : a path x ->* y (any weights); Set <= x always; x <= x.
//  x <  y : a path x ->* y containing at least one strict edge.
//  x =  y : BOTH x <= y and y <= x (two opposite non-strict paths).
// R2 fix (RV-R1-02): '=' previously returned true on a one-way path,
// because the path search accepted it before the two-direction check ran.
function reach(G, extra, x, y, strict) {
  if (!strict && (x === y || x === 'Set')) return true;
  const adj = (v) => [...(G?.E.get(v) ?? []), ...(extra?.get(v) ?? [])];
  const seen = new Set([`${x}|0`]); const q = [[x, 0]];
  while (q.length) {
    const [v, s] = q.shift();
    for (const [u, w] of adj(v)) {
      const t = s | w;
      if (u === y && (!strict || t)) return true;
      const k = `${u}|${t}`; if (!seen.has(k)) { seen.add(k); q.push([u, t]); }
    }
  }
  return false;
}
export function entails(G, extra, c) {
  const [x, op, y] = c.split(' ');
  if (op === '<=') return reach(G, extra, x, y, false);
  if (op === '<') return reach(G, extra, x, y, true);
  if (op === '=') return reach(G, extra, x, y, false) && reach(G, extra, y, x, false);
  throw new Error(`unknown universe relation in ${c}`);
}
// Compare two global graphs on the levels they share, excluding levels
// owned by the given draft libraries (their names are environment-local).
// For every edge of one graph between shared levels, check entailment in
// the other: a non-entailed edge means the environments impose different
// constraints on shared levels, so no cross-environment equivalence follows.
export function graphDiff(A, B, isLocal) {
  const lv = (G) => { const s = new Set(); for (const [a, es] of G.E) { s.add(a); for (const [b] of es) s.add(b); } return s; };
  const LA = lv(A), LB = lv(B);
  const shared = new Set([...LA].filter(x => LB.has(x) && !isLocal(x)));
  const one = (G, H) => { const miss = []; let n = 0;
    for (const [a, es] of G.E) { if (!shared.has(a)) continue;
      for (const [b, w] of es) { if (!shared.has(b)) continue; n++;
        if (!entails(H, null, `${a} ${w ? '<' : '<='} ${b}`)) miss.push(`${a} ${w ? '<' : '<='} ${b}`); } }
    return { edges: n, not_entailed: miss.length, sample: miss.slice(0, 20) }; };
  return { levels_a: LA.size, levels_b: LB.size, shared_nonlocal: shared.size,
    only_a_nonlocal: [...LA].filter(x => !LB.has(x) && !isLocal(x)).length,
    only_b_nonlocal: [...LB].filter(x => !LA.has(x) && !isLocal(x)).length,
    a_in_b: one(A, B), b_in_a: one(B, A) };
}
export function localEdges(cs) {
  const m = new Map(); const add = (a, b, w) => { if (!m.has(a)) m.set(a, []); m.get(a).push([b, w]); };
  for (const c of cs) { const [a, op, b] = c.split(' '); if (op === '=') { add(a, b, 0); add(b, a, 0); } else add(a, b, op === '<' ? 1 : 0); }
  return m;
}

