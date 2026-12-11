# Developing

The CSV format, Mermaid diagrams and local Markdown links are checked automatically before each commit via [lefthook](https://github.com/evilmartians/lefthook). After cloning, install lefthook and activate the hooks once:

```sh
lefthook install
```

To run the check manually:

```sh
tools/check_csv/check_csv.sh
```

The default checks `morph_box.csv`; pass `existing_solutions.csv` or `abkuerzungen.csv` to check those files, or pass both file names to check them together. The morphological box uses the clustered header and permits `exklusiv`, `Bündel`, and `gesetzt` in `Auswahl`.

The checker has its own tests, which run automatically before each push. When changing the checker, add a good and a bad test case for each new or changed check in `tools/check_csv/tests/fixtures/` (`good/<name>.csv`, or `bad/<name>.csv` plus `bad/<name>.expected` containing the expected error message). For the solution schema, use `solutions/good/<name>/existing_solutions.csv` or `solutions/bad/<name>/existing_solutions.csv` with an `expected` file in the same directory. For the glossary, use `glossary/good/<name>/abkuerzungen.csv` or `glossary/bad/<name>/abkuerzungen.csv` with an `expected` file in the same directory. For the confidentiality levels, use `levels/good/<name>/vertraulichkeit_stufen.csv` or `levels/bad/<name>/vertraulichkeit_stufen.csv` with an `expected` file in the same directory; for the short version, use the same structure under `levels_short/` with the filename `vertraulichkeit_kurzfassung.csv`. For the cross-cutting topics, use the same structure under `crosscut/` with the filename `vertraulichkeit_querschnittsthemen.csv`. For named morphological-box fixtures, use the same structure under `clustered/` with the filename `morph_box.csv`:

```sh
tools/check_csv/tests/run_tests.sh
```

## Mermaid diagrams

The Mermaid diagrams in Markdown files (currently `e2ee-at-org-boundary/components/`) are checked before each push and in CI by `tools/check_mermaid/check_mermaid.sh`, a plain Bash script without the Mermaid parser. It covers the C4 subset of Mermaid used here: known diagram types and macros, argument syntax, balanced boundary braces, unique aliases and relations that point to defined aliases. Anything it does not know is reported as an error; if you need another macro or diagram type, extend the checker. It does not guarantee that Mermaid renders the diagram, so still look at the preview (e.g. on GitHub or in <https://mermaid.live>).

Without arguments it checks all Markdown files tracked by Git that contain a Mermaid block, except `sources/`:

```sh
tools/check_mermaid/check_mermaid.sh
tools/check_mermaid/check_mermaid.sh e2ee-at-org-boundary/components/kontext.md
```

When changing the checker, add test cases in `tools/check_mermaid/tests/fixtures/` (`good/<name>.md`, or `bad/<name>.md` plus `bad/<name>.expected` containing the expected error message) and run:

```sh
tools/check_mermaid/tests/run_tests.sh
```

## Links in Markdown files

The internal links in Markdown files are checked before each push and in CI by `tools/check_links/check_links.sh`, a plain Bash script. It checks inline links and images, reference definitions and `href`/`src` in HTML tags: relative paths (and paths starting with `/`, relative to the repository root) must point to an existing file or directory inside the repository, and anchors (`#abschnitt`) in Markdown files must match a heading, slugified like GitHub does (lowercase, punctuation removed, spaces to `-`, duplicates with `-1`, `-2` ...), or an `<a id="...">`. Links inside code blocks and inline code are skipped. External links (`https:`, `mailto:` ...) are not checked, so that the hook and CI do not depend on the network.

Without arguments it checks all Markdown files tracked by Git, except third-party material in `sources/*/quellen/` and `sources/neo-solution-architecture-develop/`:

```sh
tools/check_links/check_links.sh
tools/check_links/check_links.sh README.md sources.md
```

When changing the checker, add test cases in `tools/check_links/tests/fixtures/` (`good/<name>.md`, or `bad/<name>.md` plus `bad/<name>.expected` containing the expected error message; `good/ziel.md` serves as link target) and run:

```sh
tools/check_links/tests/run_tests.sh
```
