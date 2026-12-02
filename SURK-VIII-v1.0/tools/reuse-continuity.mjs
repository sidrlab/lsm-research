#!/usr/bin/env node
// PD-FINAL Block C: classify every protected-corpus symbol cited as reuse
// (evidence/reuse-protected-symbols.json, produced by reuse-verify.mjs) and every
// protected declaration actually referenced by draft code.
//   FORMAL     — referenced (qualified, or unqualified through an Import, not shadowed)
//                in comment-stripped draft code; elaboration then type-checks the use.
//   DESIGN     — mentioned only in draft comments (proof plan), no formal dependency.
//   DOC_ONLY   — cited in REUSE_AUDIT only; no draft mention at all.
//   SHADOWED   — draft redefines a same-named local declaration (no formal link).
// Also lists imported protected modules with zero referenced declarations
// (dead imports) and FORMAL uses absent from the cited list (undocumented reuse).
import { readFileSync, readdirSync, writeFileSync } from 'node:fs';
import { execFileSync } from 'node:child_process';
import { join } from 'node:path';

const base = new URL('../', import.meta.url).pathname;
const repo = join(base, '..');
const P = 'e50316ac87f0ae76c7fa4695bbc3b7faacf8e879';
const libdir = { GSF: 'SURK-III-v1.0/formal/rocq', SURK: 'SURK-III-v1.0/formal/surk', SURKII: 'SURK-III-v1.0/formal/surk2',
  SURKIII: 'SURK-III-v1.0/formal/surk3', SURKIV: 'SURK-IV-v1.0/formal', SURKV: 'SURK-V-v1.0/formal',
  SURKVI: 'SURK-VI-v1.0/formal', SURKVII: 'SURK-VII-v1.0/formal' };
