#!/usr/bin/env bash
# Diagnostic branch only. Never add temporary drafts to any corpus manifest.
set -euo pipefail
export LC_ALL=C
out=/artifacts
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
trap 'rc=$?; echo "DIAGNOSTIC ERROR line=$LINENO exit=$rc command=$BASH_COMMAND" >&2' ERR
read_order() {
  local file=$1
  # rocq dep -sort need not end its output with a newline.
  read -r -a order <<< "$(tr '\n\r' '  ' < "$file")"
}
check_order() {
  local src
  local -A seen=()
  for src in "${order[@]}"; do
    src=$(realpath -m "$src")
    if [[ ${seen[$src]+present} ]]; then
      echo "Duplicate dependency entry: $src" >&2; return 1
    fi
    seen[$src]=1
  done
  if [[ ${#order[@]} -ne $# ]]; then
    echo "Dependency count mismatch: actual=${#order[@]} expected=$#" >&2; return 1
  fi
  for src in "$@"; do
    src=$(realpath -m "$src")
    if [[ ! ${seen[$src]+present} ]]; then
      echo "Missing dependency entry: $src" >&2; return 1
    fi
  done
}
printf '%s\n' "DIAGNOSTIC ONLY — admitted draft types are NOT verified proofs" "snapshot=${GITHUB_SHA:-unknown}" "design_snapshot=f75bd07fa2ff93e9cae20cc3fe97fb29cd166fa1" > "$out/scope.txt"
rocq --version | tee "$out/version.txt"
grep -Eq '9\.3\.0([[:space:]]|$)' "$out/version.txt"
grep -Eq 'OCaml 5\.4\.1([[:space:]]|$)' "$out/version.txt"
opam list --installed --columns=name,version --color=never > "$out/opam.txt"
cat "$out/opam.txt"
grep -Eq '^rocq-stdlib[[:space:]]+9\.2\.0([[:space:]]|$)' "$out/opam.txt"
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
echo "Discovered load-path entries=${#loads[@]} sources=${#sources[@]}"
[[ ${#loads[@]} -eq 24 && ${#sources[@]} -eq 81 ]]
if ! rocq dep -sort "${loads[@]}" "${sources[@]}" > "$out/baseline-order.txt" 2> "$out/baseline-dep.log"; then
  cat "$out/baseline-dep.log" >&2; exit 1
fi
cat "$out/baseline-dep.log"
read_order "$out/baseline-order.txt"
check_order "${sources[@]}"
declare -A baseline_paths=()
for src in "${sources[@]}"; do baseline_paths["$(realpath -m "$src")"]=1; done
printf 'module\tstatus\n' > "$out/baseline.tsv"
for src in "${order[@]}"; do
  echo "Baseline dependency: $src"
  if (cd "$(dirname "$src")" && rocq compile -q "${loads[@]}" "$(basename "$src")") >> "$out/baseline-compile.log" 2>&1; then
    printf '%s\tCOMPILED\n' "$src" >> "$out/baseline.tsv"
  else
    printf '%s\tERROR\n' "$src" >> "$out/baseline.tsv"
    tail -n 80 "$out/baseline-compile.log" >&2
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
if ! rocq dep -sort "${loads[@]}" "${drafts[@]}" > "$out/draft-order.txt" 2> "$out/draft-dep.log"; then
  cat "$out/draft-dep.log" >&2; exit 1
fi
cat "$out/draft-dep.log"
read_order "$out/draft-order.txt"
# rocq dep -sort also returns imported source files from registered libraries.
# Only already-built registered dependencies may be omitted from draft compilation.
declare -A draft_paths=()
for src in "${drafts[@]}"; do draft_paths["$(realpath -m "$src")"]=1; done
draft_order=()
printf 'path\tkind\n' > "$out/draft-dependency-classification.tsv"
for src in "${order[@]}"; do
  canonical=$(realpath -m "$src")
  if [[ ${draft_paths[$canonical]+present} ]]; then
    draft_order+=("$src")
    printf '%s\tDRAFT\n' "$src" >> "$out/draft-dependency-classification.tsv"
  elif [[ ${baseline_paths[$canonical]+present} && -f "${canonical%.v}.vo" ]]; then
    printf '%s\tREGISTERED_COMPILED\n' "$src" >> "$out/draft-dependency-classification.tsv"
  else
    echo "Unexpected or uncompiled dependency: $src" >&2; exit 1
  fi
done
echo "Draft dependencies: total=${#order[@]} drafts=${#draft_order[@]} registered=$(("${#order[@]}"-"${#draft_order[@]}"))"
order=("${draft_order[@]}")
check_order "${drafts[@]}"
status=0
for src in "${order[@]}"; do
  echo "Draft elaboration: $src"
  if rocq compile -q "${loads[@]}" "$src" > "$out/modules/${src%.v}.log" 2>&1; then
    printf '%s\tELABORATED_WITH_HOLES\n' "$src" >> "$out/drafts.tsv"
  else
    printf '%s\tERROR_OR_BLOCKED_DEPENDENCY\n' "$src" >> "$out/drafts.tsv"
    cat "$out/modules/${src%.v}.log" >&2
    status=1
  fi
done
cat "$out/drafts.tsv"
exit "$status"
