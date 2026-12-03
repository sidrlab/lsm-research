#!/usr/bin/env python3
"""Definition-only diagnostic slice of pinned R3. No theorem/hole is imported.
Source spans (comments excluded) and hashes are written next to the slice.
The only replaced original implementation is C28.node_dec (a hole in R3),
realized by a transparent, fully proved list/bool equality decision.
Cost is a local unit/nat stand-in used ONLY to expose CBpolicy control flow.
"""
import hashlib
import json
import pathlib
import re
import sys

ref, out = map(pathlib.Path, sys.argv[1:])
out.mkdir(parents=True, exist_ok=True)
base = ref / 'SURK-VIII-v1.0/drafts'
# Full-file hashes at 55f35ea; refuse a changed or accidental reference.
PINNED_INPUTS = {'F2.v.in': '8ee0afdab66bc232d143abf49f8e7d1fcbbd80e3aa9ed9239982a2a314e968be', 'LinearAccess.v.in': '9f13754fa46e3d1ab168577ae870fbd81c3e37f9cf28e45a1187431bbb8b34aa', 'C28Operational.v.in': '6bd37c544eee9ab08414d60ad12442aa31b8b714ba8d3b6e5f40fab8ceda22c9', 'AccessRegression.v.in': 'd35abef05e3f3f38940254ddfc7e5ff0d9ec84af625ade2bf284a9bce05cccc2'}
for filename, expected in PINNED_INPUTS.items():
    assert hashlib.sha256((base / filename).read_bytes()).hexdigest() == expected, filename
spans = []

def uncomment(s):
    # Rocq comments nest.
    level, i, chars = 0, 0, []
    while i < len(s):
        pair = s[i:i+2]
        if pair == '(*': level += 1; i += 2
        elif pair == '*)': level -= 1; i += 2
        else:
            if not level: chars.append(s[i])
            elif s[i] == '\n': chars.append('\n')
            i += 1
    assert level == 0
    return ''.join(chars)

def take(file, name):
    raw = (base / (file + '.v.in')).read_text()
    src = uncomment(raw)
    pattern = r'^(?:Definition|Fixpoint|Inductive|Record)\s+' + re.escape(name) + r'\b.*?(?=^(?:Definition|Fixpoint|Inductive|Record|Lemma|Theorem|Example|Section|End|Context|Variable|Arguments|Module)\b|\Z)'
    match = re.search(pattern, src, re.M | re.S)
    assert match, (file, name)
    text = match.group().strip()
    assert not re.search(r'\b(Admitted|Axiom|Parameter|admit)\b', text), (file, name)
    spans.append({'file': file + '.v.in', 'name': name,
                  'source_blob_sha256': hashlib.sha256(raw.encode()).hexdigest(),
                  'slice_sha256': hashlib.sha256(text.encode()).hexdigest()})
    return text + '\n'

preamble = 'From Stdlib Require Import Lists.List Bool.Bool Arith.PeanoNat Lia.\nImport ListNotations.\n'
s = preamble
s += 'Module F2.\n'
for name in ['row', 'valid', 'valid_rows', 'zero', 'xorv', 'dot', 'span_enum', 'span', 'sub']:
    s += take('F2', name)
s += 'End F2.\nImport F2.\n'
s += 'Definition Cost := unit.\nDefinition C (_:Cost) := nat.\n'
s += 'Module VIII_LinearAccess.\nSection R.\nContext (K:Cost) {State Cert:Type}.\n'
for name in ['Answer', 'transcript_rows', 'consistent']:
    s += take('LinearAccess', name)
s += 'Definition authentic n (q:list Answer) := valid_rows n (transcript_rows q).\n'
s += 'Variable rows:State->list row.\nVariable offset:State->list bool.\n'
s += take('LinearAccess', 'signature')
for name in ['Snapshot', 'Cmd', 'Frame', 'Policy']:
    s += take('LinearAccess', name)
s += 'End R.\nEnd VIII_LinearAccess.\n'
s += 'Module C28.\n'
for name in ['Node', 'Theta', 'Eval', 'child', 'Profile', 'valid_theta', 'Mode', 'accessible', 'trusted', 'signal']:
    s += take('C28Operational', name)
s += 'Definition node_dec : forall x y:Node,{x=y}+{x<>y}.\nProof. decide equality; apply Bool.bool_dec. Defined.\n'
for name in ['trustedb', 'accessibleb', 'Evidence', 'Cmd', 'Frame', 'initial', 'lookup', 'accepts', 'step']:
    s += take('C28Operational', name)
s += 'Section Inst.\nContext (k:nat).\n'
for name in ['words', 'pos', 'nC', 'coordC', 'enc', 'dep_coord', 'LArows', 'LAoffset', 'LAphi', 'LAA', 'LAAccept', 'LAmk']:
    s += take('C28Operational', name)
s += 'End Inst.\nEnd C28.\n'
s += 'Module Public.\nSection History.\nContext {State:Type}(root:State)(phi:State->list bool->State).\n'
s += take('AccessRegression', 'state_of')
s += 'End History.\n'
s += 'Definition CBK : Cost := tt.\n'
s += take('AccessRegression', 'CBState')
s += take('AccessRegression', 'CBpolicy')
s += 'End Public.\n'
(out / 'Extracted.v').write_text(s)
(out / 'extraction.json').write_text(json.dumps({'definitions': spans,
    'node_dec': 'transparent constructive realization, FiniteCarrier has independent proof too',
    'cost': 'unit/nat stand-in; NOT a proof of original Cost laws or run relation',
    'authentic': 'explicit n binder, same body as LinearAccess.authentic'}, indent=2)+'\n')
