// Эксперимент по T37 на «Сапёре»: поле, стратегии, точный перебор, поиск минимума открытий.
// Маски клеток — Number при n ≤ 30 и BigInt при большем n. Операции & | ^ ~ одинаковы для обоих типов.

export function makeBoard(h, w) {
  const n = h * w, big = n > 30, bits = [];
  for (let c = 0; c < n; c++) bits.push(big ? 1n << BigInt(c) : 1 << c);
  const zero = big ? 0n : 0;
  const full = bits.reduce((a, b) => a | b, zero);
  const nbr = [];
  for (let r = 0; r < h; r++) for (let c = 0; c < w; c++) {
    let m = zero;
    for (let dr = -1; dr <= 1; dr++) for (let dc = -1; dc <= 1; dc++) {
      const y = r + dr, x = c + dc;
      if ((dr || dc) && y >= 0 && y < h && x >= 0 && x < w) m |= bits[y * w + x];
    }
    nbr.push(m);
  }
  return { h, w, n, big, bits, zero, full, nbr };
}

const pop32 = m => {
  m -= (m >>> 1) & 0x55555555;
  m = (m & 0x33333333) + ((m >>> 2) & 0x33333333);
  return (((m + (m >>> 4)) & 0x0f0f0f0f) * 0x01010101) >>> 24;
};
export function pop(m) {
  if (typeof m === 'number') return pop32(m);
  let s = 0;
  while (m !== 0n) { s += pop32(Number(m & 0x3fffffffn)); m >>= 30n; }
  return s;
}
export function cells(B, m) {
  const out = [];
  for (let c = 0; c < B.n; c++) if ((m & B.bits[c]) !== B.zero) out.push(c);
  return out;
}

// parity: числа по модулю 2; auto: автооткрытие соседей нуля; total: известно общее число мин.
export function makeGame(B, theta, { parity = false, auto = true, total = true } = {}) {
  const num = B.nbr.map(m => pop(m & theta) % (parity ? 2 : 9));
  const mines = pop(theta);
  return { B, theta, num, auto, parity, total: total ? (parity ? mines % 2 : mines) : null };
}
export function open(G, O, c) {
  const { B } = G, stack = [c];
  while (stack.length) {
    const x = stack.pop();
    if ((O & B.bits[x]) !== B.zero) continue;
    if ((G.theta & B.bits[x]) !== B.zero) throw new Error('открыта мина');
    O |= B.bits[x];
    if (G.auto && G.num[x] === 0) stack.push(...cells(B, B.nbr[x] & ~O));
  }
  return O;
}
export function readings(G, O) {
  const cs = cells(G.B, O).map(c => [G.B.nbr[c], G.num[c]]);
  if (G.total !== null) cs.push([G.B.full, G.total]);
  return cs;
}

// ---- Стратегии. K = {safe, mines}; возвращают true, если появилось новое знание. ----
function stepS1(cs, full, zero, K) {
  let ch = false;
  for (const [mask, v] of cs) {
    const u = mask & full & ~(K.safe | K.mines);
    if (u === zero) continue;
    const r = v - pop(mask & K.mines);
    if (r === 0) { K.safe |= u; ch = true; }
    else if (r === pop(u)) { K.mines |= u; ch = true; }
  }
  return ch;
}
function stepPairs(cs, full, zero, K) {
  const unk = full & ~(K.safe | K.mines), red = [];
  for (const [mask, v] of cs) {
    const u = mask & unk;
    if (u !== zero) red.push([u, v - pop(mask & K.mines)]);
  }
  let safe = zero, mines = zero;
  for (const [a, ra] of red) for (const [b, rb] of red) {
    if (a === b || (a & ~b) !== zero) continue;
    const d = b & ~a, r = rb - ra;
    if (r === 0) safe |= d;
    else if (r === pop(d)) mines |= d;
  }
  if ((safe | mines) === zero) return false;
  K.safe |= safe; K.mines |= mines;
  return true;
}
// Критерий W_c ⊆ A: e_c лежит в оболочке строк над F₂. В приведённом базисе это строка из одной клетки.
function stepT37(cs, full, zero, K) {
  const unk = full & ~(K.safe | K.mines), basis = [];
  for (const [mask, v] of cs) {
    let m = mask & unk, r = (v + pop(mask & K.mines)) & 1;
    for (const b of basis) if ((m & b.p) !== zero) { m ^= b.m; r ^= b.r; }
    if (m === zero) { if (r) throw new Error('несовместная система'); continue; }
    const p = m & -m;
    for (const b of basis) if ((b.m & p) !== zero) { b.m ^= m; b.r ^= r; }
    basis.push({ m, r, p });
  }
  let ch = false;
  for (const b of basis) if (b.m === b.p) { if (b.r) K.mines |= b.m; else K.safe |= b.m; ch = true; }
  return ch;
}
export const STRATEGIES = {
  S1: [stepS1], S2: [stepS1, stepPairs], T37: [stepT37], 'S2+T37': [stepS1, stepPairs, stepT37],
};
export function deduce(cs, full, zero, name, safe = zero, mines = zero) {
  const K = { safe, mines }, steps = STRATEGIES[name];
  for (let go = true; go;) go = steps.some(f => f(cs, full, zero, K));
  return K;
}
function verified(G, K) {
  if ((K.safe & G.theta) !== G.B.zero || (K.mines & ~G.theta) !== G.B.zero) throw new Error('неверный вывод');
  return K;
}
export const strategy = name => (G, O) =>
  verified(G, deduce(readings(G, O), G.B.full, G.B.zero, name, O));

