// Описательный разбор после прогона. Критерии и вердикт не меняет, читает только сохранённые данные.
import { readFileSync } from 'node:fs';
import * as L from './lib.mjs';
const DIR = new URL('../data/', import.meta.url), read = f => JSON.parse(readFileSync(new URL(f, DIR)));
const out = { n9: {}, n5: {} }, per = {};
for (const [size, mines] of [[9, 10], [9, 13], [9, 17], [5, 3], [5, 4], [5, 5]]) {
  const B = L.makeBoard(size, size), dec = s => B.big ? BigInt('0x' + s) : parseInt(s, 16);
  const P = read(`predict-${size}x${size}-${mines}.json`).rows, E = read(`exact-${size}x${size}-${mines}.json`).rows;
  const r = { layoutsWithGain: 0, gain: 0, gainWithoutTotalParity: 0, gapLayouts: 0 };
  // S2+T37, где чётность общего числа мин T37 не получает: общее число остаётся только у S2.
  const noTotal = (G, O) => {
    let K = L.strategy('S2')(G, O);
    for (;;) {
      const a = L.deduce(L.readings({ ...G, total: null }, O), B.full, B.zero, 'T37', K.safe, K.mines);
      const b = L.deduce(L.readings(G, O), B.full, B.zero, 'S2', a.safe, a.mines);
      if (b.safe === K.safe && b.mines === K.mines) return K;
      K = b;
    }
  };
  if (size === 9) per[mines] = [];
  const N = { zero: [0, 0], positive: [0, 0], S2positive: [0, 0], histogram: {} };
  P.forEach((p, i) => {
    const w = p.w, s2 = dec(p.det.S2), d = L.pop(dec(p.det['S2+T37']) & ~s2), e = L.pop(dec(E[i].det) & ~s2);
    if (e) r.gapLayouts += w;
    if (size === 9) per[mines].push([d, e]);
    if (d) {
      r.layoutsWithGain += w; r.gain += w * d;
      const G = L.makeGame(B, dec(p.t));
      r.gainWithoutTotalParity += w * L.pop(L.play(G, dec(p.O0), noTotal).det & ~s2);
    }
    if (size === 5) E[i].N.forEach((n, x) => {
      if (n < 0) return;
      const a = p.N.T37[x], b = p.N.S2[x];
      if (a >= 0) { const c = N[n ? 'positive' : 'zero']; c[0] += w * (a === n); c[1] += w; N.histogram[n] = (N.histogram[n] ?? 0) + w; }
      if (b >= 0 && n) { N.S2positive[0] += w * (b === n); N.S2positive[1] += w; }
    });
  });
  out[size === 9 ? 'n9' : 'n5'][mines] = size === 9 ? r : { ...r, N };
}
// Как часто при пересэмплировании раскладок g < 5% хотя бы на двух плотностях.
const rand = L.rng(2); let hit = 0;
for (let i = 0; i < 2000; i++) {
  let k = 0;
  for (const v of Object.values(per)) {
    let a = 0, b = 0;
    for (let j = 0; j < v.length; j++) { const x = v[rand(v.length)]; a += x[0]; b += x[1]; }
    if (!b || a / b < 0.05) k++;
  }
  if (k >= 2) hit++;
}
out.bootstrapVerdictShare = hit / 2000;
console.log(JSON.stringify(out, null, 1));
