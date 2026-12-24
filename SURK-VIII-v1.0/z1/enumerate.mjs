// Вопрос З1: конечный перебор к README.md. Не является доказательством.
// Запуск из корня: node SURK-VIII-v1.0/z1/enumerate.mjs | diff - SURK-VIII-v1.0/z1/results.json
import assert from 'node:assert/strict';

const range = (n) => Array.from({ length: n }, (_, i) => i);
const canon = (v) => { const s = new Map(); return v.map((a) => (s.has(a) || s.set(a, s.size), s.get(a))); };
const perms = (n) => (n ? perms(n - 1).flatMap((p) => range(n).map((i) => [...p.slice(0, i), n - 1, ...p.slice(i)])) : [[]]);
function partitions(m) {
  const out = [];
  (function go(p, max) {
    if (p.length === m) out.push(p);
    else for (let c = 0; c <= max + 1; c++) go([...p, c], Math.max(max, c));
  })([], -1);
  return out;
}
// Место роста: пары входов, которые старые показания e не различали, а прибор f различает.
const place = (e, f) => range(e.length).flatMap((i) => range(i).filter((j) => e[i] === e[j] && f[i] !== f[j]).map((j) => `${j}${i}`)).join();
// Все шифры: своя перестановка значений выхода для каждого старого показания.
const ciphered = (e, f, P) => [...new Set(e)].reduce(
  (tables, c) => tables.flatMap((t) => P.map((p) => t.map((y, i) => (e[i] === c ? p[y] : y)))), [f]);
// Разбиение a не грубее разбиения b.
const finer = (a, b) => a.every((_, i) => a.every((_, j) => a[i] !== a[j] || b[i] === b[j]));

// 1. Все приборы на 4 входах при всех старых показаниях.
// «Через рост» считается перебором шифров и сравнивается с местом роста.
function families(size) {
  const P = perms(size);
  const F = range(size ** 4).map((c) => range(4).map((i) => Math.floor(c / size ** i) % size));
  const n = { families: 0, growth: 0, known: 0, blind: 0, viaGrowth: 0, deviceKernelWrong: 0 };
  for (const e of partitions(4)) {
    const info = F.map((f) => ({
      f, place: place(e, f), kernel: canon(f).join(), codes: new Set(ciphered(e, f, P).map(String)), seen: new Set(f.map((y, i) => `${e[i]}:${y}`)),
    }));
    for (const a of info) for (const b of info) {
      n.families++;
      const via = ![...a.codes].some((t) => b.codes.has(t));
      assert.equal(via, a.place !== b.place);
      if (!a.place || !b.place) continue;
      n.growth++;
      n.known += String(a.f) !== String(b.f);                      // вход известен, значения видны
      n.blind += ![...a.seen].some((y) => b.seen.has(y));          // бит выдаёт любое показание
      n.viaGrowth += via;
      n.deviceKernelWrong += a.kernel !== b.kernel && !via;        // ядро прибора зависит от b, а место роста нет
    }
  }
  return n;
}

// 2. Неотделимость: общий новый вопрос есть ровно тогда, когда прибор можно ослабить,
// сохранив рост при каждом b, но сделав его место одинаковым.
function separation(m) {
  const all = partitions(m);
  const constantOn = (k, q) => finer(k, range(m).map((i) => (q >> i) & 1));
  const n = { families: 0, viaGrowth: 0, inseparable: 0 };
  for (const e of all) {
    const old = range(2 ** m).filter((q) => constantOn(e, q)).length;
    const grown = all.filter((k) => finer(k, e) && !finer(e, k));
    const weaker = new Map(grown.map((k) => [k, new Set(grown.filter((p) => finer(k, p)))]));
    for (const k of grown) for (const l of grown) {
      const common = range(2 ** m).filter((q) => constantOn(k, q) && constantOn(l, q)).length > old;
      const separable = [...weaker.get(k)].some((p) => weaker.get(l).has(p));
      assert.equal(common, separable);
      if (!common) assert(k !== l && !finer(k, l) && !finer(l, k)); // слои несравнимы
      n.families++;
      n.viaGrowth += k !== l;
      n.inseparable += !common;
    }
  }
  return n;
}

