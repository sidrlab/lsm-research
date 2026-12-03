#!/usr/bin/env python3
"""Conservative source declaration delta, NOT a semantic audit or Rocq parser.
Includes unchanged-in-name declarations with changed comment-free bodies.
Compare against compiler inventory separately; no coverage percentage claimed.
"""
import hashlib
import json
import pathlib
import re
import subprocess
import sys
sys.path.insert(0, str(pathlib.Path(__file__).parent))
# extract.py is a CLI; import only its comment function without running it.
namespace = {}
code = pathlib.Path(__file__).with_name('extract.py').read_text()
exec(code[code.index('def uncomment('):code.index('\ndef take(')], namespace)
uncomment = namespace['uncomment']
REF = '55f35ea08fb13a5366129b5e6b45458299ddfe8a'
BEFORE = subprocess.check_output(['git','rev-parse','9d7f9d7^'],text=True).strip()
FILES = ['AccessRegression','C28Operational','FiniteSupport','GraphFactors','Linear','ModelBridges']

def declarations(sha, stem):
    path='SURK-VIII-v1.0/drafts/'+stem+'.v.in'
    raw=subprocess.check_output(['git','show',sha+':'+path],text=True)
    text=uncomment(raw)
    tokens=list(re.finditer(r'^(Module|Section|End|Definition|Fixpoint|Inductive|Record|Lemma|Theorem|Example|Arguments|Context|Variable|Variables|Import|Require|From|Set)\b[^\n]*',text,re.M))
    stack=[]; rows={}
    for i,m in enumerate(tokens):
        kind=m.group(1)
        if kind in ['Module','Section']:
            name=re.match(r'\w+\s+(\w+)',m.group()).group(1)
            # No functor aliases in these added blocks; module aliases do not open a scope.
            if ':=' not in m.group(): stack.append((kind,name))
        elif kind=='End':
            if stack: stack.pop()
        elif kind in ['Definition','Fixpoint','Inductive','Record','Lemma','Theorem','Example']:
            name=re.match(r'\w+\s+(\w+)',m.group()).group(1)
            qual='.'.join([stem]+[name for k,name in stack if k=='Module']+[name])
            end=tokens[i+1].start() if i+1<len(tokens) else len(text)
            body=' '.join(text[m.start():end].split())
            rows[qual]={'file':path,'line':text[:m.start()].count('\n')+1,
                        'name':qual,'kind':kind,'source_sha256':hashlib.sha256(body.encode()).hexdigest(),
                        'status':'OPEN','review':'NOT_REVIEWED',
                        'proof':'SELF_HOLE' if 'Admitted.' in body else 'DEPENDENCIES_NOT_CHECKED'}
    return rows

known = {
 'C28_LA_wellformed': ('FALSE','R4-01'),
 'C28_LA_sound': ('FALSE','R4-02'),
 'C28_LA_independent': ('FALSE','R4-02/03'),
 'C28_LA_dependent_coding': ('FALSE','R4-01/03'),
 'C28_LA_dependent_span': ('CONTRACT MISMATCH','R4-03'),
 'C28_LA_cut_rank': ('VACUOUS','R4-03'),
 'state_of': ('CONTRACT MISMATCH','R4-05'),
 'CBpolicy': ('CONTRACT MISMATCH','R4-06'),
 'Public_not_exact_factor': ('FALSE','R4-06'),
 'relative_contract_operational_transfer': ('CONTRACT MISMATCH','R4-07'),
 'relative_certified_transitive': ('OPEN','R4-08: algebraic counterexample; full concrete instantiation pending'),
}
rows=[]
for stem in FILES:
    old,new=declarations(BEFORE,stem),declarations(REF,stem)
    for name,row in new.items():
        if name not in old or row['source_sha256']!=old[name]['source_sha256']:
            row['delta']='ADDED' if name not in old else 'CHANGED'
            short=name.split('.')[-1]
            if short in known: row['status'],row['review']=known[short]
            rows.append(row)
output={'reference':REF,'before_R3':BEFORE,
        'scope':'source-level delta of six R3 files; OPEN means no completed independent line review',
        'count':len(rows),'declarations':rows}
pathlib.Path(sys.argv[1]).write_text(json.dumps(output,ensure_ascii=False,indent=2)+'\n')
print('Source delta entries:',len(rows))
