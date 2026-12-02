#!/usr/bin/env node
// PD-FINAL Block E: check downloaded CI artifacts against the diagnostic-script
// contract and diff signatures between a reference and the current elaboration.
// Usage (in CI, after actions/download-artifact):
//   node ci-evidence.mjs --repo=. --out=evidence.json \
//     --diag=NAME:DIR:DESIGN_SHA ... --verify=NAME:DIR ... [--diff=REFNAME:CURNAME]
// Emits GitHub ::notice/::error annotations (readable through api.github.com)
// and a full JSON report. Typing evidence only: never a proof certificate.
import { readFileSync, existsSync, readdirSync, statSync, writeFileSync } from 'node:fs';
import { join, relative } from 'node:path';
import { createHash } from 'node:crypto';
import { execFileSync } from 'node:child_process';

const args = process.argv.slice(2);
const opt = (k) => args.filter(a => a.startsWith(`--${k}=`)).map(a => a.slice(k.length + 3));
const repo = opt('repo')[0] ?? '.';
const outPath = opt('out')[0] ?? 'ci-evidence.json';
const report = { diag: {}, verify: {}, diff: {}, failures: [] };
const fail = (m) => { report.failures.push(m); };

const walk = (d) => readdirSync(d).flatMap(n => {
  const p = join(d, n); return statSync(p).isDirectory() ? walk(p) : [p];
});
const find = (root, name) => walk(root).filter(p => p.endsWith('/' + name) || p === join(root, name));
const tsv = (p) => readFileSync(p, 'utf8').trim().split('\n').slice(1).filter(Boolean).map(l => l.split('\t'));
const blobSha = (buf) => createHash('sha1').update(Buffer.concat([Buffer.from(`blob ${buf.length}\0`), buf])).digest('hex');
const count = (xs) => xs.reduce((m, x) => (m[x] = (m[x] ?? 0) + 1, m), {});

// Parse "Print Assumptions" output into top-level entry names.
function assumptionNames(text) {
  if (/^Closed under the global context\s*$/m.test(text)) return [];
  return text.split('\n').filter(l => /^\S/.test(l) && !/^(Axioms|Section Variables|Opaque|Transparent|Constants):?\s*$/.test(l))
    .map(l => l.split(/\s:\s?/)[0].trim()).filter(Boolean);
}

