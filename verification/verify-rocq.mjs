import { createHash } from 'node:crypto';
import { cpSync, existsSync, lstatSync, mkdirSync, readFileSync, writeFileSync } from 'node:fs';
import { basename, dirname, join, relative, resolve } from 'node:path';

const read = path => readFileSync(path, 'utf8');
const words = text => text.trim().split(/\s+/).filter(Boolean);
const closed = 'Closed under the global context';
const kernelConditions = [
  'Axioms',
  'Constants/Inductives relying on type-in-type',
  'Constants/Inductives relying on unsafe (co)fixpoints',
  'Inductives whose positivity is assumed',
];
const corpusManifest = 'verification/corpus.json';

function readCorpus(root) {
  let corpus;
  try {
    corpus = JSON.parse(read(join(root, corpusManifest)));
  } catch (error) {
    throw new Error(`${corpusManifest}: ${error.code === 'ENOENT' ? 'required corpus manifest missing' : error.message}`);
  }
  if (!corpus || typeof corpus !== 'object' || Array.isArray(corpus) || !Object.keys(corpus).length) {
    throw new Error(`${corpusManifest}: expected a nonempty map of _CoqProject paths to required .v files`);
  }
  for (const [project, sources] of Object.entries(corpus)) {
    if (basename(project) !== '_CoqProject' || !Array.isArray(sources) || !sources.length ||
        sources.some(source => typeof source !== 'string' || !source.endsWith('.v')) ||
        new Set(sources.map(source => join(dirname(project), source))).size !== sources.length) {
      throw new Error(`${corpusManifest}: invalid required library entry for ${project}`);
    }
  }
  return Object.entries(corpus);
}

function checkInventory(corpus, projectPaths, sources, owner, result) {
  const missingProjects = corpus.filter(([project]) => !projectPaths.includes(project)).map(([project]) => project);
  const missingSources = [];
  for (const [project, requiredFiles] of corpus) {
    if (missingProjects.includes(project)) continue;
    for (const file of requiredFiles) {
      const source = join(dirname(project), file);
      if (owner.get(source)?.project !== project) missingSources.push({ project, source });
    }
  }
  const unregisteredSources = sources.filter(source => !owner.has(source));
  const diagnostics = [
    ...missingProjects.map(project => `Required Rocq project missing: ${project}`),
    ...missingSources.map(({ project, source }) => `Required Rocq source missing from ${project}: ${source}`),
    ...unregisteredSources.map(source => `Rocq source missing from every _CoqProject: ${source}`),
  ];
  result.inventory = {
    manifest: corpusManifest,
    status: diagnostics.length ? 'failed' : 'passed',
    requiredProjects: corpus.length,
    discoveredProjects: projectPaths.length,
    registeredSources: owner.size,
    missingProjects, missingSources, unregisteredSources,
  };
  if (diagnostics.length) throw new Error(diagnostics.join('\n'));
}

// Preserve Rocq's byte offsets when masking comments and quoted strings.
function maskTrivia(source) {
  const masked = Buffer.from(source);
  let depth = 0;
  let quoted = false;
  for (let i = 0; i < source.length; i++) {
    const first = source[i];
    const second = source[i + 1];
    if (first === 34) {
      masked[i] = 32;
      if (quoted && second === 34) masked[++i] = 32;
      else quoted = !quoted;
    } else if (!quoted && first === 40 && second === 42) {
      depth++;
      masked[i] = masked[++i] = 32;
    } else if (!quoted && depth && first === 42 && second === 41) {
      depth--;
      masked[i] = masked[++i] = 32;
    } else if ((depth || quoted) && first !== 10 && first !== 13) {
      masked[i] = 32;
    }
  }
  return masked;
}

function lineAt(source, offset) {
  return source.subarray(0, offset).toString().split('\n').length;
}

function checkProofPolicy(input, source) {
  const masked = maskTrivia(input);
  const text = masked.toString();
  const forbidden = /(?<![\p{L}\p{N}_'])(?:Admitted|admit|Abort|Admit\s+Obligations)(?![\p{L}\p{N}_'])/u.exec(text);
  if (forbidden) {
    const line = lineAt(masked, Buffer.byteLength(text.slice(0, forbidden.index)));
    throw new Error(`${source}:${line}: unfinished proof (${forbidden[0]})`);
  }
  return masked;
}