// 3. Малая модель: один бит b, один прибор f на двух входах (x0 — младший бит x), старые показания e.
const none = () => 0;
const devices = {
  wire: { f: (b, x) => (x >> b) & 1 },                             // главный пример x_b
  nothing: { f: none },                                            // рост убран
  alreadySeen: { f: (b, x) => (x >> b) & 1, e: (x) => x },         // входы уже видны старым приборам
  fixedPlace: { f: (b, x) => x & 1 },                              // место роста закреплено
  polarity: { f: (b, x) => (x & 1) ^ b },
  port: { f: (b, x) => (x & 1) + 2 * b },                          // прибор C28
  seenPolarity: { f: (b, x) => (x & 1) ^ (b & (x >> 1)), e: (x) => x >> 1 },
  trial: { f: (b, x) => b & x },                                   // рост только при b = 1
  button: { f: (b, x) => (x & 1) + 2 * (b & (x >> 1)) },
  line: { f: (b, x) => (x & 1) << b },                             // сигнал на одной из двух линий
  andOr: { f: (b, x) => Number(b ? x > 0 : x === 3) },
  // Порт за переключателем s = x1: прибор показывает b при s = 1 и x0 при s = 0.
  switchSeen: { f: (b, x) => (x >> 1 ? b : x & 1), e: (x) => x >> 1 },
  switchHidden: { f: (b, x) => (x >> 1 ? b : x & 1) },
  secretInput: { f: (b, x) => (x === 3 ? b : x & 1) },             // b виден на единственном входе
  wireComparisonSeen: { f: (b, x) => (x >> b) & 1, e: (x) => (x & 1) ^ (x >> 1) }, // видно, равны ли x0 и x1
};
// Узнаётся ли b, если стратегия получила всё доступное. known: входы известны, change: известны
// только изменения неизвестного входа u, blind: вход неизвестен.
function learnable({ f, e = none }, mode, cipher) {
  const size = Math.max(...range(8).map((i) => f(i & 1, i >> 1))) + 1;
  const seen = new Map();
  for (const b of [0, 1]) for (const u of mode === 'known' ? [0] : range(4)) {
    const xs = mode === 'blind' ? [u] : range(4).map((s) => u ^ s);
    const old = xs.map(e), y = xs.map((x) => f(b, x));
    for (const t of cipher ? ciphered(old, y, perms(size)) : [y]) {
      const key = `${old}|${t}`;
      seen.set(key, (seen.get(key) ?? new Set()).add(b));
    }
  }
  return [...seen.values()].every((bits) => bits.size === 1);
}
function smallModel() {
  // Провод сам есть порт за переключателем «x0 и x1 различны».
  for (const b of [0, 1]) for (const x of range(4)) {
    const x0 = x & 1, x1 = x >> 1;
    assert.equal(devices.wire.f(b, x), x0 === x1 ? x0 : b ^ x0);
  }
  return Object.fromEntries(Object.entries(devices).map(([name, d]) => {
    const e = range(4).map(d.e ?? none), f = [0, 1].map((b) => range(4).map((x) => d.f(b, x)));
    const places = f.map((g) => place(e, g));
    const layers = f.map((g) => canon(g.map((y, i) => `${e[i]}:${y}`)));
    const answers = (k) => range(16).filter((q) => finer(k, range(4).map((i) => (q >> i) & 1)));
    const common = answers(layers[0]).filter((q) => answers(layers[1]).includes(q)).length > answers(e).length;
    // Новый вопрос, на который одно правило отвечает при обоих b, то есть ещё до узнавания b.
    const shown = f.map((g) => g.map((y, i) => `${e[i]}:${y}`)), keys = [...new Set(shown.flat())];
    const usable = range(2 ** keys.length).some((rule) => {
      const [q, r] = shown.map((s) => s.map((k) => (rule >> keys.indexOf(k)) & 1));
      return String(q) === String(r) && !finer(e, q);
    });
    if (usable) assert(common);
    const row = {
      growthAtEachB: places.every(Boolean), deviceKernelDiffers: String(canon(f[0])) !== String(canon(f[1])),
      placeDiffers: places[0] !== places[1], commonNewQuestion: common, usableBeforeTest: usable,
      valuesVisible: Object.fromEntries(['blind', 'change', 'known'].map((m) => [m, learnable(d, m, false)])),
      ciphered: Object.fromEntries(['blind', 'change', 'known'].map((m) => [m, learnable(d, m, true)])),
    };
    assert.equal(row.ciphered.known, row.placeDiffers);
    assert.equal(row.ciphered.blind, false);
    return [name, row];
  }));
}
// C28 в исходных формулах out и signal: разводки отличаются только следующим битом, место роста одно и то же.
function c28() {
  const n = 3, X = range(2 ** 7), bit = (w, v) => (w >> (2 ** v.length - 1 + parseInt(`0${v}`, 2))) & 1;
  let turns = 0;
  for (const w of range(2 ** 7)) for (let v = '', old = X.map(() => ''); v.length < n - 1;) {
    const next = v + bit(w, v), other = w ^ (1 << (2 ** next.length - 1 + parseInt(next, 2)));
    const [a, b] = [w, other].map((t) => X.map((x) => `${bit(x, v)}${bit(t, next)}`)); // оба выхода головки (v, θ_v)
    const layers = [a, b].map((f) => canon(old.map((o, x) => o + f[x])));
    assert.notEqual(bit(w, next), bit(other, next));
    assert.deepEqual(layers[0], layers[1]);
    assert(Math.max(...layers[0]) > Math.max(...canon(old)));
    old = old.map((o, x) => o + bit(x, v));
    v = next;
    turns++;
  }
  return { wirings: 2 ** 7, turnsChecked: turns, placeDependsOnNextBit: false };
}
// Если остальные входы между показаниями не удержаны, изменение x0 ничего не говорит о b.
function withoutHolding() {
  for (const T of range(5)) for (const s of range(2 ** T)) {
    const runs = (b) => new Set(range(2 ** T).map((env) => range(T).map((t) => (b ? env : s) >> t & 1).join('')));
    const first = runs(0);
    assert([...runs(1)].some((y) => first.has(y)));
  }
  return { readings: 4, learnable: false };
}
// Все адаптивные стратегии из двух показаний: первый вход, второй вход по первому ответу, код по двум ответам.
function strategies() {
  const n = { total: 0, wireByValues: 0, wireViaGrowth: 0, polarityByValues: 0, polarityViaGrowth: 0, polarityFoolsAblation: 0 };
  const { wire, polarity } = devices;
  for (const x1 of range(4)) for (const a of range(4)) for (const c of range(4)) for (const code of range(16)) {
    const run = (f, b, inv) => { const y = f(b, x1) ^ inv, x2 = y ? c : a; return { x2, b: (code >> (2 * y + (f(b, x2) ^ inv))) & 1 }; };
    const right = (f, keys) => [0, 1].every((b) => keys.every((k) => run(f, b, k).b === b));
    n.total++;
    n.wireByValues += right(wire.f, [0]);
    if (right(wire.f, [0, 1])) {
      n.wireViaGrowth++;
      // На каждой ветви предъявлена пара, которую прибор различает ровно при одном b.
      for (const b of [0, 1]) for (const k of [0, 1]) {
        const { x2 } = run(wire.f, b, k);
        assert.notEqual(wire.f(0, x1) === wire.f(0, x2), wire.f(1, x1) === wire.f(1, x2));
      }
    }
    n.polarityViaGrowth += right(polarity.f, [0, 1]);
    if (right(polarity.f, [0])) {
      n.polarityByValues++;
      // Без роста (выход постоянен) стратегия не работает никогда, хотя бит она берёт из значения.
      n.polarityFoolsAblation += !range(4).some((v) => right((b) => (v >> b) & 1, [0]));
    }
  }
  return n;
}

