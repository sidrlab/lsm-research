#!/usr/bin/env bash
# Diagnostic branch only. Never add temporary drafts to any corpus manifest.
set -euo pipefail
export LC_ALL=C
out=/artifacts
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
printf '%s\n' "DIAGNOSTIC ONLY — admitted draft types are NOT verified proofs" "snapshot=${GITHUB_SHA:-unknown}" > "$out/scope.txt"
rocq --version | tee "$out/version.txt"
grep -Eq '9\.3\.0([[:space:]]|$)' "$out/version.txt"
cp -R /src/. "$work/"
cd "$work"
loads=()
sources=()
while IFS= read -r project; do
  dir=${project%/_CoqProject}
  while IFS= read -r line || [[ -n "$line" ]]; do
    if [[ "$line" =~ ^-Q[[:space:]]+\.[[:space:]]+([[:alnum:]_]+)$ ]]; then
      loads+=(-Q "$work/$dir" "${BASH_REMATCH[1]}")
    elif [[ "$line" =~ ^[[:alnum:]_]+\.v$ ]]; then
      sources+=("$dir/$line")
    elif [[ -n "$line" ]]; then
      echo "Unsupported project entry: $project: $line" >&2
      exit 2
    fi
  done < "$project"
done < <(find . -name _CoqProject -type f -not -path './.git/*' | sort)
[[ ${#loads[@]} -eq 24 && ${#sources[@]} -eq 81 ]]
rocq dep -sort "${loads[@]}" "${sources[@]}" > "$out/baseline-order.txt" 2> "$out/baseline-dep.log"
read -r -a order < "$out/baseline-order.txt"
[[ ${#order[@]} -eq ${#sources[@]} ]]
printf 'module\tstatus\n' > "$out/baseline.tsv"
for src in "${order[@]}"; do
  echo "Baseline dependency: $src"
  if rocq compile -q "${loads[@]}" "$src" >> "$out/baseline-compile.log" 2>&1; then
    printf '%s\tCOMPILED\n' "$src" >> "$out/baseline.tsv"
  else
    printf '%s\tERROR\n' "$src" >> "$out/baseline.tsv"
    exit 1
  fi
done
# .v copies are ephemeral, outside repository and all _CoqProject files.
mkdir "$work/draft-only"
for file in SURK-VIII-v1.0/drafts/*.v.in; do
  name=${file##*/}
  cp "$file" "$work/draft-only/${name%.in}"
done
cd "$work/draft-only"
drafts=(*.v)
loads+=(-Q "$PWD" "")
mkdir "$out/modules"
printf 'module\tstatus\n' > "$out/drafts.tsv"
rocq dep -sort "${loads[@]}" "${drafts[@]}" > "$out/draft-order.txt" 2> "$out/draft-dep.log"
read -r -a order < "$out/draft-order.txt"
[[ ${#order[@]} -eq ${#drafts[@]} ]]
status=0
for src in "${order[@]}"; do
  echo "Draft elaboration: $src"
  if rocq compile -q "${loads[@]}" "$src" > "$out/modules/${src%.v}.log" 2>&1; then
    printf '%s\tELABORATED_WITH_HOLES\n' "$src" >> "$out/drafts.tsv"
  else
    printf '%s\tERROR_OR_BLOCKED_DEPENDENCY\n' "$src" >> "$out/drafts.tsv"
    status=1
  fi
done
cat "$out/drafts.tsv"
exit "$status"
