#!/usr/bin/env bash
set -euo pipefail

index=web/dist/index.html
test -s "$index"
grep -Eq '<button[[:space:]>]' "$index"
test -n "$(find web/dist -type f \( -name '*.js' -o -name '*.mjs' \) -size +0c -print -quit)"
