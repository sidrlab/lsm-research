#!/usr/bin/env node
// PD-FINAL design inventory: static parse of SURK-VIII-v1.0/drafts/*.v.in.
// Extracts modules, sections, section binders (Context/Variable/Hypothesis),
// and every declared constant with its statement and hole status.
// Static source-spelling parse only; it is NOT an elaboration or a proof check.
import { readdirSync, readFileSync, writeFileSync, mkdirSync } from 'node:fs';
import { join } from 'node:path';

const draftsDir = new URL('../drafts/', import.meta.url).pathname;
const outDir = new URL('../diagnostics/inventory/', import.meta.url).pathname;
mkdirSync(outDir, { recursive: true });

const DECL = /^\s*(Theorem|Lemma|Corollary|Proposition|Remark|Example|Definition|Record|Inductive|CoInductive|Fixpoint|CoFixpoint|Instance|Let|Notation|Local Notation)\b/;
const BINDER = /^\s*(Context|Variable|Variables|Hypothesis|Hypotheses)\b/;
const SECTION = /^\s*Section\s+([A-Za-z0-9_']+)\s*\./;
const END = /^\s*End\s+/;
const MOD = /^\s*Module\s+([A-Za-z0-9_']+)\s*\./;
// Admitted may follow a statement or a comment on the same line
// (e.g. "Definition eqE:... . Admitted."); comments are stripped first.
const ADMIT = /(?:^|[\s.])(Admitted|admit)\s*\./;
const stripComments = src => {
  let out = '', depth = 0;
  for (let i = 0; i < src.length; i++) {
    if (src[i] === '(' && src[i + 1] === '*') { depth++; out += '  '; i++; continue; }
    if (depth > 0 && src[i] === '*' && src[i + 1] === ')') { depth--; out += '  '; i++; continue; }
    out += depth > 0 ? (src[i] === '\n' ? '\n' : ' ') : src[i];
  }
  return out;
};

const files = readdirSync(draftsDir).filter(f => f.endsWith('.v.in')).sort();
const summary = [];
for (const f of files) {
  const text = stripComments(readFileSync(join(draftsDir, f), 'utf8'));
  const lines = text.split('\n');
  const sectionStack = [];
  let module = null;
  const sections = []; const decls = []; const binders = []; const comments = [];
  let cur = null; // current statement accumulator
  let curBinder = null;
  for (let i = 0; i < lines.length; i++) {
    const line = lines[i];
    const inComment = comments.length % 2 === 1;
    for (let j = 0; j < line.length - 1; j++) {
      if (line[j] === '(' && line[j + 1] === '*') comments.push(1);
      if (line[j] === '*' && line[j + 1] === ')') comments.pop();
    }
    if (inComment) continue;
    const sec = SECTION.exec(line);
    if (sec) { sectionStack.push(sec[1]); sections.push({ name: sec[1], line: i + 1 }); continue; }
    if (END.test(line)) { if (curBinder) { binders.push(curBinder); curBinder = null; } if (cur) { decls.push(cur); cur = null; } sectionStack.pop(); continue; }
    const m = MOD.exec(line); if (m) module = m[1];
    if (BINDER.test(line)) {
      if (curBinder) binders.push(curBinder);
      curBinder = { section: sectionStack.join('/'), line: i + 1, text: line.trim(), kind: BINDER.exec(line)[1], generalized: null };
      continue;
    }
    const d = DECL.exec(line);
    if (d && !cur) {
      cur = { kind: d[1], name: null, section: sectionStack.join('/'), line: i + 1, statement: '', admitted: null };
      if (curBinder) { cur.sectionBinders = [...binders, curBinder]; curBinder = null; } else cur.sectionBinders = [...binders];
    }
    if (!cur && decls.length) {
      const a = ADMIT.exec(line);
      if (a && decls[decls.length - 1].admitted == null) { decls[decls.length - 1].admitted = a[1]; continue; }
    }
    if (curBinder && !cur && !DECL.test(line)) {
      curBinder.text += ' ' + line.trim();
      // generalized binder ends at a '.' terminator
      if (/\.\s*$/.test(line) || /\.\s*$/, test => test) {}
      if (/\.\s*$/.test(line.trimEnd())) { binders.push(curBinder); curBinder = null; }
      continue;
    }
    if (cur) {
      cur.statement += (cur.statement ? ' ' : '') + line.trim();
      const a = ADMIT.exec(line);
      if (a) { cur.admitted = a[1]; decls.push(cur); cur = null; continue; }
      // statements end at a period followed by proof start or next decl
      if (/\.\s*$/.test(line.trim()) && cur.kind !== 'Record' && cur.kind !== 'Inductive' && cur.kind !== 'Fixpoint' && cur.kind !== 'Notation' && cur.kind !== 'Local Notation') {
        decls.push(cur); cur = null; continue;
      }
      if (/\.\s*$/.test(line.trim()) && /\bAdmitted\b|\bProof\b/.test(lines[i + 1] || '')) {
        decls.push(cur); cur = null; continue;
      }
    }
  }
  if (cur) decls.push(cur);
  // extract declaration names
  for (const d of decls) {
    const nm = new RegExp('^' + d.kind + '\\s+([A-Za-z0-9_\']+)').exec(d.statement);
    d.name = nm ? nm[1] : null;
    if (d.sectionBinders) delete d.sectionBinders;
    // id tags: Tnn, Cnn, CE05-X mentioned in preceding comment or name
    d.ids = [...new Set([...(d.name || '').matchAll(/\b(T\d{2}|C\d{2}|CE05_[A-E]|O_[A-Z0-9]+)/g)].map(m => m[1]))];
  }
  const admittedCount = decls.filter(d => d.admitted === 'Admitted').length;
  const holeCount = decls.filter(d => d.admitted === 'admit').length;
  const out = { file: f, module, sections, binders, declarations: decls, counts: { declarations: decls.length, admitted: admittedCount, admit: holeCount } };
  writeFileSync(join(outDir, f.replace('.v.in', '.json')), JSON.stringify(out, null, 1));
  summary.push({ file: f, module, sections: sections.length, binders: binders.length, ...out.counts });
}
writeFileSync(join(outDir, 'summary.json'), JSON.stringify(summary, null, 1));
// TSV for quick review
let tsv = 'file\tmodule\tsections\tbinders\tdeclarations\tadmitted\tadmit\n';
for (const s of summary) tsv += [s.file, s.module, s.sections, s.binders, s.declarations, s.admitted, s.admit].join('\t') + '\n';
writeFileSync(join(outDir, 'summary.tsv'), tsv);
console.log(tsv);