// 4. Цепочка. Участки — слова короче n, входы x — слова длины 1..n. Провод θ_v ведёт из v в v0 или v1.
// Головка на участке v передаёт x на конце провода. Следующую надо поставить туда же, иначе она мертва.
const cell = (v) => 2 ** v.length - 2 + parseInt(v, 2);
const wireOf = (w, v) => (w >> (2 ** v.length - 1 + parseInt(`0${v}`, 2))) & 1;
const at = (x, v) => (x >> cell(v)) & 1;
const laws = {
  wire: { size: 2, out: (w, v, x) => at(x, v + wireOf(w, v)) },
  nothing: { size: 2, out: none },
  fixedPlace: { size: 2, out: (w, v, x) => at(x, v + 0) },
  polarity: { size: 2, out: (w, v, x) => at(x, v + 0) ^ wireOf(w, v) },
  port: { size: 4, out: (w, v, x) => at(x, v + 0) + 2 * wireOf(w, v) },
};
// Сколько верных монтажей гарантирует лучшая стратегия, если показания бесплатны: она предъявляет все пробы.
// control — входы, которые система меняет. Остальные неизвестны, но постоянны. change: известны только изменения.
function guaranteed(n, { size, out }, { cipher, control = 2 ** (2 ** n - 2) - 1, change = false }) {
  const cells = 2 ** n - 2; // входы глубины n на следующий код не влияют
  const probes = range(2 ** cells).filter((s) => !(s & ~control));
  const bases = range(2 ** cells).filter((u) => change || !(u & control));
  let groups = [{ v: '', worlds: range(2 ** (2 ** (n - 1) - 1)).flatMap((w) => bases.map((u) => ({ w, u, old: probes.map(() => '') }))) }];
  for (let mounts = 1; mounts < n; mounts++) {
    const next = [];
    for (const { v, worlds } of groups) {
      const cellsOfKnowledge = new Map();
      for (const { w, u, old } of worlds) {
        const y = probes.map((s) => out(w, v, u ^ s));
        for (const t of cipher ? ciphered(old, y, perms(size)) : [y]) {
          const now = old.map((o, i) => o + t[i]);
          cellsOfKnowledge.set(String(now), [...(cellsOfKnowledge.get(String(now)) ?? []), { w, u, old: now }]);
        }
      }
      for (const group of cellsOfKnowledge.values()) {
        const codes = new Set(group.map(({ w }) => wireOf(w, v)));
        if (codes.size > 1) return mounts; // при этих показаниях верный код не определён
        next.push({ v: v + [...codes][0], worlds: group });
      }
    }
    groups = next;
  }
  return n;
}
// Эталонная стратегия во всех мирах: 7 проводов, неизвестные входы глубины 1–2, все шифры первых двух головок.
function reference() {
  const n = 3;
  let runs = 0;
  for (const w of range(2 ** 7)) for (const u of range(2 ** 6)) for (const k0 of range(2)) for (const k1 of range(4)) {
    const heads = [''];
    const read = (x) => { const a = laws.wire.out(w, '', x); return heads.length < 2 ? [a ^ k0] : [a ^ k0, laws.wire.out(w, heads[1], x) ^ ((k1 >> a) & 1)]; };
    let readings = 0;
    while (heads.length < n) {
      const v = heads.at(-1);
      const [before, after] = [u, u ^ (1 << cell(v + 0))].map(read);
      readings += 2;
      assert.deepEqual(before.slice(0, -1), after.slice(0, -1)); // старые головки изменения не замечают
      heads.push(v + (before.at(-1) === after.at(-1) ? 1 : 0));
      assert.equal(heads.at(-1), v + wireOf(w, v));
    }
    assert.equal(readings, 2 * (n - 1));
    runs++;
  }
  return { mounts: n, worlds: runs, readings: 2 * (n - 1) };
}
// На каждом обороте: рост при любой разводке, ни одного общего нового вопроса, до проб код неизвестен.
function turns() {
  const n = 3, X = range(2 ** 14);
  let checked = 0;
  for (const w of range(2 ** 7)) for (let depth = 0, v = '', old = X.map(() => ''); depth < n; depth++) {
    const other = w ^ (1 << (2 ** depth - 1 + parseInt(`0${v}`, 2)));   // отличается только провод из v
    const before = X.map((x) => range(depth).map((d) => laws.wire.out(other, v.slice(0, d), x)).join(''));
    assert.deepEqual(before, old);                                     // старые головки этого не показывают
    const [a, b] = [w, other].map((t) => X.map((x) => laws.wire.out(t, v, x)));
    // Склеиваем входы, неразличимые хотя бы при одном из двух значений провода.
    const root = new Map();
    const find = (k) => { while (root.has(k)) k = root.get(k); return k; };
    X.forEach((x) => { const p = find(`a${old[x]}${a[x]}`), q = find(`b${old[x]}${b[x]}`); if (p !== q) root.set(p, q); });
    const classes = new Set(X.map((x) => find(`a${old[x]}${a[x]}`))).size;
    assert.equal(classes, new Set(old).size);                          // общего нового вопроса нет
    for (const t of [a, b]) assert(new Set(X.map((x) => old[x] + t[x])).size > new Set(old).size); // рост
    old = old.map((o, x) => o + a[x]);
    v += wireOf(w, v);
    checked++;
  }
  return { wirings: 2 ** 7, turnsChecked: checked };
}
function chain() {
  const interventions = Object.fromEntries(Object.entries(laws).map(([name, law]) =>
    [name, { valuesVisible: guaranteed(3, law, { cipher: false }), ciphered: guaranteed(3, law, { cipher: true }) }]));
  const unknownInput = Object.fromEntries(Object.entries(laws).map(([name, law]) => [name, guaranteed(3, law, { cipher: false, control: 0 })]));
  const onlyChangesKnown = guaranteed(3, laws.wire, { cipher: true, change: true });
  // Все 64 набора входов, которые система может менять. Нужен хотя бы один из двух у каждого участка.
  const control = { 1: 0, 2: 0, 3: 0 };
  for (const S of range(64)) {
    const [r, l0, l1] = [['0', '1'], ['00', '01'], ['10', '11']].map((pair) => pair.some((v) => (S >> cell(v)) & 1));
    const mounts = !r ? 1 : l0 && l1 ? 3 : 2;
    for (const cipher of [false, true]) assert.equal(guaranteed(3, laws.wire, { cipher, control: S }), mounts);
    control[mounts]++;
  }
  return { depth: 3, interventions, unknownInput, onlyChangesKnown, controlSetsByMounts: control };
}

