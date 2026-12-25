// Проверка типов drafts/Z1Types.v.in полным перебором. Не является доказательством.
// Показания бесплатны, поэтому предъявить все пробы не хуже любой другой стратегии.
import assert from 'node:assert/strict';

const range = (n) => Array.from({ length: n }, (_, i) => i);
const maps = (n, m) => range(m ** n).map((c) => range(n).map((i) => Math.floor(c / m ** i) % m));
const determined = (seen) => [...seen.values()].every((codes) => codes.size === 1);
const note = (seen, key, code) => seen.set(key, (seen.get(key) ?? new Set()).add(code));

// ---- Общие приборы: 3 входа, 2 старых показания, 2 новых, 3 скрытых значения. ----
// k — шифр: своя перестановка {0,1} для каждого старого показания.
function devices() {
  const F = maps(3, 2), ciphers = maps(2, 2);
  const codes = [[0, 0, 0], [0, 0, 1], [0, 1, 0], [0, 1, 1], [0, 1, 2]];
  const n = { criterion: 0, definition: 0, unknown: 0, found: 0, throughGrowth: 0, portAlwaysOpen: 0 };
  for (const e of maps(3, 2)) {
    const place = (g, x, y) => e[x] === e[y] && g[x] !== g[y];
    for (const f0 of F) for (const f1 of F) for (const f2 of F) for (const code of codes) {
      const f = [f0, f1, f2];
      let onAll;
      for (const set of range(8)) { // Pi
        const Pi = range(3).filter((x) => (set >> x) & 1);
        const seen = new Map();
        for (const b of range(3)) for (const k of ciphers)
          note(seen, Pi.map((x) => `${e[x]}${k[e[x]] ^ f[b][x]}`).join(), code[b]);
        const pairs = range(3).every((b) => range(3).every((c) => code[b] === code[c] ||
          Pi.some((x) => Pi.some((y) => (place(f[b], x, y) && f[c][x] === f[c][y]) ||
            (place(f[c], x, y) && f[b][x] === f[b][y])))));
        onAll = determined(seen);
        assert.equal(onAll, pairs); // Z1_criterion
        n.criterion++;
        n.found += pairs;
      }
      const grew = f.every((g) => range(3).some((x) => range(3).some((y) => place(g, x, y))));
      const same = (g, h) => range(3).every((x) => range(3).every((y) => place(g, x, y) === place(h, x, y)));
      const through = grew && range(3).every((b) => range(3).every((c) => !same(f[b], f[c]) || code[b] === code[c]));
      assert.equal(through, grew && onAll); // Z1_definition
      n.definition++;
      n.throughGrowth += through;
      if (new Set(code).size === 1) continue;
      const port = range(3).every((b) => range(3).every((c) => range(3).every((x) => range(3).every((y) =>
        e[x] !== e[y] || f[b][x] !== f[c][y] || code[b] === code[c]))));
      for (const T of [1, 2, 3]) { // Z1_unknown, первые T показаний
        const open = new Map(), masked = new Map();
        for (const b of range(3)) for (const env of maps(T, 3)) {
          note(open, env.map((x) => `${e[x]}${f[b][x]}`).join(), code[b]);
          for (const k of ciphers) note(masked, env.map((x) => `${e[x]}${k[e[x]] ^ f[b][x]}`).join(), code[b]);
        }
        assert.equal(determined(open), port);
        assert.equal(determined(masked), false);
      }
      n.unknown++;
      n.portAlwaysOpen += port;
    }
  }
  return n;
}

// ---- Цепочка в точности по типам: World, Rules, input, shown, right. ----
const ends = ['0', '1', '00', '01', '10', '11'];
const inner = ['', '0', '1'];
const laws = {
  wire: (theta, v, x) => x[v + theta[v]],
  nothing: () => 0,
  fixed: (theta, v, x) => x[`${v}0`],
};
const bits = (names, c) => Object.fromEntries(names.map((v, i) => [v, (c >> i) & 1]));
const thetas = range(8).map((c) => bits(inner, c));
// Наибольшее n <= 3, при котором какая-то стратегия даёт guaranteed.
function mounts(law, ctl, exact, masked) {
  const free = ends.filter((v) => ctl[v]);
  const probes = range(2 ** free.length).map((c) => bits(free, c));
  const bases = range(64).map((c) => bits(ends, c)).filter((u) => !exact || free.every((v) => !u[v]));
  const present = (u, s) => Object.fromEntries(ends.map((v) => [v, ctl[v] ? (exact ? s[v] : u[v] ^ s[v]) : u[v]]));
  const inputs = bases.map((u) => probes.map((s) => present(u, s)));
  // Стоят только верные головки: гарантия не допускает ни одного неверного монтажа.
  let groups = [{ v: '', worlds: thetas.flatMap((theta) => inputs.map((xs) => ({ theta, xs, raw: probes.map(() => ''), said: '' }))) }];
  for (let k = 1; k < 3; k++) {
    const next = [];
    for (const { v, worlds } of groups) {
      const split = new Map();
      for (const w of worlds) {
        const y = w.xs.map((x) => laws[law](w.theta, v, x));
        const olds = [...new Set(w.raw)];
        // Ключ одной головки: своя перестановка для каждого набора показаний старых головок.
        for (const key of masked ? maps(olds.length, 2) : [olds.map(() => 0)]) {
          const said = `${w.said}|${y.map((b, i) => b ^ key[olds.indexOf(w.raw[i])]).join('')}`;
          if (!split.has(said)) split.set(said, []);
          split.get(said).push({ ...w, raw: w.raw.map((o, i) => o + y[i]), said });
        }
      }
      for (const group of split.values()) {
        const codes = new Set(group.map((w) => w.theta[v]));
        if (codes.size > 1) return k;
        next.push({ v: v + [...codes][0], worlds: group });
      }
    }
    groups = next;
  }
  return 3;
}
function chain() {
  const control = { 1: 0, 2: 0, 3: 0 };
  for (const c of range(64)) {
    const ctl = bits(ends, c);
    const covers = (n) => inner.every((v) => v.length + 2 > n || ctl[`${v}0`] || ctl[`${v}1`]);
    const expected = covers(3) ? 3 : covers(2) ? 2 : 1;
    // Z1_access: слабейшее право под шифром и все более щедрые правила дают одно и то же.
    for (const exact of [false, true]) for (const masked of [false, true])
      assert.equal(mounts('wire', ctl, exact, masked), expected, `${c} ${exact} ${masked}`);
    control[expected]++;
  }
  // Z1_controls: больше прав, чем управлять всеми входами, нет.
  const all = bits(ends, 63), none = bits(ends, 0);
  for (const exact of [false, true]) for (const masked of [false, true]) {
    assert.equal(mounts('nothing', all, exact, masked), 1);
    assert.equal(mounts('fixed', all, exact, masked), 1);
    assert.equal(mounts('wire', none, exact, masked), 1);
  }
  return { controlSetsByMounts: control, rulesPerSet: 4, interventions: { nothing: 1, fixed: 1, unknownInput: 1 } };
}
console.log(JSON.stringify({ devices: devices(), chain: chain() }, null, 2));
