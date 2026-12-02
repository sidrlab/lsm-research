# PD-43 diagnostic archive reproduction

These read-only checks audit evidence, not proof validity. Download exact artifacts 15565257891 (diagnostic) and 15566360523 (canonical) from runs 46799520093 and 46799481741. Use a local repository containing the four immutable commits. In shell:

```sh
sha256sum github-actions-artifact-15565257891.zip github-actions-artifact-15566360523.zip
git diff --name-only c03e5c96f840404494797e74ffb01edcd82391f7 b3da9a1b7c967b15593b4aac35b2c7e6c0de6ee8
git diff --name-only e50316ac87f0ae76c7fa4695bbc3b7faacf8e879 c03e5c96f840404494797e74ffb01edcd82391f7 -- '*.v' '*/_CoqProject' verification/
```

Archive validation reference algorithm (Python stdlib, no Rocq invocation). Run from repository root with both ZIPs in working directory. The underlying archive was independently inspected using equivalent Python calculations; this consolidated snippet is supplied for repeatability, not an additional claimed execution.

```python
import csv, io, re, hashlib, subprocess, zipfile, json
from collections import Counter

d = zipfile.ZipFile("github-actions-artifact-15565257891.zip")
c = zipfile.ZipFile("github-actions-artifact-15566360523.zip")
S = "c03e5c96f840404494797e74ffb01edcd82391f7"
def rows(z,p):
    return list(csv.DictReader(io.StringIO(z.read(p).decode()),delimiter="\t"))
p = "signatures/"
inv = rows(d,p+"inventory.tsv")
ctx = {r["qualified_name"]:r["context_status"] for r in rows(d,p+"context.tsv")}
assert len(inv)==len(ctx)==1606
byname = {r["qualified_name"]:r for r in inv}
assert len(byname)==1606
tags=set("prf thm def ex inst coe subclass canonstruc scheme ax".split())
rebuilt={}
source_holes=set()
# Nested comment removal preserving byte offsets; source strings retained.
def uncomments(b):
    a=bytearray(b); i=depth=0; string=False
    while i<len(b):
        if depth:
            if b[i:i+2]==b"(*":
                depth+=1; a[i:i+2]=b"  "; i+=2; continue
            if b[i:i+2]==b"*)":
                depth-=1; a[i:i+2]=b"  "; i+=2; continue
            a[i]=32; i+=1; continue
        if not string and b[i:i+2]==b"(*":
            depth=1; a[i:i+2]=b"  "; i+=2; continue
        if b[i:i+1]==b'"':
            if string and b[i:i+2]==b'""':
                i+=2; continue
            string=not string
        i+=1
    assert depth==0
    return bytes(a)
for lib in sorted({r["library"] for r in inv}):
    base=p+lib+"/"
    src=d.read(base+"source.v.in")
    path="SURK-VIII-v1.0/drafts/"+lib+".v.in"
    expected=subprocess.check_output(["git","rev-parse",S+":"+path]).decode().strip()
    assert hashlib.sha1(b"blob "+str(len(src)).encode()+b"\0"+src).hexdigest()==expected
    glob=d.read(base+"source.glob").decode().splitlines()
    assert glob[:2]==["DIGEST "+hashlib.md5(src).hexdigest(),"F"+lib]
    for line in glob[2:]:
        m=re.fullmatch(r"(\w+) (\d+):(\d+) (\S+) (\S+)",line)
        if not m: continue
        tag,b,e,scope,name=m.groups(); b=int(b); e=int(e)
        if tag not in tags or src[b:e+1]!=name.encode(): continue
        q=".".join([lib]+([] if scope=="<>" else [scope])+[name])
        assert q not in rebuilt
        rebuilt[q]=(tag,b)
    rr=sorted([r for r in inv if r["library"]==lib],key=lambda r:int(r["byte_offset"]))
    clean=uncomments(src)
    for j,r in enumerate(rr):
        start=int(r["byte_offset"])
        end=int(rr[j+1]["byte_offset"]) if j+1<len(rr) else len(src)
        n=len(re.findall(rb"\bAdmitted\s*\.",clean[start:end]))
        assert n<=1
        if n: source_holes.add(r["qualified_name"])
assert rebuilt=={q:(r["kind"],int(r["byte_offset"])) for q,r in byname.items()}
deps={}; kinds=Counter()
for q,r in byname.items():
    base=p+r["library"]+"/"
    a=d.read(base+"assumptions-"+r["index"]+".out").decode()
    t=d.read(base+"type-"+r["index"]+".out").decode()
    assert a.strip() and t.strip()
    head=a.splitlines()[0]
    assert head in ("Closed under the global context","Axioms:")
    closed=head=="Closed under the global context"
    assert closed==(ctx[q]=="CLOSED_REPORTED")
    kinds[r["kind"],closed]+=1
    deps[q]=set(re.findall(r"^([\w.']+)[ \t]*(?::|\n[ \t]+:)", "\n".join(a.splitlines()[1:]),re.M))
    assert closed== (not deps[q])
holes={q for q,v in deps.items() if q in v}
assert set().union(*deps.values())==holes==source_holes
assert len(holes)==607
assert kinds==Counter({("def",True):810,("prf",False):560,("def",False):236})
assert len([q for q,v in deps.items() if v and q not in v])==189
pending={q:v-{q} for q,v in deps.items()}; done=set()
while pending:
    ready={q for q,v in pending.items() if v<=done}
    assert ready
    done|=ready
    pending={q:v for q,v in pending.items() if q not in ready}
j=json.loads(c.read("corpus/results.json"))
assert j["commit"]==S and j["status"]=="passed"
r=j["rocq"]
assert Counter((x["kind"],x["status"],x["assumptions"]) for x in r["statements"])==Counter({("proof","verified","Closed under the global context"):801,("definition","verified","Closed under the global context"):466})
assert r["kernel"]["status"]=="passed" and set(r["kernel"]["conditions"].values())=={"<none>"}
assert r["inventory"]["registeredSources"]==81 and len(r["libraries"])==8
assert j["finite"]["status"]=="passed" and len(j["finite"]["checks"])==8
print("PD-42 evidence reconciliation PASS; no VIII proof certificate")
```

For fresh draft elaboration use the diagnostic branch's exact pinned workflow and script; do not register drafts. The independently observed archive identity, classification and limits are recorded in PROOF_DESIGN_CHECKPOINT_43.md. No generated projections or actual proof bodies are certified by this script.
