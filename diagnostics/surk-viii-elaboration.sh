#!/usr/bin/env bash
# PD-FINAL session copy of the diagnostic-branch script (e9fff2d); only the
# design_snapshot line is parameterized. Diagnostic only. Never add temporary drafts to any corpus manifest.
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
printf '%s\n' "DIAGNOSTIC ONLY — admitted draft types are NOT verified proofs" "snapshot=${GITHUB_SHA:-unknown}" "design_snapshot=${DESIGN_SNAPSHOT:-${GITHUB_SHA:-unknown}}" "script_origin=diagnostics/surk-viii-elaboration@e9fff2d96e3cdf09fdab227ace14ceb818cacceb" > "$out/scope.txt"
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
# A successful query is evidence of an elaborated declaration, not a proof.
if [[ $status -ne 0 ]]; then exit "$status"; fi
mkdir "$out/signatures" "$work/signature-audit"
printf 'library\tindex\tkind\tbyte_offset\tqualified_name\n' > "$out/signatures/inventory.tsv"
printf 'library\tdeclarations\tstatus\n' > "$out/signatures/status.tsv"
printf 'library\tindex\tqualified_name\tcontext_status\n' > "$out/signatures/context.tsv"
total=0
audit_one() {
  local src=$1 stem glob digest library source_text row tag begin end scope id name key index auditdir destination
  stem=${src##*/}; stem=${stem%.v}
  glob=${src%.v}.glob
  digest=$(md5sum "$src"); digest=${digest%% *}
  local -a lines names
  local -A seen=()
  mapfile -t lines < "$glob"
  [[ ${lines[0]} == "DIGEST $digest" && ${lines[1]} == "F$stem" ]] || {
    echo "Invalid globalization header or digest: $src" >&2; return 1;
  }
  library=$stem
  source_text=$(cat "$src")
  destination="$out/signatures/$library"
  auditdir="$work/signature-audit/$library"
  mkdir "$destination" "$auditdir"
  cp "$glob" "$destination/source.glob"
  cp "$src" "$destination/source.v.in"
  printf 'Require %s.\nSet Printing Universes.\nSet Printing Implicit.\nRedirect "module" Print Module %s.\n' "$library" "$library" > "$auditdir/Audit.v"
  names=()
  for row in "${lines[@]:2}"; do
    if [[ ! $row =~ ^([[:alnum:]_]+)[[:space:]]([0-9]+):([0-9]+)[[:space:]]([^[:space:]]+)[[:space:]]([^[:space:]]+)$ ]]; then continue; fi
    tag=${BASH_REMATCH[1]}; begin=${BASH_REMATCH[2]}; end=${BASH_REMATCH[3]}; scope=${BASH_REMATCH[4]}; id=${BASH_REMATCH[5]}
    case "$tag" in prf|thm|def|ex|inst|coe|subclass|canonstruc|scheme|ax) ;; *) continue;; esac
    # Existing corpus verifier uses the same source-spelling test to omit generated constants.
    [[ ${source_text:begin:end-begin+1} == "$id" ]] || continue
    if [[ $scope == '<>' ]]; then name="$library.$id"; else name="$library.$scope.$id"; fi
    [[ ! ${seen[$name]+present} ]] || { echo "Duplicate declaration: $name" >&2; return 1; }
    seen[$name]=1
    index=${#names[@]}
    names+=("$name")
    printf '%s\t%s\t%s\t%s\t%s\n' "$library" "$index" "$tag" "$begin" "$name" >> "$out/signatures/inventory.tsv"
    printf 'Redirect "type-%s" Check @%s.\nRedirect "assumptions-%s" Print Assumptions %s.\n' "$index" "$name" "$index" "$name" >> "$auditdir/Audit.v"
  done
  [[ ${#names[@]} -gt 0 ]] || { echo "No constants discovered: $src" >&2; return 1; }
  cp "$auditdir/Audit.v" "$destination/Audit.v.txt"
  if ! (cd "$auditdir" && rocq compile -q "${loads[@]}" Audit.v) > "$destination/query.log" 2>&1; then
    cat "$destination/query.log" >&2
    cp "$auditdir"/*.out "$destination/" 2>/dev/null || true
    return 1
  fi
  [[ -s "$auditdir/module.out" ]] || { echo "Missing module interface: $library" >&2; return 1; }
  cp "$auditdir/module.out" "$destination/"
  for index in "${!names[@]}"; do
    [[ -s "$auditdir/type-$index.out" && -s "$auditdir/assumptions-$index.out" ]] || {
      echo "Missing declaration evidence: ${names[$index]}" >&2; return 1;
    }
    cp "$auditdir/type-$index.out" "$auditdir/assumptions-$index.out" "$destination/"
    if grep -Fxq 'Closed under the global context' "$auditdir/assumptions-$index.out"; then key=CLOSED_REPORTED; else key=OPEN_OR_OTHER_CONTEXT; fi
    printf '%s\t%s\t%s\t%s\n' "$library" "$index" "${names[$index]}" "$key" >> "$out/signatures/context.tsv"
  done
  total=$((total + ${#names[@]}))
  printf '%s\t%s\tQUERIED_NOT_CERTIFIED\n' "$library" "${#names[@]}" >> "$out/signatures/status.tsv"
  echo "Signature queries: $library count=${#names[@]}"
}
# SURK_UNIVERSES_ONLY=1 (reference-environment graph, RV-R1-02): only the
# global universe graph is needed, so the per-declaration audit is skipped.
if [[ ${SURK_UNIVERSES_ONLY:-0} != 1 ]]; then
for src in "${order[@]}"; do
  echo "Signature audit: $src"
  audit_one "$src"
done
fi
cat "$out/signatures/status.tsv"
# PD-FINAL-R1 (RV-PD-06..09): global universe graph after loading every
# draft, so that universe constraints of the audited signatures can be
# decided by entailment (tools/universe-audit.mjs), not by stripping levels.
{
  for src in "${order[@]}"; do s=${src##*/}; printf 'Require %s.\n' "${s%.v}"; done
  printf 'Redirect "universes" Print Universes.\n'
} > "$work/signature-audit/Universes.v"
cp "$work/signature-audit/Universes.v" "$out/signatures/Universes.v.txt"
if ! (cd "$work/signature-audit" && rocq compile -q "${loads[@]}" Universes.v) > "$out/signatures/universes.log" 2>&1; then
  cat "$out/signatures/universes.log" >&2; exit 1
fi
[[ -s "$work/signature-audit/universes.out" ]] || { echo "Missing universe graph" >&2; exit 1; }
cp "$work/signature-audit/universes.out" "$out/signatures/universes.txt"
echo "Universe graph: lines=$(wc -l < "$out/signatures/universes.txt")"
echo "Signature inventory: modules=${#order[@]} constants=$total (not proof certificates)"
awk -F '\t' 'NR>1 {counts[$4]++} END {for (k in counts) print k,counts[k]}' "$out/signatures/context.tsv"
