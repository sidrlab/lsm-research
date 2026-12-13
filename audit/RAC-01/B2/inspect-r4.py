"""Сравнить штатные журналы R4 и напечатать типы в отдельной распаковке."""
import csv
import hashlib
import re
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path
from zipfile import ZipFile

overlay, reference, results, archive = map(Path, sys.argv[1:])
scripts = overlay.resolve() / "SURK-VIII-v1.0/diagnostics/pd-final-r4"
baseline = Path(__file__).resolve().parents[1] / "B1/R4_CLAIMS.tsv"
with baseline.open() as stream:
    names = [r["полное_имя"] for r in csv.DictReader(stream, delimiter="\t")]
queries = (results / "Audit.v.txt").read_text()
assert names == re.findall(r"^Print Assumptions (\S+)\.$", queries, re.M)
groups = [sum(n.startswith(prefix + ".") for n in names)
          for prefix in ("FiniteCarrier", "Counterexamples", "AdapterCore")]
assert groups == [23, 19, 5] and len(set(names)) == 47
assert (results / "assumptions.log").read_text().splitlines() == ["Closed under the global context"] * 47
assert hashlib.sha256(archive.read_bytes()).hexdigest() == "b7ca2b1379875fedd58fbb279991cc66748ec140b7eb5bf415c981ae31914691"
with ZipFile(archive) as z:
    for file in ("Audit.v.txt", "summary.txt", "assumptions.log", "kernel-check.log",
                 "source-sha256.txt", "extraction.json"):
        assert (results / file).read_bytes() == z.read("regressions/" + file), file
with tempfile.TemporaryDirectory() as tmp:
    work = Path(tmp)
    subprocess.run([sys.executable, scripts / "extract.py", reference.resolve(), work], check=True)
    for name in ("Extracted", "FiniteCarrier", "Counterexamples", "AdapterCore"):
        if name != "Extracted":
            shutil.copyfile(scripts / (name + ".v.in"), work / (name + ".v"))
        subprocess.run(["rocq", "compile", "-q", name + ".v"], cwd=work, check=True,
                       stdout=sys.stderr)
    (work / "Types.v").write_text("Require FiniteCarrier Counterexamples AdapterCore.\n"
        "Set Printing Width 100.\n" + "".join(f"Check @{n}.\n" for n in names))
    subprocess.run(["rocq", "compile", "-q", "Types.v"], cwd=work, check=True)