const libOf = path => Object.entries(libdir).find(([, d]) => path.startsWith(d + '/'))?.[0] ?? '?';
// Comment stripping that preserves line numbers and handles nesting.
function strip(src) {
  let out = '', depth = 0;
  for (let i = 0; i < src.length; i++) {
    if (src[i] === '(' && src[i + 1] === '*') { depth++; out += '  '; i++; continue; }
    if (depth && src[i] === '*' && src[i + 1] === ')') { depth--; out += '  '; i++; continue; }
    out += depth && src[i] !== '\n' ? ' ' : src[i];
  }
  return out;
}
const DECL = /^\s*(Theorem|Lemma|Corollary|Proposition|Definition|Fixpoint|Record|Inductive|Fact|Remark|CoInductive|Class|Instance|Example)\s+([A-Za-z0-9_']+)/;
const FIELD = /^\s*([A-Za-z_][A-Za-z0-9_']*)\s*:/; // record fields (inside Record … { … })
const show = p => { try { return execFileSync('git', ['-C', repo, 'show', `${P}:${p}`], { encoding: 'utf8', stdio: ['ignore', 'pipe', 'ignore'] }); } catch { return null; } };
// Declarations visible after `Import mod`: own declarations plus, transitively,
// those of modules it re-exports (`Require Export` / `Export`) in the same library.
// Each entry records its defining module so re-exported symbols are attributed exactly.
function protectedDecls(lib, mod, seen = new Set()) {
  if (seen.has(mod)) return new Map(); seen.add(mod);
  const src = show(`${libdir[lib]}/${mod}.v`); if (src == null) return seen.size === 1 ? null : new Map();
  const m = new Map(); let inRec = false;
  for (const [, mods] of strip(src).matchAll(/(?:Require\s+)?Export\s+([A-Za-z0-9_ ]+)\./g))
    for (const x of mods.trim().split(/\s+/)) for (const [k, v] of protectedDecls(lib, x, seen) ?? []) if (!m.has(k)) m.set(k, v);
  strip(src).split('\n').forEach((l, i) => {
    const d = DECL.exec(l); if (d) { m.set(d[2], { kind: d[1], line: i + 1, mod }); inRec = /Record|Class/.test(d[1]) && !/\}/.test(l); }
    else if (inRec) { const f = FIELD.exec(l); if (f) m.set(f[1], { kind: 'field', line: i + 1, mod }); if (/\}/.test(l)) inRec = false; }
  });
  return m;
}
const esc = s => s.replace(/[.*+?^${}()|[\]\\']/g, '\\$&');
const drafts = readdirSync(join(base, 'drafts')).filter(f => f.endsWith('.v.in')).sort()
  .map(f => { const raw = readFileSync(join(base, 'drafts', f), 'utf8'); const code = strip(raw);
    const local = new Set(); code.split('\n').forEach(l => { const d = DECL.exec(l); if (d) local.add(d[2]); });
    const imports = [...code.matchAll(/From (GSF|SURK|SURKII|SURKIII|SURKIV|SURKV|SURKVI|SURKVII) Require( Import| Export)? ([A-Za-z0-9_ ]+)\./g)]
      .flatMap(([, lib, imp, mods]) => mods.trim().split(/\s+/).map(mod => ({ lib, mod, imported: !!imp })));
    return { f: f.replace('.v.in', ''), raw: raw.split('\n'), code: code.split('\n'), local, imports }; });

function sites(lib, mod, name) {
  const q = new RegExp(`(?<![\\w'.])(?:${lib}\\.)?${esc(mod)}\\.${esc(name)}(?![\\w'])`);
  const u = new RegExp(`(?<![\\w'.])${esc(name)}(?![\\w'])`);
  // Comment mentions are often qualified informally (`VI.scan_spans`,
  // `VII t02_finite_image`), so DESIGN detection admits a '.' prefix.
  const ud = new RegExp(`(?<![\\w'])${esc(name)}(?![\\w'])`);
  const r = { formal: [], design: [], shadowed: [] };
  for (const d of drafts) {
    const imp = d.imports.find(i => i.lib === lib && i.mod === mod);
    d.code.forEach((l, i) => {
      if (q.test(l)) r.formal.push(`${d.f}:${i + 1}`);
      else if (u.test(l)) { const binder = new RegExp(`[(\\s]${esc(name)}\\s*:(?!=)|fun\\s+${esc(name)}\\b`).test(l);
        if (binder) r.shadowed.push(`${d.f}:${i + 1} (binder)`); else if (imp?.imported && !d.local.has(name)) r.formal.push(`${d.f}:${i + 1}`); else if (d.local.has(name)) r.shadowed.push(`${d.f}:${i + 1}`); }
      else if (ud.test(d.raw[i])) r.design.push(`${d.f}:${i + 1}`);
    });
  }
  return r;
}
const cited = JSON.parse(readFileSync(join(base, 'evidence/reuse-protected-symbols.json'), 'utf8'));
const rows = [];
for (const r of cited.report) {
  const lib = libOf(r.path), mod = r.path.split('/').pop().replace('.v', '');
  for (const [s0, hits] of Object.entries(r.symbols)) {
    const [mode, name] = s0.includes(':') ? s0.split(':') : ['decl', s0];
    const s = mode === 'stdlib' ? { formal: [], design: [], shadowed: [] } : sites(lib, mod, name);
    if (mode === 'stdlib') drafts.forEach(d => d.code.forEach((l, i) => { if (new RegExp(`\\b${name}\\b`).test(l)) s.formal.push(`${d.f}:${i + 1} (Stdlib)`); }));
    const cls = s.formal.length ? 'FORMAL' : s.shadowed.length ? 'SHADOWED' : s.design.length ? 'DESIGN' : 'DOC_ONLY';
    rows.push({ symbol: `${lib}.${mod}.${name}`, mode, source: hits[0] ? `${r.path}:${hits[0].line}` : 'MISSING', class: cls, ...s });
  }
}
// All referenced protected declarations through actual imports / qualified Requires.
const citedSet = new Set(rows.map(r => r.symbol));
const imports = [], undocumented = [];
for (const d of drafts) for (const im of d.imports) {
  const decls = protectedDecls(im.lib, im.mod);
  if (!decls) { imports.push({ draft: d.f, module: `${im.lib}.${im.mod}`, error: 'not found at protected SHA' }); continue; }
  const used = [];
  for (const [n, info] of decls) {
    if (n.length < 2) continue;
    const s = sites(im.lib, im.mod, n);
    if (info.mod !== im.mod) { const t = sites(im.lib, info.mod, n); s.formal.push(...t.formal.filter(x => !s.formal.includes(x))); }
    const own = s.formal.filter(x => x.startsWith(d.f + ':'));
    if (own.length) { used.push(info.mod === im.mod ? n : `${info.mod}.${n}`); const sym = `${im.lib}.${info.mod}.${n}`;
      if (!citedSet.has(sym)) undocumented.push({ symbol: sym, kind: info.kind, via: info.mod === im.mod ? null : `${im.lib}.${im.mod}`, source: `${libdir[im.lib]}/${info.mod}.v:${info.line}`, sites: own }); }
  }
  imports.push({ draft: d.f, module: `${im.lib}.${im.mod}`, imported: im.imported, declarations: decls.size, used });
}
const uniqUndoc = [...new Map(undocumented.map(u => [u.symbol, u])).values()];
const summary = { protected: P, cited: rows.length,
  by_class: Object.fromEntries(['FORMAL', 'DESIGN', 'SHADOWED', 'DOC_ONLY'].map(c => [c, rows.filter(r => r.class === c).length])),
  import_edges: imports.length, dead_imports: imports.filter(i => i.used && !i.used.length).length, undocumented_formal: uniqUndoc.length };
writeFileSync(join(base, 'evidence/reuse-continuity.json'), JSON.stringify({ summary, cited: rows, imports, undocumented: uniqUndoc }, null, 1));
console.log(JSON.stringify(summary));
for (const c of ['FORMAL', 'SHADOWED', 'DESIGN']) for (const r of rows.filter(r => r.class === c)) console.log(c.padEnd(8), r.symbol, (r.formal[0] ?? r.shadowed[0] ?? r.design[0]));
console.log('DOC_ONLY', rows.filter(r => r.class === 'DOC_ONLY').map(r => r.symbol).join(' '));
for (const i of imports) if (i.used && !i.used.length) console.log('DEAD_IMPORT', i.draft, i.module);
for (const u of uniqUndoc) console.log('UNDOCUMENTED', u.symbol, u.kind, u.sites.slice(0, 3).join(','));
