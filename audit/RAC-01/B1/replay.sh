#!/usr/bin/env bash
# Из корня, с Node 22 и нужным switch в PATH и настроенным ROCQPATH.
set -euo pipefail
repo=$(pwd)
w=$(realpath "$1")
db=$(realpath "$2")
sha=$(git --git-dir="$db" rev-parse --verify "$3^{commit}")
mkdir "$w/$sha"
git --git-dir="$db" archive "$sha" | tar -x -C "$w/$sha"
cd "$w/$sha"
export GITHUB_SHA="$sha"
bash verification/check-rocq.sh --output="$w/$sha-report"
node verification/test-verification.mjs
python3 "$repo/audit/RAC-01/inspect-rocq.py" "$PWD" "$w/$sha-report" > "$w/$sha-types.tsv"
cmp "$repo/audit/RAC-01/PROTECTED_TYPES.tsv" "$w/$sha-types.tsv"
