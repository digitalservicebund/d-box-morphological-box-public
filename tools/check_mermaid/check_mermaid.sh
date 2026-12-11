#!/usr/bin/env bash
# Checks the Mermaid diagrams (```mermaid blocks) in Markdown files.
#
# Without a Mermaid parser: checks the C4 subset of the Mermaid syntax as used
# in e2ee-at-org-boundary/components/. Only what is listed here is supported;
# everything else is reported as an error (better too strict than too lax).
#
# Checks:
#   - block: closed with ```, not empty
#   - first line: C4Context, C4Container, C4Component, C4Dynamic or
#     C4Deployment (other diagram types are rejected)
#   - every further line is empty, a comment (%%), "title ...", "}" or
#     a macro NAME(arguments) with a known NAME
#   - arguments: comma-separated, each an alias (letters, digits, _),
#     "text" (without further quotes) or $key="value"
#   - elements (Person, System, Container, Component ...): alias and
#     label, no "{"
#   - boundaries (System_Boundary, Container_Boundary ...): alias and
#     label, "{" at end of line; "{" and "}" balanced
#   - relationships (Rel, BiRel, Rel_U ...): from, to and label
#   - aliases unique, relationships and Update*Style refer only to
#     defined aliases
#
# Usage:  tools/check_mermaid/check_mermaid.sh [file.md ...]
# Without arguments, all Markdown files tracked by Git that contain a
# Mermaid block are checked, except under sources/ (third-party material)
# and the test fixtures.
# Exit code 0 = everything OK, 1 = errors found.

set -uo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo_root="$(cd "$script_dir/../.." && pwd)"