function configValue(config, key) {
  const line = config.split('\n').find(line => line.startsWith(key + ' ='));
  if (!line) throw new Error(`Rocq makefile did not emit ${key}`);
  return line.slice(key.length + 2).trim();
}

async function discoverProject(project, context) {
  const { work, paths, run } = context;
  const cwd = join(work, 'source', dirname(project));
  const projectFile = basename(project);
  const sourceList = join(work, 'sources.txt');
  const log = 'logs/rocq/projects.log';
  await run('rocq', ['makefile', '-sources-of', '.v', '-f', projectFile], { cwd, log, stdout: sourceList });
  const sources = words(read(sourceList)).map(path => relative(join(work, 'source'), resolve(cwd, path)));
  if (!sources.length) throw new Error(`${project}: no Rocq sources`);
  for (const source of sources) {
    if (!paths.includes(source)) throw new Error(`${project}: source outside the snapshot or missing: ${source}`);
  }

  const makefile = 'VerificationCoqMakefile';
  await run('rocq', ['makefile', '-f', projectFile, '-o', makefile, '--no-rocq-package-warning'], { cwd, log });
  const config = read(join(cwd, makefile + '.conf'));
  const flags = words(configValue(config, 'COQMF_COQLIBS'));
  for (let index = 0; index < flags.length;) {
    const option = flags[index++];
    if (!['-I', '-Q', '-R'].includes(option) || !flags[index]) {
      throw new Error(`${project}: unexpected load path: ${flags.join(' ')}`);
    }
    flags[index] = resolve(cwd, flags[index]);
    index += option === '-I' ? 1 : 2;
  }
  const extra = configValue(config, 'COQMF_OTHERFLAGS');
  const tokens = extra.match(/'(?:[^']|'\\'')*'/g) ?? [];
  if (tokens.join(' ') !== extra) throw new Error(`${project}: cannot read Rocq compiler options: ${extra}`);
  const compilerFlags = tokens.map(token => token.slice(1, -1).replaceAll("'\\''", "'"));
  return { project, cwd, sources, flags, compilerFlags, modules: [], status: 'pending' };
}

function sharedLoadPath(projects) {
  const mappings = new Map();
  for (const { flags } of projects) {
    for (let index = 0; index < flags.length;) {
      const option = flags[index];
      const group = flags.slice(index, index + (option === '-I' ? 2 : 3));
      mappings.set(JSON.stringify(group), group);
      index += group.length;
    }
  }
  return [...mappings.values()].flat();
}

const constantKinds = new Set(['prf', 'thm', 'def', 'ex', 'inst', 'coe', 'subclass', 'canonstruc', 'scheme']);
const theoremKinds = new Set(['prf', 'thm', 'ex']);

