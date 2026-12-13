#!/usr/bin/env bash
# Запуск из корня. Аргумент — новый каталог вне рабочего дерева.
set -euo pipefail
umask 077
mkdir -m700 "$1"
w=$(realpath "$1")
b=audit/RAC-01/B1
git init -q --bare "$w/source.git"
while read -r oid ref; do
  [[ $ref != HEAD ]] || continue
  git -C "$w/source.git" fetch -q --no-tags "$PWD" "$oid:$ref"
done < "$b/REMOTE_REFS.tsv"
while IFS=$'\t' read -r id scope ref sha rest; do
  [[ $id != snapshot ]] || continue
  git -C "$w/source.git" update-ref "refs/archive/rac-01a/$id" "$sha"
done < audit/RAC-01/BRANCH_SCOPE.tsv
git -C "$w/source.git" update-ref refs/archive/r4-target 55f35ea08fb13a5366129b5e6b45458299ddfe8a
git -C "$w/source.git" symbolic-ref HEAD refs/heads/main
git -C "$w/source.git" bundle create "$w/lsm.bundle" --all
git init -q --bare "$w/empty.git"
git -C "$w/empty.git" bundle verify "$w/lsm.bundle"
git clone -q --mirror "$w/lsm.bundle" "$w/restored.git"
for repo in source restored; do
  git -C "$w/$repo.git" fsck --strict --full
  git -C "$w/$repo.git" rev-list --objects --no-object-names --all | sort -u > "$w/$repo.objects"
  git -C "$w/$repo.git" for-each-ref --format='%(refname) %(objectname) %(tree)' > "$w/$repo.refs"
done
cmp "$w/source.objects" "$w/restored.objects"
cmp "$w/source.refs" "$w/restored.refs"
wc -l "$w/restored.objects" "$w/restored.refs"
sha256sum "$w/lsm.bundle" "$w/restored.objects" "$w/restored.refs"
