// Проверка типов drafts/C28Types.v.in полным перебором игр при n ≤ 3. Не является доказательством.
// Мир — все биты θ на глубине < n. Монтаж неверного гнезда физически возможен.
import assert from 'node:assert/strict';

function game(n, on, k) {
  const size = 2 ** n - 1;
  const index = (v) => 2 ** v.length - 1 + (v ? parseInt(v, 2) : 0);
  const bit = (w, v) => (w >> index(v)) & 1;
  // Сигнал контакта: '' — корень, 'vp' — головка на участке v в гнезде p.
  const signal = (w, c) => {
    const wired = c === '' || bit(w, c.slice(0, -1)) === Number(c.at(-1));
    return wired && on[c.length] && c.length < n ? bit(w, c) : 0;
  };
  const memo = new Map();
  // Наименьшее по стратегиям число ответов на самой короткой и самой длинной ветви.
  // null — ни одна стратегия не гарантирует k верных монтажей во всех мирах.
  function solve(site, worlds) {
    if (site.length === k) return [0, 0];
    const key = `${site}|${worlds.join()}`;
    if (memo.has(key)) return memo.get(key);
    let best = null;
    const add = (r) => {
      if (r) best = best ? [Math.min(best[0], r[0]), Math.min(best[1], r[1])] : r;
    };
    if (site.length < n)
      for (const p of [0, 1])
        if (worlds.every((w) => bit(w, site) === p)) add(solve(site + p, worlds));
    // Доступны корень и головки пройденного пути. Чтение без нового ответа ничего не меняет.
    for (let d = 0; d <= site.length; d++) {
      const parts = [0, 1].map((b) => worlds.filter((w) => signal(w, site.slice(0, d)) === b));
      if (parts.some((part) => !part.length)) continue;
      const [a, b] = parts.map((part) => solve(site, part));
      if (a && b) add([1 + Math.min(a[0], b[0]), 1 + Math.max(a[1], b[1])]);
    }
    memo.set(key, best);
    return best;
  }
  return solve('', Array.from({ length: 2 ** size }, (_, w) => w));
}

let games = 0;
let won = 0;
for (let n = 0; n <= 3; n++)
  for (let mask = 0; mask < 2 ** (n + 1); mask++)
    for (let k = 0; k <= n + 1; k++) {
      const on = Array.from({ length: n + 1 }, (_, d) => Boolean((mask >> d) & 1));
      const expected = k <= n && on.slice(0, k).every(Boolean); // C28_access
      const result = game(n, on, k);
      assert.equal(result !== null, expected, `n=${n} on=${on} k=${k}`);
      if (result) assert.deepEqual(result, [k, k]); // C28_reads и точность
      games++;
      won += Number(expected);
    }
console.log(JSON.stringify({ maxDepth: 3, games, guaranteed: won, notGuaranteed: games - won }, null, 2));
