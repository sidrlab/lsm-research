import { spawn } from 'node:child_process';
import {
  appendFileSync, closeSync, cpSync, mkdirSync, mkdtempSync, openSync,
  readFileSync, readdirSync, rmSync, writeFileSync,
} from 'node:fs';
import { tmpdir } from 'node:os';
import { basename, dirname, isAbsolute, join, relative, resolve } from 'node:path';
import { isDeepStrictEqual } from 'node:util';
import { verifyRocq } from './verify-rocq.mjs';

const [root, ...args] = process.argv.slice(2);
const update = args.includes('--update-reports');
const outputArg = args.find(arg => arg.startsWith('--output='));
if (args.length !== Number(update) + Number(Boolean(outputArg)) || outputArg === '--output=') {
  console.error('Usage: bash verification/check-rocq.sh [--output=DIR] [--update-reports]');
  process.exit(2);
}
const output = outputArg ? resolve(outputArg.slice('--output='.length)) : join(root, 'verification/results');
if (inside(output, root)) {
  console.error('The output directory must be separate from the repository root.');
  process.exit(2);
}
const marker = join(output, '.lsm-verification-output');
try {
  mkdirSync(output, { recursive: true });
  const entries = readdirSync(output);
  if (entries.length && !entries.includes(basename(marker))) {
    throw new Error('Use an empty output directory or one created by the verifier.');
  }
  writeFileSync(marker, '');
  rmSync(join(output, 'logs'), { recursive: true, force: true });
} catch (error) {
  console.error(error.message);
  process.exit(2);
}
const work = mkdtempSync(join(tmpdir(), 'lsm-verification-'));
const read = path => readFileSync(path, 'utf8');
const report = {
  schemaVersion: 1,
  ...(process.env.GITHUB_SHA ? { commit: process.env.GITHUB_SHA } : {}),
  status: 'failed',
  rocq: { status: 'failed', libraries: [], statements: [] },
  finite: { status: 'failed', nodeVersion: process.version, checks: [] },
};

function save(path, data) {
  mkdirSync(dirname(path), { recursive: true });
  writeFileSync(path, data);
}

function files(directory, skip) {
  return readdirSync(directory, { withFileTypes: true })
    .filter(entry => !skip(join(directory, entry.name)))
    .flatMap(entry => {
      const path = join(directory, entry.name);
      if (entry.isDirectory()) return files(path, skip);
      const rocqInput = entry.name === '_CoqProject' || entry.name.endsWith('.v');
      return entry.isFile() || (rocqInput && entry.isSymbolicLink()) ? [path] : [];
    });
}

function inside(directory, path) {
  const child = relative(directory, path);
  return child === '' || (child !== '..' && !child.startsWith('../') && !isAbsolute(child));
}

async function run(command, args, { cwd, log, stdout }) {
  const logPath = join(output, log);
  mkdirSync(dirname(logPath), { recursive: true });
  appendFileSync(logPath, `$ ${[command, ...args].join(' ')}\n`);
  const stderrFd = openSync(logPath, 'a');
  const stdoutFd = stdout ? openSync(stdout, 'w') : stderrFd;
  try {
    await new Promise((resolve, reject) => {
      const child = spawn(command, args, { cwd, stdio: ['ignore', stdoutFd, stderrFd] });
      child.on('error', error => reject(new Error(`${command}: ${error.message}. See ${log}`)));
      child.on('close', (code, signal) => {
        if (code === 0) resolve();
        else reject(new Error(`${command} ${args.at(-1) ?? ''}: ${signal ?? `exit ${code}`}. See ${log}`));
      });
    });
  } finally {
    if (stdout) closeSync(stdoutFd);
    closeSync(stderrFd);
  }
}

const legacyNodeField = new Map([
  ['SURK-III-v1.0/checks/surk-i.mjs', 'runtime'],
  ['SURK-III-v1.0/checks/surk-ii.mjs', 'node'],
  ['SURK-III-v1.0/checks/surk-iii.mjs', 'node'],
]);

function compareFinite(script, expected, actual) {
  const nodeField = legacyNodeField.get(script);
  if (!nodeField) return expected.equals(actual);
  const baseline = JSON.parse(expected);
  const result = JSON.parse(actual);
  if (result[nodeField] !== process.version || typeof baseline[nodeField] !== 'string') return false;
  delete baseline[nodeField];
  delete result[nodeField];
  return isDeepStrictEqual(baseline, result);
}

async function verifyFinite(paths) {
  // finite.mjs is the default entry point. Other suites are paired by basename.
  const suites = paths.filter(path => /\/checks\/[^/]+\.mjs$/.test('/' + path));
  // Catch an orphaned baseline, including deletion of an existing suite.
  const baselines = paths.filter(path => /\/checks\/(?:results|[^/]+-results)\.json$/.test('/' + path));
  const errors = [];
  for (const baseline of baselines) {
    const script = basename(baseline) === 'results.json'
      ? join(dirname(baseline), 'finite.mjs') : baseline.replace(/-results\.json$/, '.mjs');
    if (!suites.includes(script)) errors.push(`${baseline}: missing ${script}`);
  }
  for (const script of suites) {
    const directory = dirname(script);
    const baseline = basename(script) === 'finite.mjs'
      ? join(directory, 'results.json') : script.replace(/\.mjs$/, '-results.json');
    const prefix = `logs/finite/${script.slice(0, -4)}`;
    const item = { script, baseline, status: 'failed', log: prefix + '.log' };
    report.finite.checks.push(item);
    try {
      const expected = readFileSync(join(root, baseline));
      const chapter = dirname(directory);
      const copy = mkdtempSync(join(work, 'finite-'));
      cpSync(join(root, chapter), copy, { recursive: true, filter: path => !skip(path) });
      const stdout = join(output, prefix + '.stdout.json');
      await run(process.execPath, [basename(script)], {
        cwd: join(copy, relative(chapter, directory)), log: item.log, stdout,
      });
      const actual = readFileSync(stdout);
      const baselineCopy = join(copy, relative(chapter, baseline));
      item.results = JSON.parse(actual);
      save(join(output, prefix + '.expected.json'), expected);
      if (!compareFinite(script, expected, actual)) throw new Error('stdout differs from baseline');
      const written = readFileSync(baselineCopy);
      if (!written.equals(expected)) {
        save(join(output, prefix + '.written.json'), written);
        if (!compareFinite(script, expected, written)) throw new Error('written JSON differs from baseline');
      }
      item.comparison = legacyNodeField.get(script) ?? 'bytes';
      item.status = 'passed';
    } catch (error) {
      item.error = error.message;
      errors.push(`${script}: ${error.message}`);
    }
  }
  if (errors.length) throw new Error(errors.join('\n'));
}

