#!/usr/bin/env node
// PD-FINAL Block C evidence: verify each protected-corpus symbol cited by
// SURK-VIII reuse design at the exact protected SHA e50316ac87f0ae76c7fa4695bbc3b7faacf8e879.
// Reads sources via `git show <sha>:<path>`; no working-tree dependency.
import { execFileSync } from 'node:child_process';
import { writeFileSync, mkdirSync } from 'node:fs';

const SHA = 'e50316ac87f0ae76c7fa4695bbc3b7faacf8e879';
const root = new URL('../../', import.meta.url).pathname;

function show(path) {
  try {
    return execFileSync('git', ['-C', root, 'show', `${SHA}:${path}`], { encoding: 'utf8', maxBuffer: 64 * 1024 * 1024 });
  } catch (e) { return null; }
}

const cited = [
  ['SURK-III-v1.0/formal/rocq/Observation.v', ['T03_graph', 'T03_function', 'factor_necessary']],
  ['SURK-III-v1.0/formal/surk2/Interpretations.v', ['ker', 'joint_kernel', 'joint_redundant', 'refines', 'stable_refinement', 'postprocess_loss', 'joint_universal']],
  ['SURK-III-v1.0/formal/surk3/Quotient.v', ['stable_exact_image', 'exact_requires_stable', 'exact_unique_on_onto']],
  ['SURK-IV-v1.0/formal/Factor.v', ['tuple_kernel', 'tuple_exact_factor', 'tuple_factor_unique', 'binary_exact_factor']],
  ['SURK-V-v1.0/formal/Futures.v', ['family_joint_queries', 'family_future_equivalence']],
  ['SURK-V-v1.0/formal/Certificates.v', ['minimum_cost_selection', 'finite_minimal_cover']],
  ['SURK-III-v1.0/formal/surk/Reconstruction.v', ['unique_reconstruction', 'witnessed_reconstruction', 'invariant_value']],
  ['SURK-III-v1.0/formal/surk/Behavior.v', ['stable_sound', 'equiv_step']],
  ['SURK-VI-v1.0/formal/Dimension.v', ['fundamental_chord_basis', 'quotient_dimension']],
  ['SURK-VI-v1.0/formal/Restriction.v', ['restriction_kernel_dimension']],
  ['SURK-VI-v1.0/formal/Abelian.v', ['abelian_exact_iff_closed']],
  ['SURK-VI-v1.0/formal/Coordinates.v', ['chart_class', 'chart_onto', 'congruent', 'stdlib:ring_theory']],
  ['SURK-VI-v1.0/formal/Forest.v', ['scan', 'scan_spans', 'same_component', 'scan_counts', 'beta', 'cycle_dimension_count', 'field:chords', 'field:trees']],
  ['SURK-VI-v1.0/formal/ForestWalk.v', ['spans_return_route']],
  ['SURK-VI-v1.0/formal/Walks.v', ['route']],
  ['SURK-VII-v1.0/formal/C02.v', ['c02_event_with_lpo', 'c02_original_iff_lpo']],
  ['SURK-VII-v1.0/formal/Jump.v', ['jump_strict_independent']],
  ['SURK-VII-v1.0/formal/Machine.v', ['haltset_not_decidable']],
  ['SURK-VII-v1.0/formal/Resources.v', ['parity_tree_spec', 'parity_lower', 'c08_finite_queries']],
  ['SURK-VII-v1.0/formal/Levels.v', ['t01_full', 't01_chain', 't01_stable', 't02_compact', 't02_countable']],
];

const declRe = /^\s*(Theorem|Lemma|Definition|Corollary|Example|Proposition|Fixpoint|Record|Inductive|Instance)\s+([A-Za-z0-9_']+)/;
const report = [];
let missing = 0;
for (const [path, syms] of cited) {
  const text = show(path);
  const row = { path, exists: text !== null, symbols: {} };
  if (text === null) { missing += 1; row.error = 'missing at protected SHA'; report.push(row); continue; }
  const lines = text.split('\n');
  for (const s0 of syms) {
    // 'field:x' = Record projection x; 'stdlib:x' = Stdlib constant used by
    // the cited file (must occur in it; its home is Stdlib, not the corpus).
    const [mode, s] = s0.includes(':') ? s0.split(':') : ['decl', s0];
    const hits = [];
    const useRe = new RegExp("(?<![A-Za-z0-9_'])" + s + "(?![A-Za-z0-9_'])");
    for (let i = 0; i < lines.length; i++) {
      if (mode === 'field' || mode === 'stdlib') {
        const ok = mode === 'field'
          ? new RegExp("(^|[{;]|\\s)" + s + "\\s*:").test(lines[i]) && !declRe.test(lines[i])
          : useRe.test(lines[i]);
        if (ok) { hits.push({ line: i + 1, kind: mode === 'field' ? 'RecordField' : 'StdlibUse', statement: lines[i].trim().slice(0, 400) }); if (mode === 'field') break; }
        continue;
      }
      const m = declRe.exec(lines[i]);
      if (m && m[2] === s) {
        // capture statement up to terminating period on start or following lines
        let stmt = lines[i].trim(); let j = i;
        while (!/\.\s*$/.test(stmt) && j + 1 < lines.length && j - i < 6) { j += 1; stmt += ' ' + lines[j].trim(); }
        stmt = stmt.replace(/\s+/g, ' ');
        hits.push({ line: i + 1, kind: m[1], statement: stmt.slice(0, 400) });
      }
    }
    row.symbols[s0] = hits;
    if (hits.length === 0) missing += 1;
  }
  report.push(row);
}
mkdirSync(new URL('../evidence/', import.meta.url).pathname, { recursive: true });
const outPath = new URL('../evidence/reuse-protected-symbols.json', import.meta.url).pathname;
writeFileSync(outPath, JSON.stringify({ protected_sha: SHA, report, missing }, null, 1));
console.log('missing symbol occurrences:', missing, '->', outPath);
for (const r of report) {
  const bad = Object.entries(r.symbols).filter(([s, h]) => h.length === 0).map(([s]) => s);
  console.log(r.exists ? 'OK ' : 'MISS', r.path, bad.length ? 'MISSING: ' + bad.join(',') : '');
}