if [[ $# -eq 0 ]]; then
  mapfile -t files < <(
    git -C "$repo_root" grep -l '^[[:space:]]*```mermaid' -- '*.md' \
      ':!sources/**' ':!tools/check_mermaid/tests/fixtures/**' || true
  )
  if [[ ${#files[@]} -eq 0 ]]; then
    echo "Keine Markdown-Dateien mit Mermaid-Diagramm gefunden."
    exit 0
  fi
  set -- "${files[@]/#/$repo_root/}"
fi

headers='C4Context|C4Container|C4Component|C4Dynamic|C4Deployment'
elements='Person|Person_Ext|System|System_Ext|SystemDb|SystemDb_Ext|SystemQueue|SystemQueue_Ext|Container|Container_Ext|ContainerDb|ContainerDb_Ext|ContainerQueue|ContainerQueue_Ext|Component|Component_Ext|ComponentDb|ComponentDb_Ext|ComponentQueue|ComponentQueue_Ext'
boundaries='Boundary|Enterprise_Boundary|System_Boundary|Container_Boundary|Deployment_Node|Node|Node_L|Node_R'
rels='Rel|BiRel|Rel_U|Rel_Up|Rel_D|Rel_Down|Rel_L|Rel_Left|Rel_R|Rel_Right|Rel_Back'

re_alias='^[A-Za-z0-9_]+$'
re_macro='^[[:space:]]*([A-Za-z0-9_]+)\((.*)\)[[:space:]]*(\{)?[[:space:]]*$'
# One argument at the start of $rest, followed by a comma or the end.
re_arg='^[[:space:]]*([A-Za-z0-9_]+|"[^"]*"|\$[A-Za-z0-9_]+="[^"]*")[[:space:]]*(,(.*))?$'

errors=0
file_errors=0
err() {
  errors=$((errors + 1))
  file_errors=$((file_errors + 1))
  printf '%s:%s: %s\n' "$1" "$2" "$3" >&2
}

# Splits "$1" into positional arguments (args) and named ones ($key=...).
# Returns 1 on a syntax error.
split_args() {
  local rest="$1"
  args=()
  [[ "$rest" =~ ^[[:space:]]*$ ]] && return 0
  while :; do
    [[ "$rest" =~ $re_arg ]] || return 1
    args+=("${BASH_REMATCH[1]}")
    [[ -z "${BASH_REMATCH[2]}" ]] && return 0
    rest="${BASH_REMATCH[3]}"
  done
}

positional_count() {
  local n=0 a
  for a in "${args[@]}"; do [[ "$a" == \$* ]] || n=$((n + 1)); done
  echo "$n"
}

check_alias() {  # file line alias role
  [[ "$3" =~ $re_alias ]] || err "$1" "$2" "$4 \"$3\" ist kein gültiger Alias (erlaubt: Buchstaben, Ziffern, _)"
}

check_block() {  # file start_line lines...
  local file="$1" start="$2"; shift 2
  local -a lines=("$@")
  local -A defined=()
  local -a refs=()
  local depth=0 i n line lineno name brace pos

  local first=-1
  for i in "${!lines[@]}"; do
    if [[ ! "${lines[i]}" =~ ^[[:space:]]*(%%.*)?$ ]]; then first=$i; break; fi
  done
  if [[ $first -lt 0 ]]; then
    err "$file" "$start" "Mermaid-Block ist leer"
    return
  fi
  if [[ ! "${lines[first]}" =~ ^[[:space:]]*($headers)[[:space:]]*$ ]]; then
    local type
    read -r type _ <<< "${lines[first]}"
    err "$file" "$((start + first))" "Diagrammtyp \"$type\" nicht unterstützt (erwartet: ${headers//|/, })"
    return
  fi

  for ((i = first + 1; i < ${#lines[@]}; i++)); do
    line="${lines[i]}"
    lineno=$((start + i))
    [[ "$line" =~ ^[[:space:]]*(%%.*)?$ ]] && continue
    [[ "$line" =~ ^[[:space:]]*title([[:space:]].*)?$ ]] && continue
    if [[ "$line" =~ ^[[:space:]]*\}[[:space:]]*$ ]]; then
      if [[ $depth -eq 0 ]]; then err "$file" "$lineno" "\"}\" ohne offene Boundary"
      else depth=$((depth - 1)); fi
      continue
    fi
    if [[ ! "$line" =~ $re_macro ]]; then
      err "$file" "$lineno" "Zeile nicht erkannt (erwartet NAME(...), title, }, %% oder leer): $line"
      continue
    fi
    name="${BASH_REMATCH[1]}"
    brace="${BASH_REMATCH[3]}"
    if ! split_args "${BASH_REMATCH[2]}"; then
      err "$file" "$lineno" "Argumente von $name nicht erkannt (Alias, \"Text\" oder \$schluessel=\"Wert\", durch Komma getrennt): $line"
      continue
    fi
    pos=$(positional_count)

    if [[ "$name" =~ ^($elements|$boundaries)$ ]]; then
      local is_boundary=0
      [[ "$name" =~ ^($boundaries)$ ]] && is_boundary=1
      if [[ $pos -lt 2 ]]; then
        err "$file" "$lineno" "$name braucht mindestens Alias und Bezeichnung"
        continue
      fi
      check_alias "$file" "$lineno" "${args[0]}" "$name:"
      [[ "${args[1]}" == \"* ]] || err "$file" "$lineno" "$name: Bezeichnung muss in Anführungszeichen stehen"
      if [[ -n "${defined[${args[0]}]:-}" ]]; then
        err "$file" "$lineno" "Alias \"${args[0]}\" ist mehrfach definiert (zuerst in Zeile ${defined[${args[0]}]})"
      else
        defined[${args[0]}]=$lineno
      fi
      if [[ $is_boundary -eq 1 ]]; then
        if [[ -z "$brace" ]]; then err "$file" "$lineno" "$name: \"{\" am Zeilenende fehlt"
        else depth=$((depth + 1)); fi
      elif [[ -n "$brace" ]]; then
        err "$file" "$lineno" "$name ist keine Boundary, \"{\" nicht erlaubt"
      fi
      continue
    fi

    if [[ -n "$brace" ]]; then
      err "$file" "$lineno" "$name: \"{\" nicht erlaubt"
      continue
    fi

    if [[ "$name" =~ ^($rels)$ ]]; then
      if [[ $pos -lt 3 ]]; then
        err "$file" "$lineno" "$name braucht mindestens Von, Nach und Bezeichnung"
        continue
      fi
      check_alias "$file" "$lineno" "${args[0]}" "$name: Von"
      check_alias "$file" "$lineno" "${args[1]}" "$name: Nach"
      [[ "${args[2]}" == \"* ]] || err "$file" "$lineno" "$name: Bezeichnung muss in Anführungszeichen stehen"
      refs+=("$lineno ${args[0]}" "$lineno ${args[1]}")
    elif [[ "$name" == UpdateElementStyle || "$name" == UpdateBoundaryStyle ]]; then
      [[ $pos -ge 1 ]] && refs+=("$lineno ${args[0]}") || err "$file" "$lineno" "$name braucht einen Alias"
    elif [[ "$name" == UpdateRelStyle ]]; then
      [[ $pos -ge 2 ]] && refs+=("$lineno ${args[0]}" "$lineno ${args[1]}") || err "$file" "$lineno" "$name braucht Von und Nach"
    elif [[ "$name" == UpdateLayoutConfig ]]; then
      :
    else
      err "$file" "$lineno" "unbekanntes Makro \"$name\""
    fi
  done

  [[ $depth -gt 0 ]] && err "$file" "$((start + ${#lines[@]} - 1))" "$depth Boundary/Boundaries nicht mit \"}\" geschlossen"

  local ref
  for ref in "${refs[@]}"; do
    [[ -n "${defined[${ref#* }]:-}" ]] || err "$file" "${ref%% *}" "Verweis auf undefinierten Alias \"${ref#* }\""
  done
}

for file in "$@"; do
  file_errors=0
  if [[ ! -f "$file" ]]; then
    err "$file" 0 "Datei nicht gefunden"
    continue
  fi
  blocks=0
  in_block=0
  start=0
  block=()
  lineno=0
  while IFS= read -r line || [[ -n "$line" ]]; do
    lineno=$((lineno + 1))
    line="${line%$'\r'}"
    if [[ $in_block -eq 0 ]]; then
      if [[ "$line" =~ ^[[:space:]]*\`\`\`mermaid[[:space:]]*$ ]]; then
        in_block=1; start=$((lineno + 1)); block=()
      fi
    elif [[ "$line" =~ ^[[:space:]]*\`\`\`[[:space:]]*$ ]]; then
      in_block=0; blocks=$((blocks + 1))
      check_block "$file" "$start" ${block[@]+"${block[@]}"}
    else
      block+=("$line")
    fi
  done < "$file"
  [[ $in_block -eq 1 ]] && err "$file" "$((start - 1))" "Mermaid-Block nicht mit \`\`\` geschlossen"
  [[ $file_errors -eq 0 ]] && printf 'OK: %s (%d Mermaid-Diagramm(e))\n' "$file" "$blocks"
done

[[ $errors -eq 0 ]]
