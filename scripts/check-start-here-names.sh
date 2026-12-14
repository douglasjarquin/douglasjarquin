#!/usr/bin/env bash
set -euo pipefail

export LC_ALL=C
unset CDPATH

root="$(cd -- "$(dirname -- "$0")/.." && pwd)"
readme="${1:-$root/README.md}"
feature="${2:-$root/docs/features/profile-readme.md}"

mapfile -t labels < <(
  awk '
    $0 == "## Start here" { p = 1; next }
    p && $0 ~ /^## / { exit }
    p { print }
  ' "$readme" \
    | { grep -oE '\[[^]]+\]\([^)]+\)' || true; } \
    | while IFS= read -r raw; do
        raw="${raw#\[}"
        printf '%s\n' "${raw%%\]*}"
      done
)

if [[ ${#labels[@]} -eq 0 ]]; then
  printf '%s\n' "README.md has no link texts under ## Start here. Add those links, then use the same names in docs/features/profile-readme.md."
  exit 1
fi

phrase="${labels[0]}"
if [[ ${#labels[@]} -eq 2 ]]; then
  phrase="${labels[0]} and ${labels[1]}"
elif [[ ${#labels[@]} -gt 2 ]]; then
  phrase="${labels[0]}"
  last=$((${#labels[@]} - 1))
  for ((i = 1; i < last; i++)); do
    phrase+=", ${labels[i]}"
  done
  phrase+=", and ${labels[last]}"
fi

expected="The list links ${phrase}."
mapfile -t found < <({ grep -nF -- '- **Start here.**' "$feature" || true; })

if [[ ${#found[@]} -ne 1 ]]; then
  printf '%s\n' "docs/features/profile-readme.md must contain one Start here sentence: ${expected}"
  printf '%s\n' "Edit that sentence so it names the README.md link texts under ## Start here. Do not keep a second project list."
  exit 1
fi

line="${found[0]#*:}"
if [[ "$line" == *"$expected"* ]]; then
  exit 0
fi

printf '%s\n' "docs/features/profile-readme.md Start here sentence does not match README.md."
printf '%s\n' "Expected: ${expected}"
printf '%s\n' "Found: ${line}"
printf '%s\n' "Edit docs/features/profile-readme.md so that sentence matches the link texts under ## Start here in README.md."
exit 1
