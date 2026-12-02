#!/usr/bin/env node
// PD-FINAL-R1 (RV-PD-06..09): universe-aware signature comparison.
// Replaces the invalid "strip @{...} and the constraint comment" test of
// ci-evidence.mjs (which deleted the universe context it should compare).
//
// Input: a ci-evidence.json whose diff[ref:cur] holds the full Check outputs
// (Set Printing Universes) before/after for every changed declaration, and
// optionally the current signatures.tsv(.gz) for a whole-snapshot census.
//
// Criterion for "equivalent modulo universe renaming" of a declaration:
//  (P) same polymorphism status (instance printed after the name or not);
//  (I) same instance arity; the bijection is POSITIONAL on the printed
//      instance (instance order is part of a polymorphic interface);
//  (T) type texts equal after renaming the bound levels (all other levels,
//      e.g. Stdlib globals, must match literally, incl. instances passed to
//      referenced constants);
//  (C) equal constraint sets (the "Normalized constraints" part) after
//      renaming.
// If (P),(I),(T) hold but (C) fails, the change is classified by direction:
//  GENERALIZED  cur constraints strictly contained in ref (more instantiations)
//  STRENGTHENED cur strictly contains ref (fewer instantiations)
//  INCOMPARABLE otherwise.
// Monomorphic declarations whose text mentions draft-global levels cannot be
// decided from Check output alone (global constraints are not printed); they
// are reported as MONO_GLOBAL_LEVELS and need the Print Universes diagnostic.
import { readFileSync, writeFileSync } from 'node:fs';
import { gunzipSync } from 'node:zlib';

const args = Object.fromEntries(process.argv.slice(2).map(a => {
  const m = a.match(/^--([^=]+)=(.*)$/); return m ? [m[1], m[2]] : [a, true];
}));
const ev = JSON.parse(readFileSync(args.evidence, 'utf8'));
const spec = args.diff ?? 'ref:cur';
const D = ev.diff[spec];
if (!D) throw new Error(`no diff ${spec}`);
const drafts = new Set((args.libs ?? '').split(',').filter(Boolean));

export function parse(text) {
  const t = text.replace(/\s+/g, ' ').trim();
  const colon = t.indexOf(' : ');
  const head = t.slice(0, colon);
  let rest = t.slice(colon + 3);
  const inst = head.match(/@\{([^}]*)\}$/);
  const name = inst ? head.slice(0, inst.index) : head;
  const instance = inst ? inst[1].trim().split(' ').filter(Boolean) : [];
  let comment = null;
  const ci = rest.lastIndexOf('(*');
  if (ci >= 0 && rest.trim().endsWith('*)')) { comment = rest.slice(ci + 2, rest.lastIndexOf('*)')).trim(); rest = rest.slice(0, ci).trim(); }
  let binders = [], constraints = [], raw = null;
  if (comment) {
    const parts = comment.split('Normalized constraints:');
    raw = (parts[1] ?? parts[0]).trim();
    const m = raw.match(/^\{([^}]*)\}\s*\|?=?\s*(.*)$/);
    if (m) {
      binders = m[1].trim().split(' ').filter(Boolean);
      const cs = m[2].trim();
      const re = /(\S+) (<=|<|=) (\S+)/g; let x;
      while ((x = re.exec(cs))) constraints.push(`${x[1]} ${x[2]} ${x[3]}`);
    }
  }
  return { name, poly: instance.length > 0, instance, type: rest, binders, constraints, comment: raw };
}

function rename(s, map) {
  return s.replace(/[A-Za-z_][\w']*(?:\.[\w']+)*\.\d+/g, tok => map.get(tok) ?? tok);
}
const draftLevel = (tok) => { const m = tok.match(/^(.*)\.(\d+)$/); return m && drafts.has(m[1].split('.')[0]); };

export function compare(before, after) {
  const A = parse(before), B = parse(after);
  const r = { poly: [A.poly, B.poly], arity: [A.instance.length, B.instance.length] };
  if (A.poly !== B.poly) return { ...r, cls: 'POLY_STATUS_CHANGED' };
  if (A.instance.length !== B.instance.length) return { ...r, cls: 'INSTANCE_ARITY_CHANGED', before: A, after: B };
  const map = new Map(A.instance.map((u, i) => [u, `@U${i}`]));
  const mapB = new Map(B.instance.map((u, i) => [u, `@U${i}`]));
  const tA = rename(A.type, map), tB = rename(B.type, mapB);
  const bindA = new Set(A.binders.map(u => rename(u, map))), bindB = new Set(B.binders.map(u => rename(u, mapB)));
  const extraBinders = [...bindA].filter(u => !u.startsWith('@U')).length + [...bindB].filter(u => !u.startsWith('@U')).length;
  const monoGlobal = !A.poly && [A.type, B.type].some(t => (t.match(/[A-Za-z_][\w']*(?:\.[\w']+)*\.\d+/g) ?? []).some(draftLevel));
  const cA0 = new Set(A.constraints.map(c => rename(c, map))), cB0 = new Set(B.constraints.map(c => rename(c, mapB)));
  if (tA !== tB) return { ...r, cls: 'TYPE_CHANGED', removed: [...cA0].filter(c => !cB0.has(c)).sort(), added: [...cB0].filter(c => !cA0.has(c)).sort() };
  const cA = new Set(A.constraints.map(c => rename(c, map))), cB = new Set(B.constraints.map(c => rename(c, mapB)));
  const removed = [...cA].filter(c => !cB.has(c)).sort(), added = [...cB].filter(c => !cA.has(c)).sort();
  const global = [...cA, ...cB].some(c => c.split(' ').some(draftLevel));
  const base = { ...r, removed, added, extra_binders: extraBinders, draft_global_in_constraints: global };
  if (monoGlobal) return { ...base, cls: 'MONO_GLOBAL_LEVELS' };
  if (!removed.length && !added.length) return { ...base, cls: extraBinders ? 'EQUIV_BUT_UNBOUND_LEVELS' : 'EQUIVALENT_MODULO_POSITIONAL_RENAMING' };
  if (!added.length) return { ...base, cls: 'GENERALIZED' };
  if (!removed.length) return { ...base, cls: 'STRENGTHENED' };
  return { ...base, cls: 'INCOMPARABLE' };
}

