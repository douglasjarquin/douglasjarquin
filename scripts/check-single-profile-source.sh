#!/usr/bin/env bash
set -euo pipefail

export LC_ALL=C
unset CDPATH

root="$(cd -- "$(dirname -- "$0")/.." && pwd)"
readme="${1:-$root/README.md}"
agents="${2:-$root/AGENTS.md}"

urls() {
  { grep -oE 'https?://[^[:space:]<>()'\'']+' "$1" || true; } \
    | sed -E 's/[.,;:]+$//; s#/$##' \
    | sort -u
}

shared="$(comm -12 <(urls "$readme") <(urls "$agents"))"
if [[ -z "$shared" ]]; then
  exit 0
fi

while IFS= read -r url; do
  printf '%s\n' "AGENTS.md repeats ${url}. That URL is already in README.md. Edit README.md only. Do not copy profile links into AGENTS.md."
done <<< "$shared"
exit 1
