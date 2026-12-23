// Основной прогон: predict → (коммит предсказаний) → exact → compare. pilot измеряет только время.
import { readFileSync, writeFileSync, mkdirSync } from 'node:fs';
import { createHash } from 'node:crypto';
import * as L from './lib.mjs';
import { pool } from './pool.mjs';

const SEED = 20261223;
const DIR = new URL('../data/', import.meta.url);
const NAMES = ['S1', 'S2', 'T37', 'S2+T37'], WITH_N = ['S2', 'T37', 'S2+T37'];
const MAIN = [[9, 10], [9, 13], [9, 17], [5, 3], [5, 4], [5, 5]];
const PILOT = [[9, 10], [9, 13], [9, 17], [5, 2], [5, 6]]; // другой seed, на 5×5 другие числа мин
const SHARDS = 6;
const file = (stage, size, mines) => new URL(`${stage}-${size}x${size}-${mines}.json`, DIR);
const read = f => JSON.parse(readFileSync(f));
const enc = m => m.toString(16), dec = (B, s) => B.big ? BigInt('0x' + s) : parseInt(s, 16);
const setup = size => { const B = L.makeBoard(size, size); return { B, start: (B.n - 1) / 2 }; };

// Список [раскладка, вес]: на 9×9 случайные с весом 1, на 5×5 все с точностью до симметрии.
function layouts(size, mines, seed, count) {
  const { B, start } = setup(size);
  if (size === 5) return L.orbits(B, mines, start);
  const rand = L.rng(seed + mines);
  return Array.from({ length: count }, () => [L.randomLayout(B, mines, start, rand), 1]);
}
function predictOne(B, start, t, w, withN) {
  const G = L.makeGame(B, t), O0 = L.open(G, B.zero, start), row = { t: enc(t), w, O0: enc(O0), det: {}, O: {} };
  for (const s of NAMES) { const r = L.play(G, O0, L.strategy(s)); row.det[s] = enc(r.det); row.O[s] = enc(r.O); }
  if (withN) {
    row.N = {};
    for (const s of WITH_N) row.N[s] = L.minOpenings(G, O0, dec(B, row.det[s]), L.strategy(s)).N;
  }
  return row;
}
function exactOne(B, row, all) {
  const G = L.makeGame(B, dec(B, row.t)), O0 = dec(B, row.O0);
  const know = all ? L.bruteForce(all) : L.exactComponents, r = L.play(G, O0, know);
  const out = { t: row.t, det: enc(r.det), O: enc(r.O), next: {} };
  // Есть ли в точке остановки стратегии клетка, определимая точно (ложное «дальше нельзя»).
  for (const s of NAMES) {
    const O = dec(B, row.O[s]), K = know(G, O);
    out.next[s] = ((K.safe | K.mines) & ~dec(B, row.det[s])) !== B.zero;
  }
  if (all) {
    const x = L.minOpenings(G, O0, r.det, null, all);
    out.N = x.N; out.states = x.states;
    const y = L.play(G, O0, L.exactComponents); // второй решатель на том же поле
    if (y.det !== r.det || y.O !== r.O) throw new Error('два точных решателя разошлись');
  }
  return out;
}

