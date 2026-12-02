#!/usr/bin/env bash
set -euo pipefail
export LC_ALL=C

root=$(cd "$(dirname "$0")/.." && pwd)
exec node "$root/verification/verify.mjs" "$root" "$@"
