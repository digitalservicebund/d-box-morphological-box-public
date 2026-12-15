# E2EE bis Organisationsgrenze und Endgerät

Dieser Ordner untersucht zwei Varianten für die d-box. Sie stammen aus dem Kreuzprodukt der Vertraulichkeitsstufen ([vertraulichkeit/vertraulichkeit_kurzfassung.csv](../vertraulichkeit/vertraulichkeit_kurzfassung.csv)) und der Betriebsmodelle ([vergleich_betrieb/kompakt.csv](../vergleich_betrieb/kompakt.csv)).

## Ziel

Wir wollen klären, ob und wie sich Ende-zu-Ende-Verschlüsselung bis zur Organisationsgrenze mit einem staatlichen Betrieb verbinden lässt. Wir vergleichen einen einzelnen Betreiber mit einem Verbund mehrerer Betreiber.

## Gemeinsame Annahme: Wo die Verschlüsselung endet

In beiden Varianten endet die Ende-zu-Ende-Verschlüsselung an verschiedenen Stellen, je nachdem, wer kommuniziert:

| Seite | Ende der Verschlüsselung | Stufe in der Kurzfassung |
|---|---|---|
| Organisation / Behörde | an der Organisationsgrenze, intern verteilt die Organisation mit ihrer eigenen Software über ihr eigenes Protokoll | Ende-zu-Ende bis Organisationsgrenze |
| Bürger:in | auf dem Endgerät der Bürger:in | Ende-zu-Ende bis Endgerät |

Der Betreiber des Postfach-Backends hat in beiden Varianten keinen Zugriff auf Inhalte im Klartext.

## Varianten

| | Betriebsmodell | Verschlüsselung |
|---|---|---|
| **Variante 1** | Ein staatlicher Betreiber | E2EE bis Organisationsgrenze bzw. Endgerät der Bürger:in |
| **Variante 2** | Staatlich-föderierter Verbund (mehrere verbundene staatliche Betreiber) | E2EE bis Organisationsgrenze bzw. Endgerät der Bürger:in |

Die beiden Varianten unterscheiden sich nur im Betriebsmodell.

## Architekturdiagramme

[components/container.md](components/container.md) zeigt die Container der d-box (C4 Ebene 2) in drei Diagrammen:

1. **Überblick:** Clients, d-box Service (Web-App, API, Backend) und d-box Client SDK
2. **Einbindung des Client SDK:** Überblick plus die Einbindung des SDK im Code der Clients (hellgrüne Pfeile)
3. **Wahlweise Nutzung der Web-App:** Überblick plus die Nutzung der Web-App durch Mitarbeiter:innen und Sachbearbeiter:innen (hellblaue Pfeile)

## Recherche zu MLS

[sources/MLS/MLS-Zusammenfassung.md](../sources/MLS/MLS-Zusammenfassung.md) bündelt die Recherche zum Verschlüsselungsverfahren MLS (Messaging Layer Security, RFC 9420) mit Protokollgrundlagen, Implementierungen, BSI-Einordnung und einer Bewertung der Eignung für die d-box.