const begin = '<!-- BEGIN GENERATED VERIFICATION -->';
const end = '<!-- END GENERATED VERIFICATION -->';

function section(document, markdown) {
  const start = document.indexOf(begin);
  const finish = document.indexOf(end);
  const block = `${begin}\n\n${markdown}\n\n${end}`;
  if (start === -1 && finish === -1) return document + (document.endsWith('\n') ? '\n' : '\n\n') + block + '\n';
  if (start < 0 || finish < start || document.lastIndexOf(begin) !== start || document.lastIndexOf(end) !== finish) {
    throw new Error('Invalid generated verification markers');
  }
  return document.slice(0, start) + block + document.slice(finish + end.length);
}

function render() {
  const proofs = report.rocq.statements.filter(item => item.kind === 'proof');
  const table = [
    '## Автоматический реестр доказательств',
    '',
    'Статус «проверено» требует успешной сборки, замкнутости Print Assumptions и независимой проверки ядром.',
    '',
    '| Имя Rocq | Исходник | Статус |',
    '|---|---|---|',
    ...proofs.map(item => `| \`${item.name}\` | [${item.source}:${item.line}](${item.source}#L${item.line}) | ${item.status === 'verified' ? 'проверено' : 'проверка не завершена'} |`),
  ];
  if (proofs.length === 0) table.push('| — | — | Имена не получены |');
  const summary = [
    '## Автоматический отчёт',
    '',
    `Rocq ${report.rocq.version ?? '—'}. Итог запуска — ${report.status === 'passed' ? 'успех' : 'ошибка'}.`,
    '',
    ...(report.rocq.inventory?.status === 'passed' ? [
      `Полнота корпуса подтверждена. Обязательных библиотек — ${report.rocq.inventory.requiredProjects}, обнаруженных — ${report.rocq.inventory.discoveredProjects}, зарегистрированных исходников — ${report.rocq.inventory.registeredSources}.`,
      '',
    ] : []),
    ...(report.rocq.kernel?.status === 'passed' ? [
      'Проверка ядра подтвердила отсутствие аксиом, type-in-type, небезопасной рекурсии и допущенной позитивности.',
      '',
    ] : []),
    '| Библиотека | Модули | Доказательства | Статус |',
    '|---|---:|---:|---|',
    ...report.rocq.libraries.map(library => `| ${library.project} | ${library.modules.length} | ${proofs.filter(item => item.project === library.project && item.status === 'verified').length} | ${library.status === 'passed' ? 'проверено' : 'проверка не завершена'} |`),
    '',
    '| Конечная проверка | Эталон | Статус |',
    '|---|---|---|',
    ...report.finite.checks.map(item => `| ${item.script} | ${item.baseline} | ${item.status === 'passed' ? 'совпадает' : 'ошибка'} |`),
  ];
  for (const result of [report.rocq, report.finite]) {
    if (result.error) summary.push('', '~~~text', result.error, '~~~');
  }
  return { 'THEOREM_REGISTRY.md': table.join('\n'), 'VERIFICATION_REPORT.md': summary.join('\n') };
}

function skip(path) {
  const local = relative(root, path);
  return inside(join(root, 'verification/results'), path)
    || /^(?:\.git|\.agents|\.codex|\.aws)(?:\/|$)/.test(local)
    || /(^|\/)(?:node_modules|_build)(?:\/|$)/.test(local)
    || /\.(?:vo|vos|vok|glob|aux)$/.test(path) || basename(path) === '.lia.cache';
}

try {
  const paths = files(root, skip).map(path => relative(root, path)).sort();
  for (const [result, verify] of [
    [report.rocq, () => verifyRocq({ root, work, output, paths, skip, run, result: report.rocq })],
    [report.finite, () => verifyFinite(paths)],
  ]) {
    try {
      await verify();
      result.status = 'passed';
    } catch (error) {
      result.error = error.message;
      console.error(error.message);
    }
  }
  if (report.rocq.status === 'passed' && report.finite.status === 'passed') report.status = 'passed';
  const documents = Object.entries(render()).map(([name, markdown]) => [
    name, section(read(join(root, name)), markdown),
  ]);
  for (const [name, document] of documents) save(join(output, name), document);
  if (update && report.status === 'passed') {
    for (const [name, document] of documents) save(join(root, name), document);
  }
  console.log(`Rocq: ${report.rocq.status}, finite: ${report.finite.status}. Results: ${output}`);
} catch (error) {
  report.status = 'failed';
  report.error = error.message;
  console.error(error.message);
} finally {
  save(join(output, 'results.json'), JSON.stringify(report, null, 2) + '\n');
  rmSync(work, { recursive: true, force: true });
}
process.exitCode = report.status === 'passed' ? 0 : 1;