function checkDiag(name, dir, design) {
  const r = { dir, design };
  const base = find(dir, 'scope.txt')[0] ? find(dir, 'scope.txt')[0].replace(/\/scope\.txt$/, '') : dir;
  const rd = (f) => existsSync(join(base, f)) ? readFileSync(join(base, f), 'utf8') : null;
  r.scope = (rd('scope.txt') ?? '').trim().split('\n');
  const ver = rd('version.txt') ?? '', opam = rd('opam.txt') ?? '';
  r.rocq_9_3_0 = /9\.3\.0(\s|$)/.test(ver); r.ocaml_5_4_1 = /OCaml 5\.4\.1(\s|$)/.test(ver);
  r.stdlib_9_2_0 = /^rocq-stdlib\s+9\.2\.0(\s|$)/m.test(opam);
  if (!(r.rocq_9_3_0 && r.ocaml_5_4_1 && r.stdlib_9_2_0)) fail(`${name}: toolchain contract`);
  const baseline = existsSync(join(base, 'baseline.tsv')) ? tsv(join(base, 'baseline.tsv')) : [];
  r.baseline = count(baseline.map(x => x[1]));
  if (r.baseline.COMPILED !== 81 || baseline.length !== 81) fail(`${name}: baseline != 81 COMPILED`);
  const drafts = existsSync(join(base, 'drafts.tsv')) ? tsv(join(base, 'drafts.tsv')) : [];
  r.drafts = count(drafts.map(x => x[1]));
  if (r.drafts.ELABORATED_WITH_HOLES !== 33 || drafts.length !== 33) fail(`${name}: drafts != 33 ELABORATED_WITH_HOLES`);
  const cls = join(base, 'draft-dependency-classification.tsv');
  r.dependency_classes = existsSync(cls) ? count(tsv(cls).map(x => x[1])) : null;
  const sig = join(base, 'signatures');
  if (!existsSync(sig)) { fail(`${name}: no signatures`); return r; }
  const status = tsv(join(sig, 'status.tsv'));
  r.libraries = status.length;
  r.constants = status.reduce((s, x) => s + Number(x[1]), 0);
  const inv = tsv(join(sig, 'inventory.tsv'));
  if (inv.length !== r.constants) fail(`${name}: inventory ${inv.length} != status sum ${r.constants}`);
  const ctx = tsv(join(sig, 'context.tsv'));
  r.context = count(ctx.map(x => x[3]));
  // Per-constant evidence completeness and admitted-hole classification.
  let missing = 0; const holes = { self: 0, dependent_only: 0, closed: 0 };
  const types = {}; const selfHoles = []; let closedSet = null;
  for (const [lib, idx, kind, , qn] of inv) {
    const t = join(sig, lib, `type-${idx}.out`), a = join(sig, lib, `assumptions-${idx}.out`);
    if (!existsSync(t) || !existsSync(a) || !statSync(t).size || !statSync(a).size) { missing++; continue; }
    types[qn] = readFileSync(t, 'utf8').replace(/\s+/g, ' ').trim();
    const names = assumptionNames(readFileSync(a, 'utf8'));
    const id = qn.split('.').pop();
    if (!names.length) { holes.closed++; (closedSet ??= new Set()).add(qn); }
    else if (names.some(n => n === qn || n === id || n.endsWith('.' + id) && qn.endsWith(n))) { holes.self++; selfHoles.push(qn); }
    else holes.dependent_only++;
  }
  r.missing_evidence = missing; if (missing) fail(`${name}: ${missing} constants lack type/assumption output`);
  r.holes = holes;
  // Source blob reconciliation against the design commit.
  let ok = 0; const bad = [];
  for (const [lib] of status) {
    const src = join(sig, lib, 'source.v.in');
    const path = `SURK-VIII-v1.0/drafts/${lib}.v.in`;
    let want = null;
    try { want = execFileSync('git', ['-C', repo, 'rev-parse', `${design}:${path}`], { encoding: 'utf8' }).trim(); } catch { }
    const got = existsSync(src) ? blobSha(readFileSync(src)) : null;
    if (want && got === want) ok++; else bad.push(lib);
  }
  r.blob_match = ok; r.blob_mismatch = bad;
  if (bad.length) fail(`${name}: blob mismatch ${bad.join(',')}`);
  // SHA256SUMS self-check when present.
  const sums = join(base, 'SHA256SUMS');
  if (existsSync(sums)) {
    let good = 0, badSum = 0;
    for (const line of readFileSync(sums, 'utf8').trim().split('\n')) {
      const [h, f] = [line.slice(0, 64), line.slice(66)];
      const p = join(base, f);
      if (existsSync(p) && createHash('sha256').update(readFileSync(p)).digest('hex') === h) good++; else badSum++;
    }
    r.sha256sums = { good, bad: badSum, digest: createHash('sha256').update(readFileSync(sums)).digest('hex') };
    if (badSum) fail(`${name}: ${badSum} SHA256SUMS mismatches`);
  }
  r._types = types; r._selfHoles = selfHoles; r._closed = closedSet ?? new Set();
  return r;
}

function checkVerify(name, dir) {
  const p = find(dir, 'results.json')[0];
  if (!p) { fail(`${name}: no results.json`); return { dir }; }
  const j = JSON.parse(readFileSync(p, 'utf8'));
  const st = j.rocq?.statements ?? [];
  const r = {
    file: relative(dir, p), status: j.status, rocq: j.rocq?.status, finite: j.finite?.status,
    version: j.rocq?.version, kernel: j.rocq?.kernel?.status, inventory: j.rocq?.inventory?.status,
    libraries: (j.rocq?.libraries ?? []).length,
    modules: (j.rocq?.libraries ?? []).reduce((s, l) => s + (l.modules?.length ?? 0), 0),
    statements: count(st.map(s => `${s.kind}:${s.status}`)),
    closed: st.filter(s => s.assumptions === 'Closed under the global context').length,
    total: st.length,
    sha256: createHash('sha256').update(readFileSync(p)).digest('hex'),
  };
  if (r.status !== 'passed' || r.libraries !== 8 || r.modules !== 81 || (r.statements['proof:verified'] ?? 0) !== 801 || r.closed !== r.total)
    fail(`${name}: protected corpus contract (801/81/8, all closed)`);
  return r;
}

