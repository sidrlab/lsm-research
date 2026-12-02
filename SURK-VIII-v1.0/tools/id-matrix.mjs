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
// Source statement of a declaration + the binders of its enclosing Sections.
const srcCache = {};
function stmt(file, name) {
  const p = join(base, 'drafts', file + '.v.in'); if (!existsSync(p)) return null;
  const lines = (srcCache[file] ??= strip(readFileSync(p, 'utf8')).split('\n'));
  const re = new RegExp(`^\\s*(Theorem|Lemma|Corollary|Proposition|Definition|Fixpoint|Record|Inductive|Example)\\s+${name.replace(/'/g, "\\'")}\\b`);
  const i = lines.findIndex(l => re.test(l));
  if (i < 0) return null;
  // Theorem-like statements end only at the terminating '.', because
  // `let x := e in` binders contain ':=' (PD-FINAL fix: T14_sharp,
  // T33_signed, T36_* were truncated). Definitions stop at the body ':='.
  const theoremLike = /^(Theorem|Lemma|Corollary|Proposition|Example)$/.test(re.exec(lines[i])[1]);
  const stop = theoremLike ? /\.\s*$/ : /(\.\s*$|:=)/;
  const out = [];
  for (let k = i; k < lines.length && k < i + 40; k++) { out.push(lines[k].trimEnd()); if (stop.test(lines[k]) && !/^\s*$/.test(lines[k])) break; }
  // enclosing sections
  const stack = [];
  for (let k = 0; k < i; k++) {
    const l = lines[k]; let m;
    if ((m = /^\s*Section\s+(\w+)/.exec(l))) stack.push({ name: m[1], binders: [] });
    else if (/^\s*End\s+(\w+)/.test(l)) { const nm = /^\s*End\s+(\w+)/.exec(l)[1]; if (stack.length && stack.at(-1).name === nm) stack.pop(); }
    else if (stack.length && /^\s*(Context|Variables?|Hypothes(is|es))\b/.test(l)) {
      let t = l.trim(); for (let q = k + 1; !/\.\s*$/.test(t) && q < i; q++) t += ' ' + lines[q].trim();
      stack.at(-1).binders.push(t.replace(/\s+/g, ' ').slice(0, 220));
    }
  }
  return { line: i + 1, text: out.join('\n').replace(/\n\s*\n/g, '\n'), ctx: stack.map(s => `${s.name}{${s.binders.join(' ')}}`).join(' / ') };
}
// Review package: author passage (heading/line to next heading or blank-line
// paragraph end, capped) beside the normalized elaborated signatures.
function passage(loc) {
  const lines = docs[loc.file]; const out = [];
  // A statement runs until the next section heading, the next bold statement
  // (**VIII-…**), the next countermodel line (Cnn …) or the next table row.
  const isHead = l => /^#+\s/.test(l) || /^\*\*VIII-[TD]\d/.test(l) || /^\|/.test(l);
  const first = lines[loc.line - 1];
  const single = /^\|/.test(first);
  for (let i = loc.line - 1; i < lines.length && out.join('\n').length < 4200; i++) {
    if (i > loc.line - 1 && (single || isHead(lines[i]))) break;
    if (i > loc.line - 1 && /^C\d{2}\s*\(/.test(lines[i]) && /^C\d{2}/.test(lines[loc.line - 1])) break;
    out.push(lines[i]);
  }
  return out.join('\n').replace(/\n{3,}/g, '\n\n').trim().slice(0, 4200);
}
const ctxTable = new Map();
function ctxKey(file, ctx) { if (!ctx) return '—'; const k = `${file}:${ctx}`; if (!ctxTable.has(k)) ctxTable.set(k, `S${ctxTable.size + 1}`); return ctxTable.get(k); }
if (sigs) {
  const pkg = [`# Block A review package (generated by tools/id-matrix.mjs; signatures: ${sigArg.slice(7)})`, '',
    'Author passage from the frozen theory (590bb0a9, byte-identical in this branch) beside every elaborated constant whose short name carries the ID. Status: ADMITTED = own hole, DEPENDENT = uses a hole, CLOSED = Closed under the global context. Typing evidence only.', ''];
  for (const r of rows) {
    pkg.push(`## ${r.id}`, '', `Author: ${r.author.file}:${r.author.line}`, '', '```text', passage(r.author), '```', '');
    for (const n of r.machine.names.sort()) {
      const v = sigs.get(n); const [file] = n.split('.'); const short = shortOf(n);
      const st = stmt(file, short);
      const nb = (v.type.match(/forall|->/g) || []).length;
      pkg.push(`- \`${n}\` [${v.status}; machine type ${v.type.length} chars, ${nb} binders/arrows]` + (st ? ` — ${file}.v.in:${st.line}; ctx ${ctxKey(file, st.ctx)}` : ''));
      if (st) pkg.push('  ```coq', st.text.split('\n').map(l => '  ' + l).join('\n'), '  ```');
    }
    pkg.push('');
  }
  pkg.push('## Section contexts', '', ...[...ctxTable].map(([k, v]) => `- **${v}** ${k.split(':')[0]}: ${k.slice(k.indexOf(':') + 1)}`));
  writeFileSync(join(base, 'evidence/id-review-package.md'), pkg.join('\n') + '\n');
}
writeFileSync(join(base, 'evidence/id-matrix.json'), JSON.stringify({ sigs: sigArg?.slice(7) ?? null, rows }, null, 1));
const md = ['| ID | author locator | source decls | machine const (adm/dep/closed) | C1 | C2 |', '|---|---|---:|---|---|---|',
  ...rows.map(r => `| ${r.id} | ${r.author ? `${r.author.file}:${r.author.line}` : '—'} | ${r.source_decls.length} | ${r.machine ? `${r.machine.constants} (${r.machine.admitted}/${r.machine.dependent}/${r.machine.closed})` : 'n/a'} | ${r.C1 ? 'PASS' : 'FAIL'} | ${r.C2 == null ? 'n/a' : r.C2 ? 'PASS' : 'FAIL'} |`)];
writeFileSync(join(base, 'evidence/id-matrix.md'), md.join('\n') + '\n');
const noDecl = rows.filter(r => !r.source_decls.length).map(r => r.id);
console.log(`ids=${rows.length} located=${rows.filter(r => r.C1).length} with_named_decls=${rows.length - noDecl.length}`);
console.log('no ID-named declaration:', noDecl.join(' ') || 'none');
if (sigs) console.log('C2 fail:', rows.filter(r => r.C2 === false).map(r => r.id).join(' ') || 'none');
