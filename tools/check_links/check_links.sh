#!/usr/bin/env bash
# Checks the internal links in Markdown files.
#
# Checks inline links and images [text](target), reference definitions
# [name]: target, and href="..." and src="..." in HTML tags:
#   - target is not empty
#   - relative paths (to the file's directory) and paths starting with "/"
#     (to the repository root) point to an existing file or directory in
#     the repository; %-encoding (e.g. %20) is decoded first
#   - the target is tracked by Git (committed or staged); otherwise the link
#     works locally, but not in CI or for others
#   - anchors (#section) in the same or another Markdown file match a
#     heading (spelled as on GitHub: lowercase, punctuation removed,
#     spaces to "-", duplicates with -1, -2 ...) or an <a id="..."> or
#     <a name="...">; anchors into other file types (e.g. #L10) are
#     not checked
#
# External links (http:, https:, mailto: and any other scheme) are not
# checked: they depend on the network and would make the hook and pipeline
# unreliable. Links in code blocks (``` or ~~~) and inline code (`...`) are
# skipped.
#
# Usage:  tools/check_links/check_links.sh [file.md ...]
# Without arguments, all Markdown files tracked by Git are checked,
# except third-party material under sources/ (sources/*/quellen/ and
# sources/neo-solution-architecture-develop/) and the test fixtures.
# Every output line starts with "OK:" or "FEHLER:".
# Exit code 0 = everything OK, 1 = errors found.

set -uo pipefail
export LC_ALL=C.UTF-8  # umlauts in anchors: lowercasing and [:alnum:]

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo_root="$(cd "$script_dir/../.." && pwd -P)"

