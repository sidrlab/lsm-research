#!/usr/bin/env bash
set -euo pipefail
export LC_ALL=C

formal=$(cd "$(dirname "$0")/../SURK-III-v1.0/formal" && pwd)
build=$(mktemp -d)
trap 'rm -rf -- "$build"' EXIT
rocq --version

check_library() (
    local directory=$1 namespace=$2
    mkdir "$build/$directory"
    cd "$build/$directory"
    cp "$formal/$directory/"*.v "$formal/$directory/Makefile" .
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

check_library rocq GSF
check_library surk SURK
check_library surk2 SURKII
check_library surk3 SURKIII
