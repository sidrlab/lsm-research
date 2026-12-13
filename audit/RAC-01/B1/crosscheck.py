"""Контроль отчётов CI, графа и повторные запросы типов к собранным .vo.
Аргументы: каталог трёх прогонов и каталог ZIP. Запуск из корня в профиле Rocq.
"""
import csv
import hashlib
import json
import shlex
import subprocess
import sys
import zipfile
from pathlib import Path

a = Path("audit/RAC-01")
runs, archives = map(Path, sys.argv[1:])
def table(name):
    with (a/(name+".tsv")).open() as f:
        return list(csv.DictReader(f, delimiter="\t"))

expected = {r["qualified_name"]:r["printed_type_sha256"] for r in table("PROTECTED_TYPES")}
edges = {(r["importer_module"],r["imported_module"]) for r in table("ROCQ_EDGES")}
baseline = None
for id in ("15383143304","15573769996","15909081712"):
    with zipfile.ZipFile(archives/(id+".zip")) as z:
        ci_bytes = z.read("corpus/results.json")
        ci = json.loads(ci_bytes)
    sha = ci["commit"]
    work = runs/sha
    local_bytes = (runs/(sha+"-report")/"results.json").read_bytes()
    local = json.loads(local_bytes)
    if local["finite"]["nodeVersion"] == ci["finite"]["nodeVersion"]:
        assert local_bytes == ci_bytes, sha
    assert local["status"] == "passed" and local["commit"] == sha
    assert local["rocq"] == ci["rocq"]
    if baseline is None:
        baseline = local["rocq"]
    assert local["rocq"] == baseline
    assert all(r["assumptions"]=="Closed under the global context" for r in baseline["statements"])
    names = {r["name"] for r in baseline["statements"] if r["kind"]=="proof"}
    assert names == expected.keys()
    assert len(local["finite"]["checks"]) == 8
    for report in (local,ci):
        finite = report["finite"]
        version = finite.pop("nodeVersion")
        for item in finite["checks"]:
            field = item["comparison"]
            if field in ("runtime","node"):
                assert item["results"].pop(field) == version
    assert local["finite"] == ci["finite"]
    # rocq dep actual .vo target lines include .glob/.vos siblings.
    actual = set()
    for line in (work/"rac-dependencies.txt").read_text().splitlines():
        lhs, _, rhs = line.partition(":")
        targets = [x for x in lhs.split() if x.endswith(".vo")]
        if targets:
            actual.update((targets[0][:-3]+".v",x[:-3]+".v") for x in rhs.split() if x.endswith(".vo"))
    assert actual == edges, (len(actual),len(edges),list(actual-edges)[:2],list(edges-actual)[:2])
    projects = json.loads((work/"verification/corpus.json").read_bytes())
    flags, modules = [], []
    for lib in baseline["libraries"]:
        project = Path(lib["project"])
        assert str(project) in projects
        mapping = next(shlex.split(s) for s in (work/project).read_text().splitlines() if s.startswith("-Q "))
        flags += [mapping[0],str(project.parent/mapping[1]),mapping[2]]
        modules += [m["name"] for m in lib["modules"]]
    commands = [f"Require {m}." for m in modules]
    commands += ["Set Printing All.","Set Printing Universes.","Set Printing Width 120."]
    # Независимый драйвер интерактивной печати при фиксированном имени модуля и порядке.
    for i,name in enumerate(sorted(names)):
        commands.append(f'Redirect "b1-type-{i}" Check @{name}.')
    p=subprocess.run(["rocq","top","-top","RacProtectedTypes","-quiet","-q",*flags],cwd=work,input="\n".join(commands)+"\nQuit.\n",text=True,capture_output=True,check=True)
    assert "Error:" not in p.stderr, p.stderr[-1500:]
    for i,name in enumerate(sorted(names)):
        independent = (work/f"b1-type-{i}.out").read_bytes()
        assert hashlib.sha256(independent).hexdigest() == expected[name],name
    print(sha,len(names),len(actual), "Rocq и восемь сценариев совпали с CI")
