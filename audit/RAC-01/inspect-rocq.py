#!/usr/bin/env python3
"""Print types and capture dependencies in a disposable archive with Rocq 9.3.0."""
import argparse
import hashlib
import json
import re
import subprocess
from pathlib import Path


def sha256(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def inspect(root, report_dir):
    report = json.loads((report_dir / "results.json").read_text())
    if report["status"] != "passed":
        raise ValueError(f"Expected a successful canonical report in {report_dir}")
    if (root / "RacProtectedTypes.v").exists():
        raise ValueError(f"Use a fresh archive in {root}")
    loads = []
    modules = {}
    for library in report["rocq"]["libraries"]:
        project = Path(library["project"])
        for line in (root / project).read_text().splitlines():
            if line.startswith("-Q "):
                option, directory, logical = line.split()
                physical = str(project.parent / directory)
                entry = [option, physical, logical]
                if not any(loads[i:i + 3] == entry for i in range(0, len(loads), 3)):
                    loads.extend(entry)
        for module in library["modules"]:
            if sha256(root / module["source"]) != module["sha256"]:
                raise ValueError(f"Module content differs from report: {module['source']}")
            modules[module["source"]] = module["name"]
    order = (report_dir / "logs/rocq/build-order.txt").read_text().splitlines()
    if len(order) != len(modules) or set(order) != modules.keys():
        raise ValueError("Build order and reported modules disagree")
    dependencies = subprocess.check_output(
        ["rocq", "dep", *loads, *order], cwd=root, text=True,
    )
    (root / "rac-dependencies.txt").write_text(dependencies)
    for source in order:
        subprocess.run(["rocq", "compile", "-q", *loads, source], cwd=root, check=True, stdout=subprocess.DEVNULL)
    proofs = sorted(item["name"] for item in report["rocq"]["statements"] if item["kind"] == "proof")
    if len(proofs) != len(set(proofs)):
        raise ValueError("Duplicate qualified names")
    source = root / "RacProtectedTypes.v"
    commands = [f"Require {name}." for name in modules.values()]
    commands.extend(("Set Printing All.", "Set Printing Universes.", "Set Printing Width 120."))
    commands.extend(f'Redirect "rac-type-{i}" Check @{name}.' for i, name in enumerate(proofs))
    source.write_text("\n".join(commands) + "\n")
    subprocess.run(["rocq", "compile", "-q", *loads, source.name], cwd=root, check=True, stdout=subprocess.DEVNULL)
    print("qualified_name\tprinted_type_sha256")
    for index, name in enumerate(proofs):
        printed = (root / f"rac-type-{index}.out").read_bytes()
        if not re.search(rb"^\s*:", printed, re.M):
            raise ValueError(f"Missing type in Rocq output for {name}")
        print(f"{name}\t{hashlib.sha256(printed).hexdigest()}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("disposable_archive", type=Path)
    parser.add_argument("canonical_report", type=Path)
    args = parser.parse_args()
    inspect(args.disposable_archive, args.canonical_report)