if [[ $# -eq 0 ]]; then
  mapfile -d '' -t files < <(
    git -C "$repo_root" ls-files -z -- '*.md' \
      ':!sources/*/quellen/**' ':!sources/neo-solution-architecture-develop/**' \
      ':!tools/*/tests/fixtures/**'
  )
  if [[ ${#files[@]} -eq 0 ]]; then
    echo "Keine Markdown-Dateien gefunden."
    exit 0
  fi
  # Only existing files (skip files deleted in the working tree).
  set --
  for f in "${files[@]}"; do
    [[ -f "$repo_root/$f" ]] && set -- "$@" "$repo_root/$f"
  done
fi

# An inline link from "](": target without whitespace (parentheses only in
# pairs) or in <...>, optionally with a title.
re_inline='\]\((<[^>]*>|[^()[:space:]]*(\([^()[:space:]]*\)[^()[:space:]]*)*)([[:space:]]+("[^"]*"|'"'"'[^'"'"']*'"'"'|\([^)]*\)))?[[:space:]]*\)'
re_refdef='^ {0,3}\[[^]]+\]:[[:space:]]*(<[^>]*>|[^[:space:]]+)'
re_html='(href|src)[[:space:]]*=[[:space:]]*"([^"]*)"'
re_html_id='<a[[:space:]][^>]*(id|name)[[:space:]]*=[[:space:]]*"([^"]*)"'
re_fence='^ {0,3}(```+|~~~+)'
re_scheme='^[A-Za-z][A-Za-z0-9+.-]*:'
re_slug_link='^(.*)!?\[([^]]*)\]\([^)]*\)(.*)$'
re_slug_tag='^(.*)<[^>]*>(.*)$'
re_slug_us_start='^((.*[[:space:]])?)_+(.*)$'
re_slug_us_end='^(.*)_+(([[:space:]].*)?)$'

errors=0
file_errors=0
err() {
  errors=$((errors + 1))
  file_errors=$((file_errors + 1))
  printf 'FEHLER: %s:%s: %s\n' "$1" "$2" "$3" >&2
}

# Absolute path without symlinks and ../ for the existing file or
# directory "$1" (without realpath, which lacks -m on macOS).
# Result in REPLY.
abs_path() {
  if [[ -d "$1" ]]; then
    REPLY="$(cd "$1" && pwd -P)"
  else
    REPLY="$(cd "$(dirname "$1")" && pwd -P)/$(basename "$1")"
  fi
}

# Is the existing file or directory "$1" (absolute path in the repository)
# tracked by Git? A directory counts if it contains a tracked file.
declare -A tracked=()
is_tracked() {
  local rel="${1#"$repo_root"}"
  rel="${rel#/}"
  [[ -z "$rel" ]] && return 0  # repository root
  if [[ -z "${tracked[$rel]+x}" ]]; then
    if [[ -n "$(git -C "$repo_root" --literal-pathspecs ls-files -- "$rel")" ]]; then
      tracked[$rel]=1
    else
      tracked[$rel]=0
    fi
  fi
  [[ "${tracked[$rel]}" -eq 1 ]]
}

# Decodes %XX encoding. Result in REPLY.
url_decode() {
  local s="$1"
  if [[ "$s" != *%* ]]; then REPLY="$s"; return; fi
  s="${s//\\/\\\\}"
  printf -v REPLY '%b' "${s//%/\\x}"
}

# Removes inline code (`...`, ``...``) from "$1". Result in REPLY.
strip_code_spans() {
  local s="$1" out="" ticks
  while [[ "$s" =~ ^([^\`]*)(\`+)(.*)$ ]]; do
    out+="${BASH_REMATCH[1]}"
    ticks="${BASH_REMATCH[2]}"
    s="${BASH_REMATCH[3]}"
    if [[ "$s" == *"$ticks"* ]]; then
      s="${s#*"$ticks"}"
    else
      out+="$ticks"  # not closed: not code
    fi
  done
  REPLY="$out$s"
}

# Reads the file "$1" without code blocks into the array text (lines, code
# replaced by empty lines). Returns the line number of an unclosed code block
# in fence_open (0 = none).
read_text() {
  local line fence="" n=0
  text=()
  fence_open=0
  while IFS= read -r line || [[ -n "$line" ]]; do
    n=$((n + 1))
    line="${line%$'\r'}"
    if [[ -z "$fence" ]]; then
      if [[ "$line" =~ $re_fence ]]; then
        fence="${BASH_REMATCH[1]}"; fence_open=$n; text+=(""); continue
      fi
      text+=("$line")
    else
      # Closing fence: same character, at least as long, nothing else.
      if [[ "$line" =~ ^\ {0,3}(\`+|~+)[[:space:]]*$ && "${BASH_REMATCH[1]:0:1}" == "${fence:0:1}" \
            && ${#BASH_REMATCH[1]} -ge ${#fence} ]]; then
        fence=""; fence_open=0
      fi
      text+=("")
    fi
  done < "$1"
}

# Converts a heading into an anchor, like GitHub. Result in REPLY.
slugify() {
  local s="$1"
  s="${s//\`/}"
  while [[ "$s" =~ $re_slug_link ]]; do   # links and images: text only
    s="${BASH_REMATCH[1]}${BASH_REMATCH[2]}${BASH_REMATCH[3]}"
  done
  while [[ "$s" =~ $re_slug_tag ]]; do    # HTML tags
    s="${BASH_REMATCH[1]}${BASH_REMATCH[2]}"
  done
  s="${s//\*/}"
  # Remove "_" used as emphasis (at start or end of a word), keep it inside words.
  while [[ "$s" =~ $re_slug_us_start ]]; do s="${BASH_REMATCH[1]}${BASH_REMATCH[3]}"; done
  while [[ "$s" =~ $re_slug_us_end ]]; do s="${BASH_REMATCH[1]}${BASH_REMATCH[2]}"; done
  s="${s,,}"
  s="${s//[^[:alnum:] _-]/}"
  REPLY="${s// /-}"
}

# Collects the anchors of the Markdown file "$1" (absolute path) in
# anchors["$1"] as a list "|anchor1|anchor2|...|".
declare -A anchors=()
collect_anchors() {
  local file="$1" i line prev="" heading slug list="|" rest
  local -A seen=()
  [[ -n "${anchors[$file]+x}" ]] && return
  read_text "$file"
  for i in "${!text[@]}"; do
    line="${text[i]}"
    heading=""
    if [[ "$line" =~ ^\ {0,3}#{1,6}([[:space:]]+(.*))?$ ]]; then
      heading="${BASH_REMATCH[2]}"
      [[ "$heading" =~ ^(.*[^#[:space:]])?[[:space:]]+#+[[:space:]]*$ ]] && heading="${BASH_REMATCH[1]}"
      [[ "$heading" =~ ^#+[[:space:]]*$ ]] && heading=""
      heading="${heading%"${heading##*[![:space:]]}"}"
    elif [[ "$line" =~ ^\ {0,3}(=+|-+)[[:space:]]*$ && -n "$prev" \
            && ! "$prev" =~ ^\ {0,3}(#|\||[-*+][[:space:]]|[0-9]+[.\)][[:space:]]|\>) ]]; then
      heading="${prev#"${prev%%[![:space:]]*}"}"
      heading="${heading%"${heading##*[![:space:]]}"}"
    fi
    if [[ -n "$heading" || "$line" =~ ^\ {0,3}#{1,6}[[:space:]]*$ ]]; then
      slugify "$heading"; slug="$REPLY"
      if [[ -n "${seen[$slug]+x}" ]]; then
        seen[$slug]=$((seen[$slug] + 1))
        slug="$slug-${seen[$slug]}"
      else
        seen[$slug]=0
      fi
      list+="$slug|"
    fi
    rest="$line"
    while [[ "$rest" =~ $re_html_id ]]; do
      list+="${BASH_REMATCH[2]}|"
      rest="${rest#*"${BASH_REMATCH[0]}"}"
    done
    prev="$line"
    [[ "$line" =~ ^[[:space:]]*$ ]] && prev=""
  done
  anchors[$file]="$list"
}

# Checks a link target. Parameters: file line target
check_target() {
  local file="$1" lineno="$2" target="$3" path anchor="" dir resolved abs
  if [[ "$target" == \<*\> ]]; then target="${target:1:${#target}-2}"; fi
  if [[ -z "$target" ]]; then
    err "$file" "$lineno" "leeres Linkziel"
    return
  fi
  if [[ "$target" =~ $re_scheme ]]; then
    external=$((external + 1))
    return
  fi
  internal=$((internal + 1))
  path="${target%%#*}"
  [[ "$target" == *#* ]] && anchor="${target#*#}"
  path="${path%%\?*}"
  url_decode "$path"; path="$REPLY"

  if [[ -z "$path" ]]; then
    abs="$file_abs"
  else
    if [[ "$path" == /* ]]; then resolved="$repo_root$path"
    else dir="$(dirname "$file_abs")"; resolved="$dir/$path"; fi
    if [[ ! -e "$resolved" ]]; then
      err "$file" "$lineno" "Ziel nicht gefunden: $target"
      return
    fi
    abs_path "$resolved"; abs="$REPLY"
    if [[ "$abs" != "$repo_root" && "$abs" != "$repo_root"/* ]]; then
      err "$file" "$lineno" "Ziel liegt außerhalb des Repositorys: $target"
      return
    fi
    if ! is_tracked "$abs"; then
      err "$file" "$lineno" "Ziel nicht in Git erfasst (git add fehlt): $target"
      return
    fi
  fi

  [[ -z "$anchor" ]] && return
  [[ "$abs" == *.md && -f "$abs" ]] || return
  url_decode "$anchor"; anchor="$REPLY"
  collect_anchors "$abs"
  if [[ "${anchors[$abs]}" != *"|$anchor|"* ]]; then
    err "$file" "$lineno" "Anker nicht gefunden: $target"
  fi
}

for file in "$@"; do
  file_errors=0
  internal=0
  external=0
  if [[ ! -f "$file" ]]; then
    err "$file" 0 "Datei nicht gefunden"
    continue
  fi
  abs_path "$file"; file_abs="$REPLY"
  read_text "$file"
  [[ $fence_open -gt 0 ]] && err "$file" "$fence_open" "Codeblock nicht geschlossen"
  lines=("${text[@]}")
  for i in "${!lines[@]}"; do
    lineno=$((i + 1))
    strip_code_spans "${lines[i]}"; line="$REPLY"
    [[ "$line" == *[\]=]* ]] || continue
    if [[ "$line" =~ $re_refdef ]]; then
      check_target "$file" "$lineno" "${BASH_REMATCH[1]}"
    fi
    rest="$line"
    while [[ "$rest" =~ $re_inline ]]; do
      match="${BASH_REMATCH[0]}"
      check_target "$file" "$lineno" "${BASH_REMATCH[1]}"
      rest="${rest#*"$match"}"
    done
    rest="$line"
    while [[ "$rest" =~ $re_html ]]; do
      match="${BASH_REMATCH[0]}"
      check_target "$file" "$lineno" "${BASH_REMATCH[2]}"
      rest="${rest#*"$match"}"
    done
  done
  [[ $file_errors -eq 0 ]] && printf 'OK: %s (%d interne(r) Link(s), %d externe(r) nicht geprüft)\n' "$file" "$internal" "$external"
done

[[ $errors -eq 0 ]]