for (const spec of opt('diag')) {
  const [name, dir, design] = spec.split(':');
  report.diag[name] = checkDiag(name, dir, design);
}
for (const spec of opt('verify')) {
  const [name, dir] = spec.split(':');
  report.verify[name] = checkVerify(name, dir);
}
for (const spec of opt('diff')) {
  const [a, b] = spec.split(':');
  const A = report.diag[a]?._types ?? {}, B = report.diag[b]?._types ?? {};
  const added = Object.keys(B).filter(k => !(k in A)).sort();
  const removed = Object.keys(A).filter(k => !(k in B)).sort();
  const changed = Object.keys(B).filter(k => k in A && A[k] !== B[k]).sort();
  // Universe-normalized comparison: drop @{...} instances, Audit.N levels
  // and the trailing constraint comment, so that only binder/term changes count.
  const norm = (t) => t.replace(/\(\*[^]*?\*\)/g, '').replace(/@\{[^}]*\}/g, '').replace(/\s+/g, ' ').trim();
  const semantic = changed.filter(k => norm(A[k]) !== norm(B[k]));
  const universeOnly = changed.filter(k => norm(A[k]) === norm(B[k]));
  // universe_only = equal after stripping universes. This is NOT signature
  // equivalence (PD-FINAL-R1): tools/universe-audit.mjs decides that.
  report.diff[spec] = { added, removed, changed, semantic, universe_only: universeOnly, universe_only_is_not_equivalence: true, before: Object.fromEntries(changed.map(k => [k, A[k]])), after: Object.fromEntries(changed.map(k => [k, B[k]])) };
}
// Optional: write a normalized signature table (name, context, type).
for (const spec of opt('sigs')) {
  const [name, path] = spec.split('=');
  const r = report.diag[name]; if (!r?._types) continue;
  const norm = (t) => t.replace(/\(\*[^]*?\*\)/g, '').replace(/@\{[^}]*\}/g, '').replace(/\s+/g, ' ').trim();
  const self = new Set(r._selfHoles ?? []);
  // PD-FINAL-R1: column 4 keeps the raw Check output WITH the universe
  // instance and constraint context (column 3 is a display form only and
  // is NOT a basis for any equivalence claim; see tools/universe-audit.mjs).
  const rows = Object.keys(r._types).sort().map(k => `${k}\t${self.has(k) ? 'ADMITTED' : (r._closed?.has(k) ? 'CLOSED' : 'DEPENDENT')}\t${norm(r._types[k])}\t${r._types[k]}`);
  writeFileSync(path, `# design=${r.design} col3 display form (universes stripped, not an equivalence test); col4 raw Check output with universe context; typing evidence only\nname\tstatus\ttype\traw\n` + rows.join('\n') + '\n');
}
const slim = JSON.parse(JSON.stringify(report, (k, v) => (k === '_types' || k === '_closed' ? undefined : v)));
writeFileSync(outPath, JSON.stringify(slim, null, 1));

const esc = (s) => s.replace(/%/g, '%25').replace(/\r/g, '%0D').replace(/\n/g, '%0A');
const note = (title, obj) => console.log(`::notice title=${title}::${esc(typeof obj === 'string' ? obj : JSON.stringify(obj)).slice(0, 4000)}`);
for (const [n, r] of Object.entries(slim.diag)) { const { _selfHoles, ...rest } = r; note(`diag ${n}`, rest); }
for (const [n, r] of Object.entries(slim.verify)) note(`verify ${n}`, r);
for (const [n, d] of Object.entries(slim.diff)) {
  const byMod = (xs) => count(xs.map(k => k.split('.')[0]));
  note(`diff ${n} summary`, { added: d.added, removed: d.removed, changed: d.changed.length,
    semantic: d.semantic.length, universe_only: d.universe_only.length,
    semantic_by_module: byMod(d.semantic), universe_only_by_module: byMod(d.universe_only) });
  note(`diff ${n} semantic names`, d.semantic.map(k => k.split('.').slice(-1)[0] + '@' + k.split('.')[0]).join(' '));
  const shortT = (t) => t.replace(/\(\*[^]*?\*\)/g, '').replace(/@\{[^}]*\}/g, '').replace(/Linear\.VIII_Linear\.|[A-Za-z]+\.VIII_[A-Za-z]+\./g, '').replace(/\s+/g, ' ').trim();
  const lines = d.semantic.map(k => `${k.split('.').pop()}\n  - ${shortT(d.before[k]).slice(0, 600)}\n  + ${shortT(d.after[k]).slice(0, 600)}`).join('\n');
  for (let i = 0, c = 0; i < lines.length && c < 2; i += 3900, c++) note(`diff ${n} types ${c}`, lines.slice(i, i + 3900));
}
if (slim.failures.length) { console.log(`::error title=contract failures::${esc(slim.failures.join('\n'))}`); process.exitCode = 1; }
else note('contract', 'ALL CONTRACT CHECKS PASSED');
