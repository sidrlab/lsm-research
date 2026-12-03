#!/usr/bin/env python3
"""Assert expected protected-corpus counts in the actual reference verifier output."""
import json
import pathlib
import sys
r = json.loads(pathlib.Path(sys.argv[1]).read_text())
assert r['status'] == 'passed'
assert r['rocq']['status'] == 'passed'
assert r['finite']['status'] == 'passed'
libs = r['rocq']['libraries']
modules = sum(len(x['modules']) for x in libs)
proofs = [x for x in r['rocq']['statements'] if x['kind'] == 'proof']
assert len(libs) == 8, len(libs)
assert modules == 81, modules
assert len(proofs) == 801, len(proofs)
assert all(x['status'] == 'verified' for x in proofs)
print('::notice title=R4 protected reference counts::801 verified proofs / 81 modules / 8 libraries; finite PASS; pinned R3 only, not integrated working branch')
