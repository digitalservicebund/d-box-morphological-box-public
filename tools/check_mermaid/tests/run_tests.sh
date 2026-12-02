#!/usr/bin/env bash
# Tests für check_mermaid.sh.
#
# Testdaten liegen in fixtures/:
#   good/<name>.md        muss vom Checker als OK akzeptiert werden
#   bad/<name>.md         muss vom Checker abgelehnt werden
#   bad/<name>.expected   Text, der in der Fehlermeldung vorkommen muss
#
# Neuer Testfall: Datei in good/ oder bad/ anlegen (bei bad/ mit .expected).
#
# Aufruf:  tools/check_mermaid/tests/run_tests.sh

set -uo pipefail

tests_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
checker="$tests_dir/../check_mermaid.sh"
fixtures="$tests_dir/fixtures"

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
expect_ok mehrere_gut "$fixtures/good/kontext.md" "$fixtures/good/zwei_bloecke.md"
for order in first last; do
  if [[ $order == first ]]; then files=("$fixtures/bad/rel_undefiniert.md" "$fixtures/good/kontext.md")
  else files=("$fixtures/good/kontext.md" "$fixtures/bad/rel_undefiniert.md"); fi
  if "$checker" "${files[@]}" >/dev/null 2>&1; then nok "fehler_$order" "erwartet Fehler, bekam OK"
  else ok "fehler_$order"; fi
done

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
