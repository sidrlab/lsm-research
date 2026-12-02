#!/usr/bin/env node
// PD-FINAL Block A scaffold: for each of the 77 IDs (T01–T39, C01–C33,
// CE05-A–E), locate (1) the defining author passage in the frozen theory,
// (2) every draft declaration whose name carries the ID, and (3) the elaborated
// signature status from the CI signature table (evidence/ci/<sha>/signatures.tsv.gz).
// Mechanical checks only: C1 locator, C2 present+elaborated, C9 assumption status.
// Semantic checks C3–C8, C10 are manual and recorded in PD_FINAL_SEMANTIC_AUDIT.md.
import { readFileSync, readdirSync, existsSync, writeFileSync } from 'node:fs';
import { join } from 'node:path';
import { gunzipSync } from 'node:zlib';

const base = new URL('../', import.meta.url).pathname;
const sigArg = process.argv.find(a => a.startsWith('--sigs='));
const ids = [
  ...Array.from({ length: 39 }, (_, i) => `T${String(i + 1).padStart(2, '0')}`),
  ...Array.from({ length: 33 }, (_, i) => `C${String(i + 1).padStart(2, '0')}`),
  ...['A', 'B', 'C', 'D', 'E'].map(x => `CE05-${x}`),
];
const authorFiles = ['FOUNDATIONS.md', 'LSM-N01.md', 'LSM-N04.md', 'REFLEXIVE_TRANSITION.md', 'COUNTERMODELS.md', 'VALIDATION.md'];
const docs = Object.fromEntries(authorFiles.filter(f => existsSync(join(base, f))).map(f => [f, readFileSync(join(base, f), 'utf8').split('\n')]));

function locate(id) {
  const t = id.startsWith('T') ? `VIII-${id}` : id;
  const pats = id.startsWith('T')
    ? [new RegExp(`^#+\\s*${t}\\b`), new RegExp(`^\\*\\*${t}\\b`), new RegExp(`\\b${t}\\b`)]
    : id.startsWith('CE05')
      ? [new RegExp(`^#+.*\\b${id}\\b`), new RegExp(`^\\|\\s*${id}\\s*\\|`), new RegExp(`\\b${id}\\b`)]
      : [new RegExp(`^${id}\\s*\\(`), new RegExp(`^#+.*\\b${id}\\b`), new RegExp(`\\b${id}\\b`)];
  for (const re of pats) for (const [f, lines] of Object.entries(docs)) {
    if (f === 'VALIDATION.md' && !id.startsWith('CE05')) continue;
    const i = lines.findIndex(l => re.test(l));
    if (i >= 0) return { file: f, line: i + 1, text: lines[i].trim().slice(0, 140) };
  }
  return null;
}

// Draft declarations by ID prefix.
const strip = src => src.replace(/\(\*[^]*?\*\)/g, m => m.replace(/[^\n]/g, ' '));
const DECL = /^\s*(Theorem|Lemma|Corollary|Proposition|Definition|Fixpoint|Record|Inductive|Example)\s+([A-Za-z0-9_']+)/;
const drafts = readdirSync(join(base, 'drafts')).filter(f => f.endsWith('.v.in')).sort();
const decls = [];
for (const f of drafts) {
  const lines = strip(readFileSync(join(base, 'drafts', f), 'utf8')).split('\n');
  lines.forEach((l, i) => { const m = DECL.exec(l); if (m) decls.push({ file: f, line: i + 1, kind: m[1], name: m[2] }); });
}
const key = id => id.replace('-', '_');
const owns = (id, name) => name === key(id) || name.startsWith(key(id) + '_') || name.startsWith(key(id) + "'");

// Machine signature table.
let sigs = null;
if (sigArg) {
  const p = sigArg.slice(7);
  const raw = p.endsWith('.gz') ? gunzipSync(readFileSync(p)).toString('utf8') : readFileSync(p, 'utf8');
  sigs = new Map(raw.split('\n').filter(l => l && !l.startsWith('#') && !l.startsWith('name\t'))
    .map(l => { const [n, s, t] = l.split('\t'); return [n, { status: s, type: t }]; }));
}
const shortOf = n => n.split('.').pop();
const rows = ids.map(id => {
  const loc = locate(id);
  const ds = decls.filter(d => owns(id, d.name));
  let machine = null;
  if (sigs) {
    const hits = [...sigs.entries()].filter(([n]) => owns(id, shortOf(n)));
    machine = { constants: hits.length, admitted: hits.filter(([, v]) => v.status === 'ADMITTED').length,
      dependent: hits.filter(([, v]) => v.status === 'DEPENDENT').length, closed: hits.filter(([, v]) => v.status === 'CLOSED').length,
      names: hits.map(([n]) => n) };
  }
  return { id, author: loc, source_decls: ds.map(d => `${d.file.replace('.v.in', '')}.${d.name}:${d.line}`), machine,
    C1: !!loc, C2: sigs ? (machine.constants > 0 && machine.constants >= ds.length) : null };
});
writeFileSync(join(base, 'evidence/id-matrix.json'), JSON.stringify({ sigs: sigArg?.slice(7) ?? null, rows }, null, 1));
const md = ['| ID | author locator | source decls | machine const (adm/dep/closed) | C1 | C2 |', '|---|---|---:|---|---|---|',
  ...rows.map(r => `| ${r.id} | ${r.author ? `${r.author.file}:${r.author.line}` : '—'} | ${r.source_decls.length} | ${r.machine ? `${r.machine.constants} (${r.machine.admitted}/${r.machine.dependent}/${r.machine.closed})` : 'n/a'} | ${r.C1 ? 'PASS' : 'FAIL'} | ${r.C2 == null ? 'n/a' : r.C2 ? 'PASS' : 'FAIL'} |`)];
writeFileSync(join(base, 'evidence/id-matrix.md'), md.join('\n') + '\n');
const noDecl = rows.filter(r => !r.source_decls.length).map(r => r.id);
console.log(`ids=${rows.length} located=${rows.filter(r => r.C1).length} with_named_decls=${rows.length - noDecl.length}`);
console.log('no ID-named declaration:', noDecl.join(' ') || 'none');
if (sigs) console.log('C2 fail:', rows.filter(r => r.C2 === false).map(r => r.id).join(' ') || 'none');
