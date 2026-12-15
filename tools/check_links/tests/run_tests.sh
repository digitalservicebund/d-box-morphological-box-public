#!/usr/bin/env bash
# Tests for check_links.sh.
#
# Test data lives in fixtures/:
#   good/<name>.md        must be accepted by the checker as OK
#   bad/<name>.md         must be rejected by the checker
#   bad/<name>.expected   text that must appear in the error message
#
# New test case: add a file to good/ or bad/ (for bad/ with .expected).
# Link targets must be tracked by Git, so run "git add" on new ones first.
# Untracked targets are tested in a temporary repository.
#
# Usage:  tools/check_links/tests/run_tests.sh

set -uo pipefail

tests_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
checker="$tests_dir/../check_links.sh"
fixtures="$tests_dir/fixtures"

# In a Git hook, GIT_DIR, GIT_INDEX_FILE etc. point to the real repository;
# the tests must not use them for the temporary repository.
unset $(git rev-parse --local-env-vars)

pass=0
fail=0

ok()   { pass=$((pass + 1)); printf '  ok    %s\n' "$1"; }
nok()  { fail=$((fail + 1)); printf '  FAIL  %s: %s\n' "$1" "$2"; }

expect_ok() {
  local name="$1" out; shift
  if out=$("$checker" "$@" 2>&1); then ok "$name"
  else nok "$name" "erwartet OK, bekam:"$'\n'"$out"; fi
}

expect_error() {
  local name="$1" file="$2" msg="$3" out
  if out=$("$checker" "$file" 2>&1); then nok "$name" "erwartet Fehler \"$msg\", bekam OK"
  elif [[ "$out" != *"$msg"* ]]; then nok "$name" "erwartet Fehler \"$msg\", bekam:"$'\n'"$out"
  else ok "$name"; fi
}

printf 'Aufruf\n'
expect_error datei_fehlt "$fixtures/gibt_es_nicht.md" "Datei nicht gefunden"

printf '\nMehrere Dateien in einem Aufruf\n'
expect_ok mehrere_gut "$fixtures/good/relativ.md" "$fixtures/good/anker.md"
for order in first last; do
  if [[ $order == first ]]; then files=("$fixtures/bad/datei_fehlt.md" "$fixtures/good/relativ.md")
  else files=("$fixtures/good/relativ.md" "$fixtures/bad/datei_fehlt.md"); fi
  if "$checker" "${files[@]}" >/dev/null 2>&1; then nok "fehler_$order" "erwartet Fehler, bekam OK"
  else ok "fehler_$order"; fi
done

printf '\nAusgabe\n'
out=$("$checker" "$fixtures/bad/datei_fehlt.md" "$fixtures/good/relativ.md" "$fixtures/gibt_es_nicht.md" 2>&1)
if [[ "$out" == *"FEHLER: "* ]] && ! grep -qvE '^(OK|FEHLER): ' <<<"$out"; then ok jede_zeile_markiert
else nok jede_zeile_markiert "erwartet nur Zeilen mit OK: oder FEHLER:, bekam:"$'\n'"$out"; fi

printf '\nNicht in Git erfasste Ziele\n'
tmp="$(mktemp -d "${TMPDIR:-/tmp}/check_links.XXXXXX")" || exit 1
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/tools/check_links" "$tmp/ordner"
cp "$checker" "$tmp/tools/check_links/"
git -C "$tmp" init -q || exit 1
printf '[a](ziel.md)\n' > "$tmp/datei.md"
printf '[a](ordner/)\n' > "$tmp/verzeichnis.md"
printf '# Ziel\n' | tee "$tmp/ziel.md" > "$tmp/ordner/ziel.md"
git -C "$tmp" add datei.md verzeichnis.md
repo_checker="$checker"
checker="$tmp/tools/check_links/check_links.sh"  # checks its own repository
expect_error datei_nicht_erfasst "$tmp/datei.md" "Ziel nicht in Git erfasst (git add fehlt): ziel.md"
expect_error verzeichnis_nicht_erfasst "$tmp/verzeichnis.md" "Ziel nicht in Git erfasst (git add fehlt): ordner/"
git -C "$tmp" add ziel.md ordner
expect_ok datei_vorgemerkt "$tmp/datei.md"
expect_ok verzeichnis_vorgemerkt "$tmp/verzeichnis.md"
checker="$repo_checker"

printf '\nGute Daten\n'
for file in "$fixtures"/good/*.md; do
  expect_ok "$(basename "$file" .md)" "$file"
done

printf '\nSchlechte Daten\n'
for file in "$fixtures"/bad/*.md; do
  name="$(basename "$file" .md)"
  expected="${file%.md}.expected"
  if [[ ! -f "$expected" ]]; then
    nok "$name" "fehlende Datei $expected"
    continue
  fi
  expect_error "$name" "$file" "$(<"$expected")"
done

printf '\n%d bestanden, %d fehlgeschlagen\n' "$pass" "$fail"
[[ $fail -eq 0 ]]
