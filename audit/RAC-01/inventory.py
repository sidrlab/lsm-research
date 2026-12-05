#!/usr/bin/env python3
"""Reproduce the Git and local Markdown inventories from pinned objects."""
import csv
import itertools
import posixpath
import re
import subprocess
from collections import defaultdict
from functools import cache
from pathlib import Path
from urllib.parse import unquote, urlsplit

ROOT = Path(__file__).resolve().parent
MAIN, BASE, ACCEPTED = "S08", "S07", "S21"


def git(*args):
    return subprocess.check_output(["git", *args], cwd=ROOT).decode("utf-8")


def tsv(name, fields, rows):
    with (ROOT / name).open("w", encoding="utf-8", newline="") as stream:
        writer = csv.writer(stream, delimiter="\t", lineterminator="\n")
        writer.writerow(fields)
        writer.writerows(tuple(value if value != "" else "-" for value in row) for row in rows)


@cache
def tree(sha):
    entries = {}
    for entry in git("ls-tree", "--full-tree", "-rz", sha).split("\0"):
        if entry:
            meta, path = entry.split("\t", 1)
            mode, kind, oid = meta.split()
            entries[path] = (mode, kind, oid)
    return entries


@cache
def history(sha):
    return set(git("rev-list", sha).splitlines())


def classify(path, snapshots, accepted):
    name = posixpath.basename(path)
    if name == "LICENSE":
        return "лицензия", "LICENSE соответствующего снимка"
    if accepted and (path.endswith(".v") or name == "_CoqProject"):
        if path.endswith("Countermodels.v"):
            return "принятые формальные контрмодели", "формальный корпус S21 и акт VII"
        return "принятый формальный корпус", "S21, corpus.json, машинный реестр"
    if path.endswith(".v") and snapshots & {"S08", "S09", "S15", "S16", "S17", "S18"}:
        return "исторический формальный корпус", "манифест и отчёт своего снимка"
    if path.endswith((".v.in", ".v")) or "formal-draft" in path:
        return "формальные черновики", "точный SHA ветки и реестр обязательств"
    if "/review" in path.lower() or "R4_AUDIT" in path or "/PD_FINAL_R4_RESPONSE" in path:
        return "научная экспертиза", "оригинальный пакет рецензии и рецензируемый SHA"
    if "COUNTERMODEL" in name.upper() or "COUNTEREXAMPLE" in name.upper():
        return "контрмодели", "редакция главы и номер модели"
    if "hypothesis_registry" in name or name == "DECISION.md":
        return "авторские положения и решения", "реестр гипотез или решение автора в закреплённом снимке"
    if posixpath.splitext(name)[1] in {".log", ".json", ".tsv", ".txt"}:
        if name != "corpus.json" and (name != "package.json"):
            return "машинные отчёты или данные", "эталон сценария либо точный SHA и запуск"
    if "/checks/" in path or "/diagnostics/" in path or path.startswith("diagnostics/") or "PILOT" in name or "WORKFLOW_EVALUATION" in name:
        return "экспериментальные материалы", "сценарий, входы, условия и отчёт своего снимка"
    if name in {"FOUNDATIONS.md", "REFLEXIVE_TRANSITION.md", "MATHEMATICAL_DEVELOPMENT_R1.md", "LSM-N01.md", "LSM-N04.md"} or "_foundations" in name or "_theorems" in name:
        return "математические теории", "текст главы на SHA конкретной редакции"
    if name.startswith("PROOF_DESIGN_CHECKPOINT") or "_next.md" in name or path.startswith("research/"):
        return "исторические и исследовательские документы", "исходный датированный снимок"
    if path.startswith(("verification/", ".github/")) or name in {"AGENTS.md", ".gitignore", "RESEARCH_WORKFLOW.md"}:
        return "исследовательская инфраструктура", "настройки и команды точного снимка"
    if BASE not in snapshots and snapshots <= {"S01", "S05", "S08", "S09", "S20"}:
        return "исторические документы", "исходный ранний снимок или overlay"
    return "сопроводительные документы и реестры", "документ по области и SHA, см. DOCUMENTATION_AUDIT.md"


@cache
def blob(oid):
    return git("cat-file", "blob", oid)


@cache
def anchors(text):
    counts = defaultdict(int)
    result = set(re.findall(r'<a\s+(?:id|name)=["\']([^"\']+)', text))
    for heading in re.findall(r"^#{1,6}\s+(.+?)\s*#*\s*$", text, re.M):
        heading = re.sub(r"\[([^\]]+)\]\([^)]+\)", r"\1", heading)
        slug = re.sub(r"[^\w -]", "", heading.lower()).replace(" ", "-")
        count = counts[slug]
        result.add(f"{slug}-{count}" if count else slug)
        counts[slug] += 1
    return result


def local_links(markdown):
    fence = ""
    for number, line in enumerate(markdown.splitlines(), 1):
        marker = re.match(r"^\s{0,3}(`{3,}|~{3,})", line)
        if marker:
            token = marker[1]
            if not fence:
                fence = token
            elif token.startswith(fence):
                fence = ""
            continue
        if fence:
            continue
        inline = re.sub(r"`+[^`]*`+", "", line)
        for target in re.findall(r"\]\(<?([^\s)>]+)|^\s*\[[^\]]+\]:\s*<?([^\s>]+)", inline):
            yield number, target[0] or target[1]