const [stage, ...args] = process.argv.slice(2);
if (stage === 'part') {
  const [kind, size, mines, shard, pilot] = args.map((x, i) => i ? +x : x), { B, start } = setup(size);
  const mine = (_, i) => i % SHARDS === shard && (!pilot || i < 200), t0 = performance.now();
  let rows;
  if (kind === 'exact' && !pilot) rows = read(file('predict', size, mines)).rows.filter(mine);
  else rows = layouts(size, mines, pilot ? 777000 : SEED, pilot ? 200 : 1000).filter(mine)
    .map(([t, w]) => predictOne(B, start, t, w, size === 5));
  if (kind === 'exact') {
    const all = size === 5 ? L.combos(B, mines, B.bits[start]) : null;
    rows = rows.map(r => exactOne(B, r, all));
  }
  console.log(JSON.stringify(pilot ? { ms: Math.round(performance.now() - t0), count: rows.length } : rows));
} else if (stage === 'pilot') {
  const jobs = PILOT.flatMap(([s, m]) => [0, 1].map(k => ['part', 'exact', s, m, k, 1]));
  (await pool(import.meta.filename, jobs)).forEach((r, i) => console.log(jobs[i].slice(2, 5).join(' '), JSON.stringify(r)));
} else if (stage === 'predict' || stage === 'exact') {
  mkdirSync(DIR, { recursive: true });
  const jobs = MAIN.flatMap(([s, m]) => Array.from({ length: SHARDS }, (_, k) => ['part', stage, s, m, k]));
  const parts = await pool(import.meta.filename, jobs);
  MAIN.forEach(([size, mines], i) => {
    const p = parts.slice(i * SHARDS, (i + 1) * SHARDS), rows = [];
    for (let j = 0; p.some(q => j < q.length); j++) for (const q of p) if (j < q.length) rows.push(q[j]);
    const head = { stage, size, mines, seed: size === 9 ? SEED + mines : null, node: process.version };
    if (stage === 'exact') head.predictSha256 = createHash('sha256').update(readFileSync(file('predict', size, mines))).digest('hex');
    writeFileSync(file(stage, size, mines), `${JSON.stringify(head).slice(0, -1)},"rows":[\n${rows.map(r => JSON.stringify(r)).join(',\n')}\n]}\n`);
    console.log(stage, `${size}×${size}`, mines, 'строк', rows.length);
  });
} else if (stage === 'compare') {
  const load = (size, mines) => {
    const P = read(file('predict', size, mines)), E = read(file('exact', size, mines)), { B } = setup(size);
    const sha = createHash('sha256').update(readFileSync(file('predict', size, mines))).digest('hex');
    if (sha !== E.predictSha256 || P.rows.length !== E.rows.length) throw new Error('предсказания изменены после точного расчёта');
    return { B, rows: P.rows.map((p, i) => { if (p.t !== E.rows[i].t) throw new Error('раскладки разошлись'); return [p, E.rows[i]]; }) };
  };
  const gap = (s2, st, ex) => ex === s2 ? 0 : (st - s2) / (ex - s2); // то же, что (q−q₂)/(1−q₂)
  const res = { seed: SEED, node: process.version, main9x9: {}, readings5x5: {} };
  for (const [size, mines] of MAIN) {
    const { B, rows } = load(size, mines);
    const tot = Object.fromEntries([...NAMES, 'exact'].map(s => [s, 0]));
    const stop = Object.fromEntries(NAMES.map(s => [s, { stopped: 0, falseStop: 0 }])), per = [];
    let weight = 0;
    for (const [p, e] of rows) {
      const O0 = dec(B, p.O0), D = dec(B, e.det), n = {};
      weight += p.w;
      n.exact = L.pop(D & ~O0);
      for (const s of NAMES) {
        const d = dec(B, p.det[s]);
        if ((d & ~D) !== B.zero) throw new Error('стратегия вывела больше точного ответа');
        n[s] = L.pop(d & ~O0);
        if (d !== B.full) { stop[s].stopped += p.w; if (e.next[s]) stop[s].falseStop += p.w; }
      }
      for (const s in tot) tot[s] += p.w * n[s];
      per.push(n);
    }
    const q = Object.fromEntries(NAMES.map(s => [s, tot[s] / tot.exact]));
    const block = { layouts: weight, determined: tot, q, stops: stop, g: gap(tot.S2, tot['S2+T37'], tot.exact) };
    if (size === 9) {
      // Описательный 95% интервал: бутстрэп по раскладкам. На вердикт не влияет.
      const rand = L.rng(1), g = [];
      for (let i = 0; i < 2000; i++) {
        let a = 0, b = 0, c = 0;
        for (let j = 0; j < per.length; j++) { const x = per[rand(per.length)]; a += x.S2; b += x['S2+T37']; c += x.exact; }
        g.push(gap(a, b, c));
      }
      g.sort((x, y) => x - y);
      block.gInterval95 = [g[49], g[1949]];
      res.main9x9[mines] = block;
    } else {
      const c = { T37: [0, 0], S2: [0, 0], 'S2+T37': [0, 0], commonT37: [0, 0], commonS2: [0, 0] };
      const add = (k, ok, w) => { c[k][0] += w * ok; c[k][1] += w; };
      for (const [p, e] of rows) for (let x = 0; x < B.n; x++) {
        const eq = s => { if (p.N[s][x] < e.N[x]) throw new Error('N стратегии меньше точного минимума'); return p.N[s][x] === e.N[x]; };
        for (const s of WITH_N) if (p.N[s][x] >= 0) add(s, eq(s), p.w);
        if (p.N.T37[x] >= 0 && p.N.S2[x] >= 0) { add('commonT37', eq('T37'), p.w); add('commonS2', eq('S2'), p.w); }
      }
      block.equalN = c;
      res.readings5x5[mines] = block;
    }
  }
  const sum = {};
  for (const b of Object.values(res.readings5x5)) for (const k in b.equalN) {
    sum[k] ??= [0, 0]; sum[k][0] += b.equalN[k][0]; sum[k][1] += b.equalN[k][1];
  }
  res.readings5x5.all = { equalN: sum };
  const good = c => c.T37[1] > 0 && c.T37[0] / c.T37[1] >= 0.8 && c.commonT37[0] >= c.commonS2[0];
  const gs = Object.values(res.main9x9).map(b => b.g);
  const nEach = Object.entries(res.readings5x5).map(([k, b]) => [k, good(b.equalN)]);
  res.criteria = { below5: gs.filter(g => g < 0.05).length, atLeast25: gs.filter(g => g >= 0.25).length, readings: Object.fromEntries(nEach) };
  res.outcome = res.criteria.below5 >= 2 ? 'Простая стратегия не хуже'
    : res.criteria.atLeast25 >= 2 && good(sum) ? 'Предсказания полезны' : 'Условия слишком жёсткие';
  writeFileSync(new URL('results.json', DIR), JSON.stringify(res, null, 1) + '\n');
  console.log(JSON.stringify(res, null, 1));
} else throw new Error('стадия: pilot | predict | exact | compare');