// 5. Цена: провод ведёт к одному из m входов. Наименьшее худшее число показаний на один код.
function price(m, cipher) {
  const worlds = range(m).flatMap((b) => (cipher ? [0, 1] : [0]).map((k) => [b, k]));
  const memo = new Map();
  const solve = (ids) => {
    if (new Set(ids.map((i) => worlds[i][0])).size <= 1) return 0;
    const key = String(ids);
    if (!memo.has(key)) {
      memo.set(key, Math.min(...range(2 ** m).map((x) => {
        const parts = [0, 1].map((y) => ids.filter((i) => (((x >> worlds[i][0]) & 1) ^ worlds[i][1]) === y));
        return parts.some((p) => !p.length) ? Infinity : 1 + Math.max(...parts.map(solve));
      })));
    }
    return memo.get(key);
  };
  return solve(range(worlds.length));
}
function prices() {
  return range(6).map((i) => {
    const m = i + 2, row = { ends: m, valuesVisible: price(m, false), ciphered: price(m, true) };
    assert.deepEqual([row.valuesVisible, row.ciphered], [Math.ceil(Math.log2(m)), 1 + Math.ceil(Math.log2(m))]);
    return row;
  });
}

console.log(JSON.stringify({
  allDevices: { twoValues: families(2), threeValues: families(3) },
  separation: { inputs3: separation(3), inputs4: separation(4), inputs5: separation(5) },
  smallModel: smallModel(), c28: c28(), withoutHolding: withoutHolding(), strategies: strategies(),
  chain: { ...chain(), reference: reference(), turns: turns() }, prices: prices(),
}, null, 2));