def main():
    with (ROOT / "BRANCH_SCOPE.tsv").open(encoding="utf-8") as stream:
        reader = csv.DictReader(stream, delimiter="\t")
        fields = reader.fieldnames
        scope = {row["snapshot"]: row for row in reader}
    shas = {key: row["sha"] for key, row in scope.items()}
    tips = set(shas.values())
    trees = {key: tree(sha) for key, sha in shas.items()}
    hist = {sha: history(sha) for sha in sorted(tips)}
    subjects = dict(line.split("\0", 1) for line in
                    git("log", "--format=%H%x00%s", *sorted(tips)).splitlines())
    refs, matrix, commits, differences, files, links = [], [], [], [], [], []
    versions = defaultdict(set)
    oid_paths = defaultdict(set)
    for key, paths in trees.items():
        for path, entry in paths.items():
            versions[path, entry].add(key)
            oid_paths[entry[-1]].add(path)

    for key, row in scope.items():
        sha = row["sha"]
        ancestors_other = set().union(*(hist[other] for other in tips - {sha}))
        unique_commits = hist[sha] - ancestors_other
        parent_shas, date, subject = git("show", "-s", "--format=%P%x00%cI%x00%s", sha).strip().split("\0")
        nums = []
        for ref in (MAIN, BASE):
            reference = shas[ref]
            nums.extend((git("merge-base", "--all", reference, sha).strip().replace("\n", ","),
                         len(hist[sha] - hist[reference]), len(hist[reference] - hist[sha])))
            for path in sorted(trees[ref].keys() | trees[key].keys()):
                old, new = trees[ref].get(path), trees[key].get(path)
                if old != new:
                    change = "M" if old and new else "A" if new else "D"
                    differences.append((key, ref, change, path, old[-1] if old else "", new[-1] if new else ""))
        other_remote = [rid for rid, item in scope.items() if item["scope"] == "remote" and shas[rid] != sha]
        unique_versions = sum(1 for path, entry in trees[key].items() if not (versions[path, entry] & set(other_remote)))
        refs.append((*row.values(), parent_shas, date, subject, len(trees[key]), *nums, len(unique_commits), unique_versions))
        for oid in sorted(hist[sha] - hist[shas[MAIN]]):
            commits.append((key, oid, "yes" if oid in unique_commits else "no",
                            subjects[oid]))
    for a, b in itertools.combinations(scope, 2):
        x, y = shas[a], shas[b]
        bases = git("merge-base", "--all", x, y).strip().replace("\n", ",")
        matrix.append((a, b, bases, len(hist[x] - hist[y]), len(hist[y] - hist[x])))

    for (path, entry), keys in sorted(versions.items()):
        mode, kind, oid = entry
        accepted = trees[ACCEPTED].get(path) == entry
        category, source = classify(path, keys, accepted)
        version = "в базе PD-47" if BASE in keys else "вне базы PD-47"
        files.append((path, mode, kind, oid, ",".join(sorted(keys)), category, source, version,
                      ",".join(sorted(oid_paths[oid] - {path}))))

    for key, paths in trees.items():
        if scope[key]["scope"] in {"local", "pr"}:
            continue
        for path, (_, kind, oid) in sorted(paths.items()):
            if kind != "blob" or not path.endswith(".md"):
                continue
            for line, raw in local_links(blob(oid)):
                target = urlsplit(raw)
                if target.scheme or target.netloc:
                    continue
                dest = posixpath.normpath(posixpath.join(posixpath.dirname(path), unquote(target.path))) if target.path else path
                if target.path.startswith("/"):
                    dest = target.path.lstrip("/")
                if dest in paths:
                    if target.fragment and dest.endswith(".md") and not re.fullmatch(r"L\d+(?:-L\d+)?", target.fragment):
                        if unquote(target.fragment) not in anchors(blob(paths[dest][-1])):
                            links.append((key, path, line, raw, dest, "anchor"))
                elif not any(p.startswith(dest + "/") for p in paths):
                    links.append((key, path, line, raw, dest, "path"))

    tsv("BRANCH_REGISTER.tsv", [*fields, "parents", "committed", "subject", "files",
        "merge_base_main", "ahead_main", "behind_main", "merge_base_pd47", "ahead_pd47",
        "behind_pd47", "commits_only_this_tip", "versions_absent_other_remote_tips"], refs)
    tsv("BRANCH_GRAPH.tsv", ("a", "b", "merge_bases", "only_a", "only_b"), matrix)
    tsv("BRANCH_COMMITS.tsv", ("snapshot", "commit_not_in_main", "only_distinct_tip", "subject"), commits)
    tsv("BRANCH_DIFF.tsv", ("snapshot", "compared_to", "change", "path", "old_oid", "new_oid"), differences)
    tsv("FILE_REGISTER.tsv", ("path", "mode", "kind", "oid", "snapshots", "class",
        "canonical_source", "pd47", "other_paths_same_blob"), files)
    historical = {}
    for sha in sorted(subjects):
        for path, entry in tree(sha).items():
            if (path, entry) not in versions:
                historical.setdefault((path, entry), sha)
    tsv("HISTORY_ONLY_FILES.tsv", ("path", "mode", "kind", "oid", "example_commit", "class"),
        ((path, *entry, sha, classify(path, set(), False)[0])
         for (path, entry), sha in sorted(historical.items())))
    tsv("DOC_LINKS.tsv", ("snapshot", "document", "line", "target", "resolved", "suspected_problem"), links)


if __name__ == "__main__":
    main()
