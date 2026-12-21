# d-box Morphologischer Kasten

[English version below](#english)

Kern dieses Repositorys ist ein morphologischer Kasten für strukturierte Entscheidungen zur d-box, einem geplanten zentralen, bidirektionalen Verwaltungspostfach für die deutsche öffentliche Verwaltung und Teil des Deutschland-Stacks.

## Hauptartefakt

[morph_box.csv](morph_box.csv) ist der morphologische Kasten. Jede Zeile ist eine Entscheidungsdimension (`Dimension`) mit ihren Ausprägungen (`Ausprägung`). Die Datei kann in Miro importiert und aus Miro exportiert werden.

## Weitere Artefakte

Diese Dateien bauen auf dem morphologischen Kasten auf oder ergänzen ihn:

- [existing_solutions.csv](existing_solutions.csv): vergleicht bestehende deutsche und internationale Lösungen anhand der Dimensionen des morphologischen Kastens, eine Spalte je Lösung.
- [vergleich_betrieb/](vergleich_betrieb): vergleicht drei Betriebsmodelle (ein staatlicher Betreiber, staatlich-föderierter Verbund, offener Betreiberverbund) in einer kompakten und einer detaillierten Tabelle, ergänzt um eine Einordnung zu Art. 91c GG.
- [vertraulichkeit/](vertraulichkeit): vergleicht Vertraulichkeitsstufen von Transportverschlüsselung bis Ende-zu-Ende-Verschlüsselung bis zum Endgerät: wer welche Inhalte und Metadaten lesen kann, Funktionsumfang, Aufwand und ZaPuK-Status. Dazu eine Kurzfassung und stufenübergreifende Querschnittsthemen wie Schlüssel-Backup.
- [matrix_betrieb_vertraulichkeit/](matrix_betrieb_vertraulichkeit): kombiniert die drei Betriebsmodelle mit den drei Vertraulichkeitsstufen der Kurzfassung in einer 3×3-Matrix, detailliert als Markdown-Tabelle und kompakt als CSV für Folien.
- [zentrale_dienste.csv](zentrale_dienste.csv): listet zentrale Dienste (z. B. BundID) mit ihren Funktionen, der zugehörigen Dimension des Kastens, Betreiber, Einschränkungen und Quellen.
- [abkuerzungen.csv](abkuerzungen.csv): erklärt die in `morph_box.csv` und `existing_solutions.csv` verwendeten Abkürzungen (Spalten `Abkürzung`, `Bedeutung`).
- [bewertungskriterien.md](bewertungskriterien.md): enthält Fragen zur Bewertung eines gewählten Lösungswegs. Die Kriterien sind keine zusätzlichen Ausprägungen.
- [e2ee-at-org-boundary/components/](e2ee-at-org-boundary/components): Entwurf eines C4-Architekturdiagramms der Komponenten einer Softwarelösung für die d-box, als Mermaid-Diagramm.

## Quellen

[sources/](sources) enthält die Belege für den morphologischen Kasten und den Vergleich bestehender Lösungen:

- Je untersuchter Lösung ein Ordner (z. B. `BundID-ZBP/`, `ELSTER/`, `Digital-Post-Daenemark/`) mit einer verdichteten Analyse und lokalen Kopien von Primärquellen wie Gesetzen, Spezifikationen und offizieller Dokumentation.
- Je Lösung eine Datei `Referenzen-<Name>.md`, die die Hauptquellen mit Kürzeln auflistet und jeder Dimension ihre Aussage, Quellen und Evidenzstufe zuordnet. Die Evidenzstufen sind auch in den CSV-Zellen markiert, siehe [Evidenzstufen](#evidenzstufen).
- Kopie der ZaPuK-Zielarchitektur, Tag v1.1.1 (`ZaPuK/quellen/zapuk-v1.1.1/`) und von Neo, ihrer Matrix-basierten Referenzimplementierung (`neo-solution-architecture-develop/`).

[sources.md](sources.md) ist die Übersicht über diesen Ordner. Sie beschreibt jeden Ordner und jede Datei und wofür sie sich eignen.

### Evidenzstufen

Jede Aussage über eine Lösung hat eine Evidenzstufe. Die Referenzdateien nennen sie als Zahl in der Spalte `Stufe`, die CSV-Zellen als Markierung.

| Stufe | Markierung | Bedeutung |
|---|---|---|
| 3 | unmarkiert | in einer Primärquelle im Volltext geprüft |
| 2 | `[Indiz]` | Sekundärquelle, Werbeaussage eines Anbieters, Pressemitteilung, veraltete Information, Schluss aus einer Primärquelle oder kein Fund trotz gezielter Suche |
| 1 | `[Annahme]` | ohne Beleg, noch zu prüfen |

Ein Schluss aus einer Primärquelle ist ausnahmsweise Stufe 3, wenn er zwingend aus ihrem Wortlaut folgt. Dafür zitiert die Referenzdatei oder eine von ihr verlinkte Datei den Wortlaut, legt die Ableitung dar und nennt widersprechende Aussagen. Ein nur plausibler Schluss bleibt Stufe 2. Aussagen über eine Lösung ohne Referenzdatei sind `[Annahme]`.

Jede Referenzdatei begründet im Abschnitt `Evidenzstufen der markierten Stellen` jede markierte Aussage und sagt, wie sie sich prüfen lässt.

## Einrichtung

Siehe [DEVELOPING.md](DEVELOPING.md) für die Formatprüfung, Git-Hooks und die Tests des Prüfskripts.

## Sicherheit

Sicherheitslücken meldest du bitte nicht über GitHub-Issues, sondern wie in [SECURITY.md](SECURITY.md) beschrieben.

---

<a id="english"></a>

# d-box Morphological Box

The main element of this repository is a morphological box for structured decision-making about the d-box, a planned central, bidirectional mailbox (Verwaltungspostfach) for the German public administration and part of the Deutschland-Stack.

## Main artifact

[morph_box.csv](morph_box.csv) is the morphological box. Each row is a decision dimension (`Dimension`) with its options (`Ausprägung`). The file can be imported into and exported from Miro.

## Related artifacts

These files build on or support the morphological box:

- [existing_solutions.csv](existing_solutions.csv): compares existing German and international solutions against the dimensions of the morphological box, one column per solution.
- [vergleich_betrieb/](vergleich_betrieb): compares three operating models (a single state operator, a state-run federated network, an open network of operators) in a compact and a detailed table, plus an assessment of Article 91c of the Basic Law (GG).
- [vertraulichkeit/](vertraulichkeit): compares confidentiality levels from transport encryption to end-to-end encryption to the device: who can read which content and metadata, functional scope, effort and ZaPuK status. Also includes a short version and cross-cutting topics such as key backup.
- [matrix_betrieb_vertraulichkeit/](matrix_betrieb_vertraulichkeit): combines the three operating models with the three confidentiality levels of the short version in a 3×3 matrix, detailed as a Markdown table and compact as CSV for slides.
- [zentrale_dienste.csv](zentrale_dienste.csv): lists central services (e.g. BundID) with their functions, the related dimension of the box, operator, limitations and sources.
- [abkuerzungen.csv](abkuerzungen.csv): explains the abbreviations used in `morph_box.csv` and `existing_solutions.csv` (columns `Abkürzung`, `Bedeutung`).
- [bewertungskriterien.md](bewertungskriterien.md): lists questions for assessing a chosen solution path. The criteria are not additional options.
- [e2ee-at-org-boundary/components/](e2ee-at-org-boundary/components): draft C4 architecture diagram of the components of a software solution for the d-box, in Mermaid.

## Sources

[sources/](sources) holds the evidence behind the morphological box and the comparison of existing solutions:

- One folder per researched solution (e.g. `BundID-ZBP/`, `ELSTER/`, `Digital-Post-Daenemark/`) with a condensed analysis and local copies of primary sources such as laws, specifications and official documentation.
- One `Referenzen-<Name>.md` file per solution, listing the main sources with short codes and mapping each dimension to its statement, sources and evidence level. The evidence levels are also marked in the CSV cells, see [Evidence levels](#evidence-levels).
- Copies of the ZaPuK target architecture, tag v1.1.1 (`ZaPuK/quellen/zapuk-v1.1.1/`) and of Neo, its Matrix-based reference implementation (`neo-solution-architecture-develop/`).

[sources.md](sources.md) is the navigation map for this folder. It describes each folder and file and what to use it for.

### Evidence levels

Every statement about a solution has an evidence level. The `Referenzen` files give it as a number in the column `Stufe`, the CSV cells as a marker.

| Level | Marker | Meaning |
|---|---|---|
| 3 | unmarked | checked in full text in a primary source |
| 2 | `[Indiz]` | secondary source, vendor claim, press release, outdated information, inference from a primary source, or no finding after a targeted search |
| 1 | `[Annahme]` | no evidence, still to be checked |

As an exception, an inference from a primary source is level 3 if it follows with logical necessity from the source's wording. The `Referenzen` file, or a file it links to, then quotes the wording, gives the derivation and names contradicting statements. A merely plausible inference stays level 2. Statements about a solution without a `Referenzen` file are `[Annahme]`.

In its section `Evidenzstufen der markierten Stellen`, each `Referenzen` file gives the reason for every marked statement and how to check it.

## Setup

See [DEVELOPING.md](DEVELOPING.md) for the format check, Git hooks and checker tests.

## Security

Please do not report security vulnerabilities through GitHub issues; follow [SECURITY.md](SECURITY.md) instead.
