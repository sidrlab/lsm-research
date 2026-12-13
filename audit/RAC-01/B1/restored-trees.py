"""Последовательное побайтное сравнение путей, режимов и объектов каждого снимка."""
import hashlib
import subprocess
import sys
from pathlib import Path

db = Path(sys.argv[1]).resolve()
def git(restored, *args):
    return subprocess.check_output(["git",*(["--git-dir",str(db)] if restored else []),*args])

commits = sorted(set(git(True,"rev-list","--all").decode().splitlines()))
digest = hashlib.sha256()
for commit in commits:
    left = git(False,"ls-tree","--full-tree","-rz",commit)
    right = git(True,"ls-tree","--full-tree","-rz",commit)
    assert left == right, commit
    digest.update(bytes.fromhex(commit))
    digest.update(hashlib.sha256(right).digest())
print(len(commits),digest.hexdigest())
