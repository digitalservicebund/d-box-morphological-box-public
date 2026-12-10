# Komponenten der d-box

In diesem Ordner entsteht ein Architekturdiagramm der Komponenten einer Softwarelösung für die d-box, nach dem [C4-Modell](https://c4model.com/) (Context, Container, Component, Code).

## Format

Die Diagramme werden als [Mermaid](https://mermaid.js.org/syntax/c4.html) in Markdown-Dateien gepflegt, eine Datei je C4-Ebene:

- [kontext.md](kontext.md): System Context (Ebene 1)
- [container.md](container.md): Container (Ebene 2), noch mit Elementen der Komponentenebene

Weitere Dateien:

- [betriebsmodelle.md](betriebsmodelle.md): Schnitt der Postfach-Backends im Vergleich, je Teilnehmendengruppe (ZaPuK, Neo), je Verwaltungsbereich und zentral
- [Komponentenuebersicht.md](Komponentenuebersicht.md): Komponenten der Zielarchitektur mit ADRs und wiederverwendbaren Lösungen
- [mvp-kfz-steuer.md](mvp-kfz-steuer.md): MVP-Scope für den Anwendungsfall Kfz-Steuerbescheid

Mermaid ist textbasiert, versionierbar und wird von GitHub, GitLab, VS Code und Miro (Mermaid-Import) direkt dargestellt. Die C4-Syntax von Mermaid ist als experimentell gekennzeichnet; das Layout lässt sich nur begrenzt steuern (`UpdateLayoutConfig`, Reihenfolge der Elemente). Zum Ausprobieren eignet sich der Mermaid Live Editor <https://mermaid.live>.

Vor jedem Push und in der Pipeline prüft `tools/check_mermaid/check_mermaid.sh` die Diagramme (bekannte C4-Makros, Syntax der Argumente, geschlossene Boundaries, eindeutige Aliase, Beziehungen nur zwischen definierten Aliasen). Details in [DEVELOPING.md](../../DEVELOPING.md#mermaid-diagrams).

## Bezug zum morphologischen Kasten

Komponenten und Beziehungen sollen sich auf Dimensionen in [morph_box.csv](../../morph_box.csv) beziehen (z. B. `B1 Anbindung von Fachverfahren`, `P2 Authentifizierung`). Das Kürzel der Dimension steht in der Technologie-Angabe der Beziehung oder in der Beschreibung des Elements. Wo eine Komponente von einer noch offenen Entscheidung abhängt, wird das vermerkt, statt eine Ausprägung stillschweigend festzulegen.

## Stand

Erster Entwurf der Kontext- und Containerebene. Die Komponentenebene folgt.
