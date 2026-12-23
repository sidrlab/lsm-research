// Независимые части расчёта в отдельных процессах; одно ядро остаётся свободным.
import { spawn } from 'node:child_process';
import { availableParallelism } from 'node:os';

export async function pool(script, argLists) {
  const out = Array(argLists.length), limit = Math.max(1, availableParallelism() - 1);
  let next = 0;
  const one = args => new Promise((ok, bad) => {
    const p = spawn(process.execPath, [script, ...args], { stdio: ['ignore', 'pipe', 'inherit'] }), buf = [];
    p.stdout.on('data', d => buf.push(d));
    p.on('error', bad);
    p.on('close', code => code ? bad(new Error(`${args.join(' ')}: код ${code}`)) : ok(JSON.parse(Buffer.concat(buf))));
  });
  await Promise.all(Array.from({ length: limit }, async () => {
    while (next < argLists.length) { const i = next++; out[i] = await one(argLists[i]); }
  }));
  return out;
}
