#!/usr/bin/env bash
# Converts each Markdown file into a PDF (A4) in the same folder.
# The file name starts with today's date, e.g. 2026-12-18_umsetzungswege.pdf.
# Usage: ./md_to_pdf.sh umsetzungswege.md [more.md …]
# Requires: Node.js (npm) and Google Chrome. Downloads the npm packages "marked" and "mermaid" on every run.
# Mermaid blocks (```mermaid) are rendered in Chrome and embedded in the PDF as graphics.
# Optional environment variables (set in the devcontainer):
#   CHROME               path to Chrome or chrome-headless-shell
#   CHROME_ARGS          extra Chrome options, e.g. --no-sandbox
#   MD_TO_PDF_MODULES    preinstalled node_modules folder with marked and mermaid (skips the npm download)
set -euo pipefail

if [ $# -eq 0 ]; then
  echo "Usage: $0 file.md [more.md …]" >&2
  exit 1
fi

CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
[ -x "$CHROME" ] || { echo "Chrome not found: $CHROME (set the path with CHROME=…)" >&2; exit 1; }
command -v node >/dev/null || { echo "node not found" >&2; exit 1; }

# Work folder with its own npm cache and Chrome profile, deleted on exit
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

if [ -n "${MD_TO_PDF_MODULES:-}" ]; then
  [ -d "$MD_TO_PDF_MODULES/marked" ] && [ -d "$MD_TO_PDF_MODULES/mermaid" ] \
    || { echo "marked/mermaid missing in MD_TO_PDF_MODULES=$MD_TO_PDF_MODULES" >&2; exit 1; }
  ln -s "$MD_TO_PDF_MODULES" "$WORK/node_modules"
else
  command -v npm >/dev/null || { echo "npm not found" >&2; exit 1; }
  (cd "$WORK" && npm init -y >/dev/null && npm install --silent --cache "$WORK/npmcache" marked@15 mermaid@11 >/dev/null)
fi
cp "$WORK/node_modules/mermaid/dist/mermaid.min.js" "$WORK/"

cat > "$WORK/build.mjs" <<'EOF'
import { marked } from 'marked';
import fs from 'fs';
const [,, src, out] = process.argv;
let md = fs.readFileSync(src, 'utf8');
// Output Mermaid blocks as <pre class="mermaid"> instead of code; the browser renders them
const esc = s => s.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
marked.use({ renderer: { code({ text, lang }) {
  return lang === 'mermaid' ? `<pre class="mermaid">${esc(text)}</pre>\n` : false;
} } });
// Render GitHub alerts ("> [!note]", "> [!important]" …) as a box
const labels = { note: 'Hinweis', tip: 'Tipp', important: 'Wichtig', warning: 'Warnung', caution: 'Achtung' };
md = md.replace(/^> \[!(\w+)\]\n((?:>.*\n?)+)/gm, (_, kind, body) =>
  `<div class="note"><strong>${labels[kind.toLowerCase()] ?? kind}</strong>\n\n` +
  body.replace(/^> ?/gm, '') + '\n</div>\n');
const html = marked.parse(md, { gfm: true });
const title = (md.match(/^# (.*)$/m) || [, 'Dokument'])[1];
fs.writeFileSync(out, `<!DOCTYPE html><html lang="de"><head><meta charset="utf-8"><title>${title}</title>
<style>
@page { size: A4; margin: 18mm 16mm; }
body { font-family: -apple-system, "Helvetica Neue", Arial, sans-serif; font-size: 10pt; line-height: 1.45; color: #1a1a1a; }
h1 { font-size: 18pt; margin: 0 0 .6em; }
h2 { font-size: 13.5pt; margin: 1.4em 0 .5em; border-bottom: 1px solid #ccc; padding-bottom: .2em; break-after: avoid; }
h3 { font-size: 11pt; margin: 1.1em 0 .4em; break-after: avoid; }
table { border-collapse: collapse; width: 100%; margin: .6em 0 1em; font-size: 8.5pt; }
th, td { border: 1px solid #bbb; padding: 4px 6px; vertical-align: top; text-align: left; }
th { background: #f0f0f0; }
tr { break-inside: avoid; }
code { font-family: Menlo, monospace; font-size: .88em; background: #f3f3f3; padding: 0 3px; border-radius: 3px; }
pre code { display: block; padding: .5em; white-space: pre-wrap; }
a { color: #0b5cad; text-decoration: none; }
.note { border-left: 4px solid #0b5cad; background: #eef4fb; padding: .5em .9em; margin: 1em 0; }
.note p { margin: .3em 0; }
li { margin: .2em 0; }
pre.mermaid { background: none; text-align: center; margin: 1em 0; break-inside: avoid; }
pre.mermaid svg { max-width: 100%; height: auto; }
</style></head><body>${html}
<script src="mermaid.min.js"></script>
<script>
mermaid.initialize({ startOnLoad: false, theme: 'default', securityLevel: 'loose',
  fontFamily: '-apple-system, "Helvetica Neue", Arial, sans-serif',
  flowchart: { useMaxWidth: true }, sequence: { useMaxWidth: true }, c4: { useMaxWidth: true } });
mermaid.run().catch(e => document.body.insertAdjacentHTML('afterbegin',
  '<pre style="color:#b00">Mermaid error: ' + e.message + '</pre>'));
</script></body></html>`);
EOF

DATUM="$(date +%Y-%m-%d)"

for MD in "$@"; do
  [ -f "$MD" ] || { echo "File not found: $MD" >&2; exit 1; }
  ABS="$(cd "$(dirname "$MD")" && pwd)/$(basename "$MD")"
  PDF="$(dirname "$ABS")/${DATUM}_$(basename "${ABS%.md}").pdf"
  HTML="$WORK/$(basename "${ABS%.md}").html"
  (cd "$WORK" && node build.mjs "$ABS" "$HTML")
  # shellcheck disable=SC2086 # split CHROME_ARGS on purpose
  "$CHROME" ${CHROME_ARGS:-} --headless=new --disable-gpu --no-pdf-header-footer \
    --user-data-dir="$WORK/chrome" --virtual-time-budget=20000 --print-to-pdf="$PDF" "file://$HTML" >/dev/null 2>&1
  echo "PDF created: $PDF"
done