// Global graph (Print Universes after Require of all drafts): edges
// a<=b weight 0, a<b weight 1, a=b both ways. Set is the bottom level.
function parseGraph(text) {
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
function entails(G, extra, c) {
  const [x, op, y] = c.split(' ');
  if (op === '<=' && x === 'Set') return true;
  const adj = (v) => [...(G?.E.get(v) ?? []), ...(extra.get(v) ?? [])];
  const seen = new Set([`${x}|0`]); const q = [[x, 0]];
  while (q.length) {
    const [v, s] = q.shift();
    if (v === y && (op === '<' ? s : true)) return true;
    for (const [u, w] of adj(v)) { const k = `${u}|${s | w}`; if (!seen.has(k)) { seen.add(k); q.push([u, s | w]); } }
  }
  if (op === '=') return entails(G, extra, `${x} <= ${y}`) && entails(G, extra, `${y} <= ${x}`);
  return false;
}
const graph = args.graph ? parseGraph(readFileSync(args.graph, 'utf8')) : null;
function localEdges(cs) {
  const m = new Map(); const add = (a, b, w) => { if (!m.has(a)) m.set(a, []); m.get(a).push([b, w]); };
  for (const c of cs) { const [a, op, b] = c.split(' '); if (op === '=') { add(a, b, 0); add(b, a, 0); } else add(a, b, op === '<' ? 1 : 0); }
  return m;
}

const out = { source: args.evidence, diff: spec, criterion: 'P,I,T,C as in tools/universe-audit.mjs header', changed: D.changed.length, classes: {}, by_old_label: {}, rows: {} };
const semantic = new Set(D.semantic), uonly = new Set(D.universe_only);
if (graph) out.graph = { file: args.graph, edges: graph.edges, unparsed_lines: graph.skipped };
for (const k of D.changed) {
  const c = compare(D.before[k], D.after[k]);
  out.rows[k] = { old: semantic.has(k) ? 'semantic' : uonly.has(k) ? 'universe_only' : '?', ...c };
  if (graph && c.removed) {
    // Is each removed constraint entailed by the CURRENT constraints plus
    // the global graph? If not, cur admits instantiations ref rejects.
    const cur = parse(D.after[k]); const mapB = new Map(cur.instance.map((u, i) => [u, `@U${i}`]));
    const ex = localEdges(cur.constraints.map(x => rename(x, mapB)));
    const strict = c.removed.filter(x => !entails(graph, ex, x));
    out.rows[k].removed_not_entailed = strict;
    if (c.cls === 'GENERALIZED') out.rows[k].cls = c.cls = strict.length ? 'GENERALIZED_STRICT' : 'EQUIVALENT_BY_ENTAILMENT';
    // Added constraints must be entailed by REF constraints + graph, else hidden strengthening.
    const ref = parse(D.before[k]); const mapA = new Map(ref.instance.map((u, i) => [u, `@U${i}`]));
    const exA = localEdges(ref.constraints.map(x => rename(x, mapA)));
    out.rows[k].added_not_entailed = (c.added ?? []).filter(x => !entails(graph, exA, x));
  }
}
for (const [k, r] of Object.entries(out.rows)) {
  out.classes[r.cls] = (out.classes[r.cls] ?? 0) + 1;
  const key = `${r.old}->${r.cls}`; out.by_old_label[key] = (out.by_old_label[key] ?? 0) + 1;
}
out.hidden_strengthening = Object.entries(out.rows).filter(([, r]) => (r.added ?? []).length && (!graph || r.added_not_entailed?.length)).map(([k]) => k);
if (graph && !graph.edges) { console.error('universe graph: no edges parsed'); process.exitCode = 1; }
// Whole-snapshot census from the signatures table: polymorphism and
// constraint presence per declaration (current side only).
if (args.sigs) {
  let txt = readFileSync(args.sigs); if (args.sigs.endsWith('.gz')) txt = gunzipSync(txt);
  const rows = txt.toString('utf8').split('\n').slice(2).filter(Boolean).map(l => l.split('\t'));
  const census = { total: rows.length, poly: 0, mono: 0, with_constraints: 0, mono_with_draft_levels: 0, comment_stripped: 0 };
  for (const [, , norm, raw] of rows) {
    const ty = raw ?? norm;
    if (!ty) continue;
    const p = parse(ty);
    if (p.poly) census.poly++; else census.mono++;
    if (p.constraints.length) census.with_constraints++;
    if (!p.poly && (ty.match(/[A-Za-z_][\w']*(?:\.[\w']+)*\.\d+/g) ?? []).some(draftLevel)) census.mono_with_draft_levels++;
    if (p.poly && !p.comment) census.comment_stripped++;
  }
  out.census_cur = census;
}
writeFileSync(args.out ?? '/dev/stdout', JSON.stringify(out, null, 1) + '\n');
