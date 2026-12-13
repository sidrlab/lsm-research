"""Построить каталоги по сохранённым ответам GitHub и проверенному bundle."""
import csv
import hashlib
import json
import sys
from pathlib import Path

w = Path(sys.argv[1])
b = Path("audit/RAC-01/B1")
def sha(path):
    with path.open("rb") as f:
        return hashlib.file_digest(f, "sha256").hexdigest()

def lines(name):
    return csv.reader((w/name).read_text().splitlines(), delimiter="\t")

def write(name, header, records):
    with (b/name).open("w") as f:
        writer = csv.writer(f, delimiter="\t",lineterminator="\n")
        writer.writerow(header)
        writer.writerows(records)

external = []
for id,run,head,name,digest,expired,expires in lines("artifacts"):
    path = w/(id+".zip")
    verified = path.exists()
    if verified:
        assert digest == "sha256:"+sha(path)
    external.append(("Actions artifact",id,run,head,name,"expired" if expired=="true" else "объявлен API",digest,expires,"ZIP сверен" if verified else "метаданные API"))
for id,head,name,status,result,attempt in lines("runs"):
    external.append(("Actions run",id,attempt,head,name,status+"/"+result,"—","политика хранения GitHub","метаданные; доступность логов отдельно"))
for path in sorted(w.glob("api-*.json")):
    data=json.loads(path.read_bytes())
    source=path.stem[4:]
    external.append(("GitHub REST",source,"1" if "pulls" in source or "issues" in source else "—",data["head"]["sha"] if isinstance(data,dict) else "—",source,
                     data["state"] if isinstance(data,dict) else f"записей {len(data)}",
                     "sha256:"+sha(path),"изменяемый ответ API","локальный ответ gh api --paginate"))
write("EXTERNAL_ARTIFACTS.tsv",("происхождение","id","run_или_attempt","head_sha","название","доступность","digest","срок_или_риск","контроль"),external)
a=w/"archive"
manifest=[]
for name in ("lsm.bundle","restored.objects","restored.refs"):
    manifest.append((name,"файл",str((a/name).stat().st_size),sha(a/name),"—"))
for line in (a/"restored.refs").read_text().splitlines():
    ref, oid, tree=line.split()
    manifest.append((ref,"ref",oid,"—",tree))
write("ARCHIVE_MANIFEST.tsv",("объект","тип","байт_или_git_sha1","sha256","tree_sha1"),manifest)
