#!/usr/bin/env node
// PD-FINAL Block B: classify Section binders by SOURCE occurrence:
//   dead        — name never occurs later in scope (outside comments)
//   self-only   — occurs only inside its own binder statement
//   binder-only — occurs only in later binders' statements
//   used        — occurs in a later declaration/definition
// CAUTION (confirmed by CI run 46896317731): Rocq abstracts every Admitted
// declaration over ALL Section variables in scope, so a source-"dead"
// hypothesis is still an argument of every later Admitted constant and of
// every Definition built on one. Deleting it STRENGTHENS those constants
// and shifts their positional arity for consumers. "dead" is a candidate
// list only; each later Admitted statement must be re-checked.
import { readdirSync, readFileSync } from 'node:fs';
import { join } from 'node:path';

const draftsDir = new URL('../drafts/', import.meta.url).pathname;
const files = readdirSync(draftsDir).filter(f => f.endsWith('.v.in')).sort();

const SECTION = /^\s*Section\s+([A-Za-z0-9_']+)\s*\./;
const END = /^\s*End\s+([A-Za-z0-9_']+)?\s*\./;
const BINDER = /^\s*(Context|Variable|Variables|Hypothesis|Hypotheses)\b\s*(.*)$/;
const DECL = /^\s*(Theorem|Lemma|Corollary|Proposition|Remark|Example|Definition|Record|Inductive|CoInductive|Fixpoint|CoFixpoint|Instance|Let|Notation|Local Notation)\b/;

// Remove (nested) comments over the WHOLE file, preserving newlines, so
// words inside multi-line comments cannot mask an unused binder.
const stripComments = src => {
  let out = '', depth = 0;
  for (let i = 0; i < src.length; i++) {
    if (src[i] === '(' && src[i + 1] === '*') { depth++; out += '  '; i++; continue; }
    if (depth > 0 && src[i] === '*' && src[i + 1] === ')') { depth--; out += '  '; i++; continue; }
    out += depth > 0 ? (src[i] === '\n' ? '\n' : ' ') : src[i];
  }
  return out;
};
const strip = s => s;
const occ = (name, text) => {
  const esc = name.replace(/'/g, "\\'");
  const re = new RegExp("(?<![A-Za-z0-9_'])" + esc + "(?![A-Za-z0-9_'])", 'g');
  return (text.match(re) || []).length;
};

for (const f of files) {
  const lines = stripComments(readFileSync(join(draftsDir, f), 'utf8')).split('\n');
  // Section stack: every binder belongs to its innermost section; its scope
  // runs from the binder to that section's End (nested sections included).
  const stack = [];
  const sections = [];
  for (let i = 0; i < lines.length; i++) {
    const line = lines[i];
    const s = SECTION.exec(line);
    if (s) {
      const path = stack.map(x => x.name).concat(s[1]).join('/');
      const sec = { name: path, start: i + 1, binders: [] };
      sections.push(sec); stack.push(sec); continue;
    }
    if (END.test(line)) {
      const e = END.exec(line);
      if (stack.length && (!e[1] || stack[stack.length - 1].name.split('/').pop() === e[1])) {
        stack.pop().end = i;
      }
      continue;
    }
    if (!stack.length) continue;
    const sec = stack[stack.length - 1];
    const b = BINDER.exec(line);
    if (b && !DECL.test(line)) {
      let text = b[2], j = i;
      while (!/\.\s*$/.test(text) && j + 1 < lines.length && j - i < 8) { j += 1; text += ' ' + lines[j].trim(); }
      const names = [...text.matchAll(/\b([A-Za-z][A-Za-z0-9_']*)\s*:/g)].map(m => m[1]);
      const single = /^([a-z][A-Za-z0-9_']*)\s*:/.exec(text.trim());
      const nm = single ? [single[1]] : names;
      sec.binders.push({ names: nm, line: i + 1, first: i, last: j, kind: b[1], text: text.trim() });
      i = j;
    }
  }
  const allBinderLines = new Set();
  for (const sec of sections) for (const bb of sec.binders) for (let k = bb.first; k <= bb.last; k++) allBinderLines.add(k);
  const scopeBinders = (sec, b) => sections.flatMap(x => x.binders)
    .filter(bb => bb !== b && bb.first > b.last && bb.first < sec.end);
  let report = [];
  for (const sec of sections) {
    for (const b of sec.binders) {
      const bodyLines = [];
      for (let k = b.last + 1; k < sec.end; k++) if (!allBinderLines.has(k)) bodyLines.push(lines[k]);
      const body = bodyLines.join('\n');
      const own = lines.slice(b.first, b.last + 1).join('\n');
      const later = scopeBinders(sec, b);
      for (const nm of b.names) {
        const inBody = occ(nm, body);
        const inOther = later.some(bb => occ(nm, lines.slice(bb.first, bb.last + 1).join('\n')) > 0);
        const inOwn = occ(nm, own) > 1 || (b.names.length > 1 && occ(nm, own) > 0);
        const cat = inBody > 0 ? 'used' : (inOther ? 'binder-only' : (inOwn ? 'self-only' : 'dead'));
        if (cat !== 'used') report.push({ section: sec.name, line: b.line, kind: b.kind, name: nm, cat });
      }
    }
  }
  if (report.length) {
    console.log('== ' + f);
    for (const r of report) console.log(`   [${r.section}:${r.line}] ${r.cat.padEnd(11)} ${r.kind} ${r.name}`);
  }
}