// ---- Точный ответ, способ 1: прямой перебор списка раскладок (n ≤ 30). ----
export function combos(B, k, exclude = 0) {
  const free = cells(B, B.full & ~exclude), out = [];
  (function rec(i, left, m) {
    if (!left) { out.push(m); return; }
    for (let j = i; j <= free.length - left; j++) rec(j + 1, left - 1, m | B.bits[free[j]]);
  })(0, k, 0);
  return Int32Array.from(out);
}
export function filterLayouts(G, list, cellsNew) {
  const { B, num, parity } = G, mod = parity ? 1 : 15;
  const masks = cellsNew.map(c => B.nbr[c]), vals = cellsNew.map(c => num[c]);
  const o = cellsNew.reduce((a, c) => a | B.bits[c], 0), out = [];
  next: for (const t of list) {
    if (t & o) continue;
    for (let i = 0; i < masks.length; i++) if ((pop32(t & masks[i]) & mod) !== vals[i]) continue next;
    out.push(t);
  }
  return out;
}
export function commonKnowledge(G, list) {
  let or = 0, and = G.B.full;
  for (const t of list) { or |= t; and &= t; }
  return verified(G, { safe: G.B.full & ~or, mines: and });
}
export const bruteForce = layouts => (G, O) =>
  commonKnowledge(G, filterLayouts(G, layouts, cells(G.B, O)));

// ---- Точный ответ, способ 2: перебор по компонентам границы с учётом общего числа мин (любое n). ----
export function exactComponents(G, O) {
  const { B } = G, { zero } = B, unk = B.full & ~O, M = G.total;
  const cons = [];
  for (const c of cells(B, O)) {
    const u = B.nbr[c] & unk;
    if (u !== zero) cons.push({ u, r: G.num[c] });
  }
  const groups = new Map();
  let off = zero;
  for (const c of cells(B, unk)) {
    const ids = [];
    cons.forEach((k, i) => { if ((k.u & B.bits[c]) !== zero) ids.push(i); });
    if (!ids.length) { off |= B.bits[c]; continue; }
    const key = ids.join();
    if (!groups.has(key)) groups.set(key, { ids, m: zero, size: 0 });
    const g = groups.get(key); g.m |= B.bits[c]; g.size++;
  }
  // Компоненты: обход групп через общие числа, порядок обхода служит порядком перебора.
  const byCon = cons.map(() => []);
  for (const g of groups.values()) for (const i of g.ids) byCon[i].push(g);
  const seen = new Set(), comps = [];
  for (const g0 of groups.values()) {
    if (seen.has(g0)) continue;
    const order = [g0]; seen.add(g0);
    for (let i = 0; i < order.length; i++) for (const k of order[i].ids) for (const g of byCon[k])
      if (!seen.has(g)) { seen.add(g); order.push(g); }
    comps.push(order);
  }
  const res = cons.map(k => k.r), cap = cons.map(k => pop(k.u));
  const info = comps.map(order => {
    const some1 = order.map(() => 0), some0 = order.map(() => 0), cnt = order.map(() => 0);
    let all = 0; // биты возможных чисел мин в компоненте
    (function rec(i, t) {
      if (i === order.length) {
        all |= 1 << t;
        for (let j = 0; j < i; j++) {
          if (cnt[j] > 0) some1[j] |= 1 << t;
          if (cnt[j] < order[j].size) some0[j] |= 1 << t;
        }
        return;
      }
      const g = order[i];
      for (const k of g.ids) cap[k] -= g.size;
      for (let x = 0; x <= g.size && t + x <= M; x++) {
        let ok = true;
        for (const k of g.ids) { res[k] -= x; if (res[k] < 0 || res[k] > cap[k]) ok = false; }
        if (ok) { cnt[i] = x; rec(i + 1, t + x); }
        for (const k of g.ids) res[k] += x;
      }
      for (const k of g.ids) cap[k] += g.size;
    })(0, 0);
    return { order, some1, some0, all };
  });
  const sum = (a, b) => { let s = 0; for (let t = 0; t <= M; t++) if (a >> t & 1) s |= b << t; return s & ((2 << M) - 1); };
  const range = (lo, hi) => { let s = 0; for (let t = Math.max(lo, 0); t <= Math.min(hi, M); t++) s |= 1 << t; return s; };
  const nOff = pop(off), possible = (a, b) => (sum(a, b) >> M & 1) === 1;
  let safe = O, mines = zero;
  info.forEach((c, i) => {
    let rest = range(0, nOff);
    info.forEach((d, j) => { if (j !== i) rest = sum(rest, d.all); });
    c.order.forEach((g, j) => {
      if (!possible(rest, c.some1[j])) safe |= g.m;
      if (!possible(rest, c.some0[j])) mines |= g.m;
    });
  });
  if (nOff) {
    const all = info.reduce((s, c) => sum(s, c.all), 1);
    if (!possible(all, range(1, nOff))) safe |= off;
    if (!possible(all, range(0, nOff - 1))) mines |= off;
  }
  return verified(G, { safe, mines });
}