function discoverStatements(glob, timings, input, masked, source, project) {
  const rows = glob.split('\n');
  if (rows[0] !== 'DIGEST ' + createHash('md5').update(input).digest('hex') ||
      !rows[1]?.startsWith('F') || rows[1].length < 2) {
    throw new Error(`${source}: invalid Rocq globalization header`);
  }
  const module = rows[1].slice(1);
  const declarations = [];
  for (const row of rows.slice(2)) {
    const hit = /^(\S+) (\d+):(\d+) (\S+) (\S+)$/.exec(row);
    if (!hit || !constantKinds.has(hit[1])) continue;
    const [, tag, offset, end, scope, id] = hit;
    const spelling = input.subarray(Number(offset), Number(end) + 1).toString();
    // Generated induction principles reuse the location of the inductive type.
    if (spelling !== id && !(id.startsWith('Unnamed_thm') && /^Goal\b/.test(spelling))) continue;
    declarations.push({ tag, offset: Number(offset), scope, id });
  }
  declarations.sort((a, b) => a.offset - b.offset);

  const statements = new Map();
  let next = 0;
  let active = [];
  for (const hit of timings.matchAll(/^Chars (\d+) - (\d+) /gm)) {
    const start = Number(hit[1]);
    const finish = Number(hit[2]);
    const command = masked.subarray(start, finish).toString().trim();
    const current = [];
    while (declarations[next]?.offset < finish) {
      const declaration = declarations[next++];
      if (declaration.offset >= start) current.push(declaration);
    }
    if (/\b(?:Fail|Succeed)\b/u.test(command.split(/[:=]/, 1)[0])) continue;
    if (/^(?:Next\s+Obligation|Obligation\b)/.test(command)) active = [];
    if (current.length) {
      active = current.map(({ tag, offset, scope, id }) => {
        const statement = {
          name: [module, ...(scope === '<>' ? [] : [scope]), id].join('.'),
          source, line: lineAt(masked, offset), project,
          kind: theoremKinds.has(tag) ? 'proof' : 'definition',
          status: 'pending',
        };
        if (!/^Goal\b/u.test(command)) statements.set(statement.name, statement);
        return statement;
      });
    }
    const close = /^(?:(?:Time|Local|Global)\s+)*(?:Qed|Defined|Save)(?:\s+([\p{L}\p{N}_']+))?\s*\.$/u.exec(command);
    const exactProof = /^Proof\s+(?!(?:using|with)\b|\.)/u.test(command);
    if (close || exactProof) {
      for (const statement of active) {
        statement.kind = 'proof';
        if (close?.[1]) {
          statements.delete(statement.name);
          statement.name = statement.name.slice(0, statement.name.lastIndexOf('.') + 1) + close[1];
          statements.set(statement.name, statement);
        }
      }
      active = [];
    }
  }
  return { module, statements: [...statements.values()] };
}

async function auditModules(context, loads, modules) {
  const { output, work, run } = context;
  const auditDirectory = join(work, 'audit');
  mkdirSync(auditDirectory);
  const original = [];
  const commands = [];
  const statements = modules.flatMap(module => module.statements);
  const outName = (type, index) => `${type}-${index}`;
  for (const { name } of modules) commands.push(`Require ${name}.`);
  if (statements.some(item => item.kind === 'definition')) {
    commands.push('Goal True.', 'Proof.');
    for (const [index, item] of statements.entries()) {
      if (item.kind !== 'definition') continue;
      commands.push(
        `Redirect "${outName('sort', index)}" let typ := type of (@${item.name}) in let sort := type of typ in`,
        '  lazymatch sort with Prop => idtac "proof" | SProp => idtac "proof" | _ => idtac "definition" end.',
      );
      original.push(index);
    }
    commands.push('exact I.', 'Qed.');
  }
  for (const [index, item] of statements.entries()) {
    commands.push(`Redirect "${outName('assumptions', index)}" Print Assumptions ${item.name}.`);
  }
  const audit = 'GeneratedVerificationAudit.v';
  const script = commands.join('\n') + '\n';
  writeFileSync(join(auditDirectory, audit), script);
  writeFileSync(join(output, 'logs/rocq', audit), script);
  const log = 'logs/rocq/assumptions.log';
  try {
    await run('rocq', ['compile', '-q', ...loads, '-output-directory', auditDirectory, audit],
      { cwd: auditDirectory, log });
  } finally {
    for (const [index, item] of statements.entries()) {
      const assumptions = join(auditDirectory, outName('assumptions', index) + '.out');
      if (existsSync(assumptions)) {
        item.assumptions = read(assumptions).trim();
        item.log = `logs/rocq/assumptions/${index}.txt`;
        mkdirSync(join(output, dirname(item.log)), { recursive: true });
        cpSync(assumptions, join(output, item.log));
      }
    }
  }
  for (const index of original) {
    const kind = read(join(auditDirectory, outName('sort', index) + '.out')).trim();
    if (!['proof', 'definition'].includes(kind)) throw new Error(`Invalid Rocq sort audit for ${statements[index].name}`);
    statements[index].kind = kind;
  }
  const invalid = statements.filter(item => item.assumptions !== closed);
  if (invalid.length) throw new Error(`Print Assumptions: open or missing context: ${invalid.map(item => item.name).join(', ')}`);
}

export async function verifyRocq(context) {
  const { root, work, output, paths, skip, run, result } = context;
  const snapshot = join(work, 'source');
  const version = join(work, 'rocq-version.txt');
  await run('rocq', ['--version'], { cwd: root, log: 'logs/rocq/version.log', stdout: version });
  const versionText = read(version);
  writeFileSync(join(output, 'logs/rocq/version.log'), versionText);
  result.versionOutput = versionText.trim();
  result.version = /version ([^\s]+)/.exec(versionText)?.[1];
  if (result.version !== '9.3.0') throw new Error(`Expected Rocq 9.3.0, found ${result.version ?? 'unknown'}`);

  const corpus = readCorpus(root);
  const projectPaths = paths.filter(path => basename(path) === '_CoqProject');
  const sources = paths.filter(path => path.endsWith('.v'));
  const indirectInputs = [...projectPaths, ...sources].filter(path => !lstatSync(join(root, path)).isFile());
  if (indirectInputs.length) throw new Error(`Rocq inputs must be regular files: ${indirectInputs.join(', ')}`);
  cpSync(root, snapshot, { recursive: true, filter: path => !skip(path) });
  const projects = [];
  const owner = new Map();
  for (const project of projectPaths) {
    const library = await discoverProject(project, context);
    projects.push(library);
    result.libraries.push({ project, status: 'pending', modules: library.modules });
    for (const source of library.sources) {
      if (owner.has(source)) throw new Error(`${source}: listed in more than one _CoqProject`);
      owner.set(source, library);
    }
  }
  checkInventory(corpus, projectPaths, sources, owner, result);
  const masked = new Map(sources.map(source => [source, checkProofPolicy(readFileSync(join(snapshot, source)), source)]));
  const loads = sharedLoadPath(projects);
  const orderFile = join(work, 'order.txt');
  await run('rocq', ['dep', '-sort', ...loads, ...owner.keys()], {
    cwd: snapshot, log: 'logs/rocq/dependencies.log', stdout: orderFile,
  });
  const order = words(read(orderFile)).map(path => relative(snapshot, resolve(snapshot, path)));
  writeFileSync(join(output, 'logs/rocq/build-order.txt'), order.join('\n') + '\n');
  if (order.length !== owner.size || new Set(order).size !== owner.size || order.some(source => !owner.has(source))) {
    throw new Error('rocq dep did not return exactly the discovered sources');
  }
  const modules = [];
  for (const source of order) {
    const library = owner.get(source);
    const path = join(snapshot, source);
    const timings = join(work, 'timings.txt');
    await run('rocq', ['compile', '-q', ...loads, ...library.compilerFlags, '-time-file', timings, relative(library.cwd, path)],
      { cwd: library.cwd, log: 'logs/rocq/compile.log' });
    const compiled = path.slice(0, -2);
    if (!existsSync(compiled + '.vo')) throw new Error(`${source}: missing compiled .vo`);
    const input = readFileSync(path);
    const found = discoverStatements(read(compiled + '.glob'), read(timings), input, masked.get(source), source, library.project);
    const name = found.module;
    if (modules.some(module => module.name === name)) throw new Error(`Duplicate Rocq module ${name}`);
    modules.push({ name, statements: found.statements });
    library.modules.push({ name, source, sha256: createHash('sha256').update(input).digest('hex') });
    result.statements.push(...found.statements);
  }
  const kernelLog = 'logs/rocq/kernel.log';
  await run('rocq', ['check', '-silent', '-o', ...loads.filter((value, index) => value !== '-I' && loads[index - 1] !== '-I'),
    ...modules.map(module => module.name)], { cwd: snapshot, log: kernelLog });
  const summary = read(join(output, kernelLog)).split('\n');
  result.kernel = { log: kernelLog, status: 'failed', conditions: {} };
  for (const condition of kernelConditions) {
    const line = summary.find(line => line.startsWith(`* ${condition}:`));
    result.kernel.conditions[condition] = line?.slice(condition.length + 3).trim() || null;
  }
  const unsafe = kernelConditions.filter(condition => result.kernel.conditions[condition] !== '<none>');
  if (unsafe.length) throw new Error(`Kernel audit: ${unsafe.join(', ')}. See ${kernelLog}`);
  result.kernel.status = 'passed';
  await auditModules(context, loads, modules);
  result.statements.sort((a, b) => a.source.localeCompare(b.source, 'en') || a.line - b.line);
  result.statements.forEach(item => { item.status = 'verified'; });
  result.libraries.forEach(item => { item.status = 'passed'; });
}
