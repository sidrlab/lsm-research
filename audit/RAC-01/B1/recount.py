"""Запуск из корня. Прямой обход commit/tree в формате Git SHA-1."""
import csv
import hashlib
import itertools
import json
import subprocess
from collections import defaultdict
from functools import cache
from pathlib import Path

A = Path("audit/RAC-01")
B = A / "B1"


def rows(name):
    with (A / (name + ".tsv")).open() as f:
        return list(csv.DictReader(f, delimiter="\t"))


@cache
def obj(kind, oid):
    return subprocess.check_output(["git", "cat-file", kind, oid])


@cache
def commit(oid):
    header = obj("commit", oid).split(b"\n\n", 1)[0].decode().splitlines()
    return header[0].split()[1], [x[7:] for x in header if x.startswith("parent ")]


@cache
def ancestors(oid):
    return {oid}.union(*(ancestors(p) for p in commit(oid)[1]))


@cache
def tree(oid):
    data = obj("tree", oid)
    i = 0
    result = {}
    while i < len(data):
        j = data.index(0, i)
        mode, name = data[i:j].decode().split(" ", 1)
        child = data[j+1:j+21].hex()
        i = j + 21
        if mode == "40000":
            result.update({name + "/" + p: e for p, e in tree(child).items()})
        else:
            result[name] = mode, "commit" if mode == "160000" else "blob", child
    return result


def files(sha):
    return tree(commit(sha)[0])


def unique(items):
    data = list(items)
    assert len(set(data)) == len(data)
    return set(data)


scope = {r["snapshot"]: r["sha"] for r in rows("BRANCH_SCOPE")}
history = set.union(*(ancestors(s) for s in scope.values()))
versions = defaultdict(set)
for key, sha in scope.items():
    for p, e in files(sha).items():
        versions[p, *e].add(key)
fields = ("path", "mode", "kind", "oid")
register = rows("FILE_REGISTER")
assert unique(tuple(r[f] for f in fields) for r in register) == versions.keys()
for r in register:
    assert set(r["snapshots"].split(",")) == versions[tuple(r[f] for f in fields)]
hist = {(p, *e) for s in history for p, e in files(s).items()} - versions.keys()
old = rows("HISTORY_ONLY_FILES")
assert unique(tuple(r[f] for f in fields) for r in old) == hist
for r in old:
    assert r["example_commit"] in history
    assert files(r["example_commit"])[r["path"]] == tuple(r[f] for f in fields[1:])
pairs = rows("BRANCH_GRAPH")
assert unique((r["a"], r["b"]) for r in pairs) == set(itertools.combinations(scope, 2))
for r in pairs:
    a, b = (ancestors(scope[r[k]]) for k in ("a", "b"))
    common = a & b
    bases = common - {p for c in common for p in commit(c)[1]}
    assert bases == set(r["merge_bases"].split(","))
    assert (len(a-b), len(b-a)) == (int(r["only_a"]), int(r["only_b"]))
commits = set()
diffs = set()
for r in rows("BRANCH_REGISTER"):
    key, s = r["snapshot"], r["sha"]
    assert s == scope[key]
    others = set(scope.values()) - {s}
    only = ancestors(s) - set.union(*(ancestors(t) for t in others))
    assert len(only) == int(r["commits_only_this_tip"])
    remote = {x["snapshot"] for x in rows("BRANCH_SCOPE") if x["scope"] == "remote" and x["sha"] != s}
    assert sum(not (versions[p,*e] & remote) for p,e in files(s).items()) == int(r["versions_absent_other_remote_tips"])
    for c in ancestors(s) - ancestors(scope["S08"]):
        commits.add((key, c, "yes" if c in only else "no"))
    for ref in ("S07", "S08"):
        before, after = files(scope[ref]), files(s)
        for p in before.keys() | after.keys():
            x, y = before.get(p), after.get(p)
            if x != y:
                diffs.add((key, ref, "M" if x and y else "A" if y else "D", p, x[-1] if x else "-", y[-1] if y else "-"))
assert commits == unique((r["snapshot"],r["commit_not_in_main"],r["only_distinct_tip"]) for r in rows("BRANCH_COMMITS"))
assert diffs == unique(tuple(r.values()) for r in rows("BRANCH_DIFF"))
print("commits, pairs, paths, variants, historical:",len(history),len(pairs),len({p for p,*_ in versions}),len(versions),len(hist))

base = files(scope["S21"])
manifest = json.loads(obj("blob",base["verification/corpus.json"][-1]))
protected = {"LICENSE","verification/corpus.json",*manifest}
protected.update(str(Path(project).parent / path) for project, paths in manifest.items() for path in paths)
assert protected == unique(r["path"] for r in rows("PROTECTED_SOURCES"))
for r in rows("PROTECTED_SOURCES"):
    p = r["path"]
    for sha in [*r["snapshots_with_equal_bytes"].split(","),"293f03aed33bca9e61fe28381a874f3dc25147b8"]:
        assert files(sha)[p] == base[p]
    assert base[p][-1] == r["git_blob"]
    assert hashlib.sha256(obj("blob",r["git_blob"])).hexdigest() == r["sha256"]
frozen = {p:e for p,e in files(scope["S11"]).items() if p.startswith("SURK-VIII-v1.0/")}
for sha in (scope["S07"], "293f03aed33bca9e61fe28381a874f3dc25147b8"):
    assert all(files(sha)[p] == e for p,e in frozen.items())
print("protected, frozen:", len(protected), len(frozen))

advertised = {ref: sha for sha, ref in (line.split() for line in (B/"REMOTE_REFS.tsv").read_text().splitlines())}
remote = [r for r in rows("BRANCH_SCOPE") if r["scope"]=="remote"]
assert len(remote)==16 and all(advertised[r["ref"]]==r["sha"] for r in remote)
assert {ref for ref in advertised if ref.startswith("refs/heads/")} == {r["ref"] for r in remote} | {"refs/heads/audit/rac-01"}
assert not any(ref.startswith("refs/tags/") for ref in advertised)
assert advertised["refs/pull/1/head"] == scope["S09"] and commit(scope["S08"])[1][1] == scope["S09"]
for r in rows("DOC_LINKS"):
    if r["suspected_problem"] == "path":
        paths = files(scope[r["snapshot"]])
        assert r["resolved"] not in paths
        assert not any(p.startswith(r["resolved"]+"/") for p in paths)
for r in rows("BRANCH_REGISTER"):
    s = r["sha"]
    assert len(files(s)) == int(r["files"])
    assert r["parents"].split() == commit(s)[1]
    for label, ref in (("main","S08"),("pd47","S07")):
        p,q = ancestors(s),ancestors(scope[ref])
        shared = p&q
        best = shared - {parent for c in shared for parent in commit(c)[1]}
        assert set(r["merge_base_"+label].split(",")) == best
        assert len(p-q)==int(r["ahead_"+label]) and len(q-p)==int(r["behind_"+label])
print("remote refs, absent link targets:",len(remote),len(rows("DOC_LINKS")))
by_blob = defaultdict(set)
for path, mode, kind, oid in versions:
    by_blob[oid].add(path)
for r in register:
    other = by_blob[r["oid"]] - {r["path"]}
    assert r["other_paths_same_blob"] == (",".join(sorted(other)) or "-")
    assert (r["pd47"]=="в базе PD-47") == ("S07" in r["snapshots"].split(","))