// ---- Игра до остановки: открываются все клетки, безопасность которых выведена. ----
export function play(G, O, know) {
  for (;;) {
    const K = know(G, O);
    const todo = cells(G.B, K.safe & ~O);
    if (!todo.length) return { O, det: K.safe | K.mines };
    for (const c of todo) O = open(G, O, c);
  }
}

// Минимум клеток, открытых после старта, до вывода каждой клетки. Обход всех достижимых множеств
// открытых клеток по возрастанию размера. know(G, O) зависит только от O.
// Для списка раскладок передаётся expand: список потомка получается фильтрацией списка родителя.
export function minOpenings(G, O0, det, know, layouts = null) {
  const { B } = G, N = Array(B.n).fill(-1), base = pop(O0);
  let left = det & ~O0, states = 0;
  const buckets = Array.from({ length: B.n + 1 }, () => new Map());
  buckets[base].set(O0, layouts && filterLayouts(G, layouts, cells(B, O0)));
  for (let s = base; s <= B.n && left !== B.zero; s++) {
    for (const [O, list] of buckets[s]) {
      states++;
      const K = layouts ? commonKnowledge(G, list) : know(G, O);
      for (const c of cells(B, (K.safe | K.mines) & left)) N[c] = s - base;
      left &= ~(K.safe | K.mines);
      if (left === B.zero) break;
      for (const c of cells(B, K.safe & ~O)) {
        const P = open(G, O, c), b = buckets[pop(P)];
        if (!b.has(P)) b.set(P, layouts && filterLayouts(G, list, cells(B, P & ~O)));
      }
    }
    buckets[s] = null;
  }
  if (left !== B.zero) throw new Error('поиск не достиг клетки, определимой в полной игре');
  return { N, states };
}

// ---- Генератор раскладок. ----
export function rng(seed) { // mulberry32
  let a = seed >>> 0;
  const u32 = () => {
    a = (a + 0x6d2b79f5) >>> 0;
    let t = a;
    t = Math.imul(t ^ (t >>> 15), t | 1);
    t ^= t + Math.imul(t ^ (t >>> 7), t | 61);
    return (t ^ (t >>> 14)) >>> 0;
  };
  return k => { // равномерно на 0..k−1, с отбрасыванием
    const lim = 2 ** 32 - (2 ** 32 % k);
    for (;;) { const x = u32(); if (x < lim) return x % k; }
  };
}
export function randomLayout(B, mines, start, rand) {
  const free = cells(B, B.full & ~B.bits[start]);
  let t = B.zero;
  for (let i = 0; i < mines; i++) {
    const j = i + rand(free.length - i);
    [free[i], free[j]] = [free[j], free[i]];
    t |= B.bits[free[i]];
  }
  return t;
}
// Представители раскладок квадратного поля относительно 8 симметрий и размеры орбит.
export function orbits(B, mines, start) {
  const n = B.h, maps = [];
  for (let k = 0; k < 8; k++) maps.push(B.bits.map((_, c) => {
    let y = Math.floor(c / n), x = c % n;
    if (k & 1) x = n - 1 - x;
    if (k & 2) y = n - 1 - y;
    if (k & 4) [x, y] = [y, x];
    return y * n + x;
  }));
  const out = [];
  for (const t of combos(B, mines, B.bits[start])) {
    const cs = cells(B, t), im = new Set(maps.map(p => cs.reduce((m, c) => m | B.bits[p[c]], 0)));
    if (Math.min(...im) === t) out.push([t, im.size]);
  }
  return out;
}
