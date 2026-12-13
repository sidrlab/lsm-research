"""Сверка скачанных CI ZIP с API и исходными объектами. Аргумент — каталог ZIP."""
import csv
import hashlib
import io
import json
import re
import subprocess
import sys
import zipfile
from collections import Counter
from pathlib import Path

root = Path("audit/RAC-01")
work = Path(sys.argv[1])
digest = lambda b: hashlib.sha256(b).hexdigest()
def table(text):
    return list(csv.DictReader(io.StringIO(text), delimiter="\t"))

def source(rev, path):
    return subprocess.check_output(["git","show",rev+":"+path])

metadata = {r[0]: r for r in csv.reader((work/"artifacts").open(), delimiter="\t")}
for path in sorted(work.glob("*.zip")):
    assert "sha256:"+digest(path.read_bytes()) == metadata[path.stem][4]
z = zipfile.ZipFile(work/"15572319403.zip")
contexts = table(z.read("signatures/context.tsv").decode())
counts = Counter()
for r in table((root/"DRAFT_EVIDENCE.tsv").read_text()):
    p = r["template"]
    mod = Path(p).name.split(".")[0]
    data = source("7a9ad8d", p)
    assert data == source("e9fff2d", p)
    glob = z.read("signatures/"+mod+"/source.glob")
    assert digest(glob) == r["ci_glob_sha256"] and digest(data) == r["source_sha256"]
    assert glob.splitlines()[0].decode() == "DIGEST "+hashlib.md5(data).hexdigest()
    group = [c for c in contexts if c["library"] == mod]
    closed = 0
    for c in group:
        name = c["qualified_name"]
        assumption = z.read(f'signatures/{mod}/assumptions-{c["index"]}.out').decode()
        if assumption.strip() == "Closed under the global context":
            closed += 1
            counts["closed"] += 1
        elif re.search(r"^"+re.escape(name)+r"\s*:", assumption,re.M):
            counts["self"] += 1
        else:
            counts["other"] += 1
    assert [len(group),closed,len(group)-closed] == [int(r[k]) for k in ("queried","closed_reported","open_or_other")]
print("PD-47", counts)
z = zipfile.ZipFile(work/"15782448987.zip")
audit = z.read("regressions/Audit.v.txt").decode()
names = re.findall(r"^Print Assumptions (\S+)\.$",audit,re.M)
assert len(names) == len(set(names)) == 47
assert z.read("regressions/assumptions.log").splitlines() == [b"Closed under the global context"]*47
assert "all_candidates_compile=1" in z.read("regressions/summary.txt").decode()
print("R4",Counter(n.split(".")[0] for n in names))
for i in ("15383143304","15573769996","15909081712"):
    z = zipfile.ZipFile(work/(i+".zip"))
    raw = z.read("corpus/results.json")
    r = json.loads(raw)
    assert r["commit"] == metadata[i][2] and r["status"] == "passed"
    print("CI",r["commit"],digest(raw),r["finite"]["nodeVersion"])
