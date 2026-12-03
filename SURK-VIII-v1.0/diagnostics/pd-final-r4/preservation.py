#!/usr/bin/env python3
"""Git-object reconciliation. Never treats working-branch absence as preservation of R3."""
import argparse
import hashlib
import json
import pathlib
import subprocess

REF = '55f35ea08fb13a5366129b5e6b45458299ddfe8a'
PROTECTED = 'e50316ac87f0ae76c7fa4695bbc3b7faacf8e879'
FROZEN = '590bb0a94ff5c229951c226dfa107bc867215564'
BASE = '9da5efb0bb619fb3c89973a6a1143ef61f69eb70'
FROZEN_FILES = ['SURK-VIII-v1.0/' + s + '.md' for s in
                ['FOUNDATIONS', 'COUNTERMODELS', 'LSM-N01', 'LSM-N04', 'REFLEXIVE_TRANSITION']]

def git(*args):
    return subprocess.check_output(['git', *args], text=True).strip()

def tree(sha):
    result = {}
    for line in git('ls-tree', '-r', sha).splitlines():
        meta, path = line.split('\t')
        result[path] = meta.split()[2]
    return result

p = argparse.ArgumentParser()
p.add_argument('--out', required=True)
a = p.parse_args()
r, c, f, b, h = map(tree, [REF, PROTECTED, FROZEN, BASE, 'HEAD'])
protected = {path: blob for path, blob in c.items() if path.endswith('.v') or pathlib.PurePosixPath(path).name == '_CoqProject'}
ref_formal = {path: blob for path, blob in r.items() if path.endswith('.v') or pathlib.PurePosixPath(path).name == '_CoqProject'}
assert protected == ref_formal, 'R3 protected blob mismatch'
assert all(f[path] == r[path] for path in FROZEN_FILES)
# Existing branch corpus is smaller; do NOT claim it contains 801/81/8.
base_formal = {path: blob for path, blob in b.items() if path.endswith('.v') or pathlib.PurePosixPath(path).name == '_CoqProject'}
head_formal = {path: blob for path, blob in h.items() if path.endswith('.v') or pathlib.PurePosixPath(path).name == '_CoqProject'}
assert base_formal == head_formal, 'Working branch protected inputs changed'
assert not git('diff', '--name-only', 'HEAD', '--', '*.v', '*_CoqProject')
drafts = {path: blob for path, blob in r.items() if path.startswith('SURK-VIII-v1.0/drafts/') and path.endswith('.v.in')}
assert len(drafts) == 33
manifest = json.loads(git('show', REF + ':verification/corpus.json'))
report = {
    'reference_sha': REF, 'working_head': git('rev-parse', 'HEAD'),
    'branch': git('branch', '--show-current'),
    'reference_protected_blobs_identical': True,
    'reference_frozen_blobs_identical': True,
    'working_branch_baseline_formal_blobs_identical': True,
    'working_branch_is_R3': False,
    'reference_protected_modules': sum(path.endswith('.v') for path in protected),
    'reference_project_count': sum(path.endswith('_CoqProject') for path in protected),
    'reference_corpus_manifest': manifest,
    'protected_blobs': protected,
    'frozen_blobs': {path: r[path] for path in FROZEN_FILES},
    'draft_blobs': drafts,
    'draft_inventory_sha256': hashlib.sha256(json.dumps(drafts, sort_keys=True).encode()).hexdigest(),
}
pathlib.Path(a.out).write_text(json.dumps(report, indent=2, ensure_ascii=False) + '\n')
print('PASS: pinned reference blobs reconciled; working branch baseline intact (NOT R3).')
