#!/usr/bin/env bash
set -euo pipefail
export LC_ALL=C

root=$(cd "$(dirname "$0")/.." && pwd)
formal="$root/SURK-III-v1.0/formal"
build=$(mktemp -d)
trap 'rm -rf -- "$build"' EXIT
rocq --version

check_library() (
    local directory=$1 namespace=$2
    mkdir "$build/$namespace"
    cd "$build/$namespace"
    cp "$directory/"*.v "$directory/Makefile" .
    echo "=== $namespace ==="

    # Compare named proof declarations with the commands in the audit module.
    sed -nE 's/^[[:space:]]*(Theorem|Lemma|Example|Fact|Remark|Corollary|Proposition)[[:space:]]+([[:alnum:]_]+).*/\2/p' *.v | sort > declared
    sed -nE 's/^Print Assumptions ([[:alnum:]_]+)\.$/\1/p' Audit.v | sort > audited
    diff -u declared audited
    if grep -nE '\b(Admitted|admit|Abort)\b' *.v; then
        echo "Unfinished proof in $namespace" >&2
        exit 1
    fi
    make all 2>&1 | tee compile.log
    local count
    count=$(wc -l < audited)
    test "$count" -gt 0
    test "$(grep -cx 'Closed under the global context' compile.log)" -eq "$count"

    local modules=()
    for source in *.v; do
        test -s "${source%.v}.vo"
        modules+=("$namespace.${source%.v}")
    done
    rocq check -silent -o -Q . "$namespace" "${modules[@]}" 2>&1 | tee kernel.log
    for condition in 'Axioms' 'Constants/Inductives relying on type-in-type' \
        'Constants/Inductives relying on unsafe (co)fixpoints' 'Inductives whose positivity is assumed'; do
        grep -Fxq "* $condition: <none>" kernel.log
    done
    echo "PASS $namespace: ${#modules[@]} modules, $count closed proofs"
)

check_library "$formal/rocq" GSF
check_library "$formal/surk" SURK
check_library "$formal/surk2" SURKII
check_library "$formal/surk3" SURKIII
check_library "$root/SURK-IV-v1.0/formal" SURKIV
check_library "$root/SURK-V-v1.0/formal" SURKV
