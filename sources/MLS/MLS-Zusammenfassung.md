# MLS (Messaging Layer Security): Zusammenfassung für die d-box

Dieser Ordner bündelt die Recherche zu MLS (RFC 9420, RFC 9750) als mögliches Verfahren für die Ende-zu-Ende-Verschlüsselung der d-box (siehe [README der Varianten](../../e2ee-at-org-boundary/README.md)). Stand der Recherche: 2026-12-15. Die Quellen mit Evidenzstufen je Dimension stehen in [../Referenzen-MLS.md](../Referenzen-MLS.md), die lokalen Kopien der Primärquellen (RFCs, BSI TR-02102, IETF-Entwürfe, README der Bibliotheken) in [quellen/](quellen/) mit je einer `_index.md` (URL, Abrufdatum, SHA-256).

## Dokumente

| Datei | Inhalt |
|---|---|
| [protokoll-grundlagen.md](protokoll-grundlagen.md) | Standards, Sicherheitseigenschaften, Bausteine (TreeKEM, Epochen), Authentication Service und Delivery Service, Metadaten, Grenzen, Vergleich mit Signal, Megolm und PGP/S/MIME |
| [implementierungen-oekosystem.md](implementierungen-oekosystem.md) | Bibliotheken (OpenMLS, mls-rs, mlspp, CoreCrypto), Produkte, Audits und Advisories, Post-Quanten-Suites, MIMI, Reifegrad |
| [eignung-d-box.md](eignung-d-box.md) | Bewertung von MLS anhand der Anforderungen dieses Repos, Stärken, Risiken, offene Fragen, Empfehlung |
| [regulatorik-standardisierung.md](regulatorik-standardisierung.md) | BSI TR-02102, Cipher Suites und BSI-Konformität, Post-Quanten-Fristen, IETF-Status, EU-Regulierung, formale Analysen |

## Kernergebnisse

- **Standard:** RFC 9420 (Protokoll) und RFC 9750 (Architektur) sind veröffentlicht. Post-Quanten-Suites (`draft-ietf-mls-pq-ciphersuites`) und MIMI-Interoperabilität sind noch Entwürfe.
- **Passung zur d-box:** MLS passt zu Variante 1 (ein Betreiber) und Variante 2 (Verbund), wenn die Gruppe klein bleibt: Bürger:in plus ein Gateway-Client der Organisation. Vertretung und Sachbearbeiterwechsel liegen dann außerhalb von MLS. Für den Verbund ist die Föderation offen, MLS ist laut ZaPuK ADR-0012 für zentralisierte Systeme entworfen.
- **Kritischster Punkt:** Wer den Authentication Service betreibt. Fällt er mit dem Delivery Service beim Betreiber zusammen, ist „Betreiber ohne Klartextzugriff“ nicht mehr kryptografisch garantiert.
- **Erstzustellung:** Ohne hinterlegtes KeyPackage kann eine Bürger:in keine verschlüsselte Erstnachricht erhalten. Das berührt Bekanntgabe und Fristen.
- **Recovery:** MLS bietet keine Historienwiederherstellung. Das ist die größte Lücke bei Geräteverlust.
- **BSI:** TR-02102-1 führt MLS 1.0 und empfiehlt drei Suites (P-256, P-384, P-521 mit AES-GCM). Die Pflicht-Suite aus RFC 9420 mit X25519 und Ed25519 steht nicht auf der Liste. Die empfohlenen Suites sind rein klassisch, das BSI verlangt Hybridverfahren nach den Fristen 2031 (Schlüsselvereinbarung) und 2035 (Signaturen).
- **Reife:** OpenMLS und mls-rs sind mit Vorbehalt produktionsreif. Es gibt Advisories für OpenMLS, Drittaudits sind nur teilweise belegt.
- **Empfehlung:** MLS als Zielschicht hinter einer austauschbaren SDK-Schnittstelle kapseln, mit Megolm als Übergang. Zuerst Betrieb des Authentication Service, Erstzustellung und Recovery klären, dann einen kleinen Machbarkeitstest (Browser-Client plus Gateway) durchführen.

## Belegstufen und Grenzen

Die Dateien kennzeichnen Aussagen mit den Stufen des Repos: ohne Marker Primärquelle geprüft, `[Indiz]` Sekundärquelle oder Schlussfolgerung, `[Annahme]` ohne Beleg. Die Dateien wurden von Sub-Agents erstellt. Die RFCs wurden teils nur abschnittsweise gelesen, einige Quellen (OpenMLS-Auditbericht, formale Papiere, GSMA-Spec, BSI-CI-RP-0024) nicht im Volltext. Die Details stehen jeweils in den Dateien.
