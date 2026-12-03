#!/usr/bin/env bash
# Usage: bash run.sh PINNED_REFERENCE_DIRECTORY OUTPUT_DIRECTORY
# Run under opam exec in Rocq 9.3.0 / OCaml 5.4.1 / Stdlib 9.2.0.
set -euo pipefail
ref=$(realpath "$1")
out=$(realpath -m "$2")
here=$(cd -- "$(dirname -- "$0")" && pwd)
mkdir -p "$out"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
rocq --version | tee "$out/version.txt"
grep -Eq '9\.3\.0([[:space:]]|$)' "$out/version.txt"
grep -Eq 'OCaml 5\.4\.1([[:space:]]|$)' "$out/version.txt"
opam list --installed --columns=name,version --color=never > "$out/opam.txt"
grep -Eq '^rocq-stdlib[[:space:]]+9\.2\.0([[:space:]]|$)' "$out/opam.txt"
python3 "$here/extract.py" "$ref" "$work"
cp "$work/extraction.json" "$out/"
for name in FiniteCarrier Counterexamples AdapterCore; do cp "$here/$name.v.in" "$work/$name.v"; done
cd "$work"
status=0
compiled=()
failed=()
for name in Extracted FiniteCarrier Counterexamples AdapterCore; do
  if rocq compile -q "$name.v" 2>&1 | tee "$out/$name.log"; then
    echo "COMPILED $name"
    compiled+=("$name")
  else
    status=1
    failed+=("$name")
  fi
done
python3 - "${compiled[@]}" <<'PY' > Audit.v
import pathlib,re,sys
for module in sys.argv[1:]:
    if module == 'Extracted': continue
    print(f'Require {module}.')
    src=pathlib.Path(module+'.v').read_text()
    # Each file has at most one wrapper module; no theorem in a nested section changes its path.
    prefix=module+'.'+({'FiniteCarrier':'FiniteCarrier.','AdapterCore':'AdapterCore.'}.get(module,''))
    for name in re.findall(r'^(?:Theorem|Lemma|Example)\s+(\w+)',src,re.M):
        print(f'Print Assumptions {prefix}{name}.')
PY
rocq compile -q Audit.v 2>&1 | tee "$out/assumptions.log"
expected=$(grep -c '^Print Assumptions ' Audit.v)
actual=$(grep -c '^Closed under the global context' "$out/assumptions.log" || true)
[[ "$expected" -eq "$actual" ]]
! grep -E 'Axioms:|Assumptions:' "$out/assumptions.log"
rocq check -silent "${compiled[@]}" Audit 2>&1 | tee "$out/kernel-check.log"
cp Audit.v "$out/Audit.v.txt"
printf 'kernel_checked_claims=%s\nsource=55f35ea08fb13a5366129b5e6b45458299ddfe8a\n' "$expected" | tee "$out/summary.txt"
printf 'compiled_modules=%s\nall_candidates_compile=%s\n' "${compiled[*]}" "$((1-status))" | tee -a "$out/summary.txt"
sha256sum ./*.v > "$out/source-sha256.txt"
for name in "${failed[@]}"; do echo "FAILED $name"; cat "$out/$name.log"; done
exit "$status"
