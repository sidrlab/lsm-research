import assert from 'node:assert/strict';
import { execFile } from 'node:child_process';
import { cpSync, existsSync, mkdirSync, mkdtempSync, readFileSync, readdirSync, rmSync, writeFileSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';

const fixture = mkdtempSync(join(tmpdir(), 'lsm-verification-test-'));
const scripts = dirname(fileURLToPath(import.meta.url));
const results = join(fixture, 'verification/results');

function write(path, content) {
  const destination = join(fixture, path);
  mkdirSync(dirname(destination), { recursive: true });
  writeFileSync(destination, content);
}

function run() {
  return new Promise(resolve => {
    execFile('bash', ['verification/check-rocq.sh', '--update-reports'], { cwd: fixture },
      (error, stdout, stderr) => resolve({ status: error?.code ?? 0, stdout, stderr }));
  });
}

function report() {
  return JSON.parse(readFileSync(join(results, 'results.json'), 'utf8'));
}

try {
  for (const filename of readdirSync(scripts)) {
    if (/^(check-rocq\.sh|verify.*\.mjs)$/.test(filename)) {
      mkdirSync(join(fixture, 'verification'), { recursive: true });
      cpSync(join(scripts, filename), join(fixture, 'verification', filename));
    }
  }

  write('THEOREM_REGISTRY.md', '# Реестр\n\nРучной комментарий.\n');
  write('VERIFICATION_REPORT.md', '# Отчёт\n\nРучная диагностика.\n');
  write('Z-base/_CoqProject', '-Q . TestBase\nBase.v\n');
  write('Z-base/Base.v', 'From TestNew Require Import Prelude. Lemma base : True. Proof. exact witness. Qed.\n');
  write('SURK-test/formal/_CoqProject', '-R . TestNew\nSource.v\nPrelude.v\n');
  write('SURK-test/formal/Prelude.v', 'Definition witness : True := I.\n');
  const source = `From TestBase Require Import Base.
(* Комментарий: Admitted. (* Lemma fake : False. *) Abort. *)
Module Nested.
Section Scope.
#[local] Lemma
  truth' : True. Proof. exact base. Qed. Example same_line : True := base.
Definition transparent : nat. Proof. exact 0. Defined.
Definition proposition := True.
Definition by_term : proposition := base.
Lemma проверка : True. Proof. exact base. Qed.
Goal True. Proof. exact base. Save named_goal.
End Scope.
End Nested.
`;
  write('SURK-test/formal/Source.v', source);
  write('SURK-test/checks/results.json', '{"count":1}\n');
  write('SURK-test/checks/finite.mjs', `import { writeFileSync } from 'node:fs';
writeFileSync('results.json', '{"count":1}\\n');
console.log('{"count":1}');
`);

  const success = await run();
  const compileLog = join(results, 'logs/rocq/compile.log');
  assert.equal(success.status, 0, success.stdout + success.stderr +
    (success.status !== 0 && existsSync(compileLog) ? readFileSync(compileLog, 'utf8') : ''));
  const verified = report();
  assert.equal(verified.status, 'passed');
  assert.equal(verified.rocq.libraries.length, 2);
  assert.deepEqual(
    verified.rocq.statements.filter(item => item.kind === 'proof').map(item => item.name).sort(),
    ['TestBase.Base.base', 'TestNew.Prelude.witness',
      ...['by_term', 'named_goal', 'same_line', 'transparent', "truth'", 'проверка']
      .map(name => `TestNew.Source.Nested.${name}`)].sort(),
  );
  assert(verified.rocq.statements.every(item => item.status === 'verified'));
  assert.equal(verified.finite.checks[0].status, 'passed');
  const registry = join(fixture, 'THEOREM_REGISTRY.md');
  const previousRegistry = readFileSync(registry, 'utf8');
  assert.match(previousRegistry, /Ручной комментарий\./);
  assert.match(previousRegistry, /TestNew\.Source\.Nested\.truth'/);
  assert.match(readFileSync(join(fixture, 'VERIFICATION_REPORT.md'), 'utf8'), /Ручная диагностика\./);

  write('SURK-test/formal/Source.v', source + 'Lemma broken : False. Proof. exact I. Qed.\n');
  const failed = await run();
  assert.equal(failed.status, 1, failed.stdout + failed.stderr);
  assert.equal(report().rocq.status, 'failed');
  assert.equal(report().finite.status, 'passed');
  assert(report().rocq.statements.every(item => item.status !== 'verified'));
  assert.match(readFileSync(compileLog, 'utf8'), /False/);
  assert(!existsSync(join(results, 'logs/rocq/assumptions.log')));
  assert.equal(readFileSync(registry, 'utf8'), previousRegistry);

  for (const proof of ['Abort.', 'Admitted.', 'admit. Qed.']) {
    write('SURK-test/formal/Source.v', source + 'Lemma skipped : True. Proof. ' + proof + '\n');
    assert.equal((await run()).status, 1);
    assert.match(report().rocq.error, /unfinished proof/);
  }

  write('SURK-test/formal/Source.v', source + 'Axiom hidden : False.\n');
  assert.equal((await run()).status, 1);
  assert.match(report().rocq.error, /Axioms/);

  write('SURK-test/formal/Source.v', source);
  write('SURK-test/checks/finite.mjs', `import { writeFileSync } from 'node:fs';
writeFileSync('results.json', '{"count":2}\\n');
console.log('{"count":2}');
`);
  assert.equal((await run()).status, 1);
  assert.equal(report().rocq.status, 'passed');
  assert.equal(report().finite.checks[0].status, 'failed');
  assert.equal(readFileSync(join(fixture, 'SURK-test/checks/results.json'), 'utf8'), '{"count":1}\n');
  console.log('PASS verification fixtures');
} finally {
  rmSync(fixture, { recursive: true, force: true });
}
