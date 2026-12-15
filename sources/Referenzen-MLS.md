# MLS (Messaging Layer Security): Quellen

Nachweise zu MLS (RFC 9420, RFC 9750) als möglichem Verfahren für die Ende-zu-Ende-Verschlüsselung der d-box. MLS ist ein Protokoll und keine Postfachlösung. Es hat daher keine eigene Spalte in `existing_solutions.csv`. Relevant ist es als Zielschicht der Ende-zu-Ende-Verschlüsselung in ZaPuK (ADR-0012) und als möglicher Ersatz für Megolm in Neo. Unmarkierte Aussagen sind Stufe 3, `[Indiz]` ist Stufe 2, `[Annahme]` ist Stufe 1. `Fehlanzeige` heißt: in den Quellen gesucht, nicht gefunden.

Evidenzstufen (Spalte `Stufe`):

- **3 (Belegt / Primärquelle):** RFC-Text, Entwurfstext, BSI-Richtlinie, README oder Repo-Metadaten zum Abrufdatum, mit der lokalen Kopie geprüft.
- **2 (Sekundär / Indiz):** Herstellerangaben, Presse, Suchtreffer ohne Volltextprüfung, Rückschluss aus einer Primärquelle, Entwürfe als laufende Arbeit; `Fehlanzeige` bei gezielter Suche zählt als Indiz für eine negative Aussage.
- **1 (Annahme / Hypothese):** kein Beleg, nicht einmal ein Indiz; offen und zu prüfen.

Bei gemischten Zeilen steht zuerst die Stufe des belegten Teils, danach die Stufe des Teils, der in der Aussage mit `[Indiz]` oder `[Annahme]` markiert ist.

Stand: 2026-12-15. Die Recherche liegt in vier Analysedateien in `MLS/` (Einstieg: `MLS/MLS-Zusammenfassung.md`). Sie wurden von Sub-Agents erstellt und haben je eine eigene Tabelle `Hauptquellen` mit eigenen Kürzeln. Diese Datei konsolidiert die wichtigsten Kürzel und prüft die zentralen Aussagen gegen die lokalen Kopien in `MLS/quellen/` (Spalte `Lokal`). Kürzel, die hier nicht aufgeführt sind (Produktseiten, Presse, formale Papiere, Advisories, Signal- und Megolm-Spezifikation, EU-Regulierung), stehen nur in der jeweiligen Analysedatei: `protokoll-grundlagen.md`, `implementierungen-oekosystem.md`, `eignung-d-box.md`, `regulatorik-standardisierung.md`. Aussagen daraus tragen dort höchstens die dort genannte Stufe.

Abgleich mit der Analysedatei: Aussagen der Analysen, die am 2026-12-15 gegen die lokalen Kopien geprüft wurden, sind unten mit Stufe 3 geführt (Stichprobe, siehe Abschnitt `Prüfung der Analysen`). Die RFC-Texte wurden in den Analysen teils nur abschnittsweise gelesen.

## Hauptquellen

| Kürzel | Quelle | Stufe | Lokal |
|---|---|---|---|
| R9420 | RFC 9420, The Messaging Layer Security (MLS) Protocol, Juli 2023, Standards Track: <https://www.rfc-editor.org/rfc/rfc9420.txt> | 3 | `MLS/quellen/rfc/rfc9420.txt` |
| R9750 | RFC 9750, The Messaging Layer Security (MLS) Architecture, April 2025, Informational: <https://www.rfc-editor.org/rfc/rfc9750.txt> | 3 | `MLS/quellen/rfc/rfc9750.txt` |
| TR1 | BSI TR-02102-1, Cryptographic Mechanisms: Recommendations and Key Lengths, Version 2026-01 (Stand 23.01.2026), englische Fassung: <https://www.bsi.bund.de/SharedDocs/Downloads/EN/BSI/Publications/TechGuidelines/TG02102/BSI-TR-02102-1.pdf> | 3 | `MLS/quellen/bsi/BSI-TR-02102-1.pdf` |
| TR2 | BSI TR-02102-2, Use of Transport Layer Security (TLS), Version 2026-01: <https://www.bsi.bund.de/SharedDocs/Downloads/EN/BSI/Publications/TechGuidelines/TG02102/BSI-TR-02102-2.pdf> | 3 | `MLS/quellen/bsi/BSI-TR-02102-2.pdf` |
| DT-WG | IETF Datatracker, Dokumente der MLS-Arbeitsgruppe (in den Analysen auch DT-MLS, IETF-MLS): <https://datatracker.ietf.org/wg/mls/documents/> | 3 | `MLS/quellen/ietf-drafts/datatracker_mls-wg-documents.html` |
| DT-PQ | draft-ietf-mls-pq-ciphersuites-08, ML-KEM and Hybrid Cipher Suites for MLS, 2026-11-18 (in den Analysen auch IETF-PQ): <https://www.ietf.org/archive/id/draft-ietf-mls-pq-ciphersuites-08.txt>; Status laut WG-Liste | 3, Entwurfstext; Status und Verlauf in der WG-Liste | `MLS/quellen/ietf-drafts/draft-ietf-mls-pq-ciphersuites.txt` |
| DT-EXT | draft-ietf-mls-extensions-11, MLS Extensions, 2026-11-02: <https://www.ietf.org/archive/id/draft-ietf-mls-extensions-11.txt> | 3, Entwurfstext, nicht ausgewertet | `MLS/quellen/ietf-drafts/draft-ietf-mls-extensions.txt` |
| DT-MIMI-DOCS | IETF Datatracker, Dokumente der MIMI-Arbeitsgruppe (in den Analysen auch IETF-MIMI): <https://datatracker.ietf.org/wg/mimi/documents/> | 3 | `MLS/quellen/ietf-drafts/datatracker_mimi-wg-documents.html` |
| MIMI-PROTO | draft-ietf-mimi-protocol-07, MIMI using HTTPS and MLS (in den Analysen MIMI-Proto): <https://www.ietf.org/archive/id/draft-ietf-mimi-protocol-07.txt> | 3, Entwurfstext, nicht ausgewertet | `MLS/quellen/ietf-drafts/draft-ietf-mimi-protocol.txt` |
| MIMI-ARCH, MIMI-CONTENT, MIMI-POLICY | draft-ietf-mimi-arch-03, -content-10, -room-policy-04: <https://www.ietf.org/archive/id/draft-ietf-mimi-arch-03.txt> usw. | 3, Entwurfstexte, nicht ausgewertet | `MLS/quellen/ietf-drafts/draft-ietf-mimi-arch.txt`, `-content.txt`, `-room-policy.txt` |
| GH-OMLS-R | README OpenMLS: <https://github.com/openmls/openmls> | 3 | `MLS/quellen/repos/openmls_README.md` |
| GH-MLSRS-R | README mls-rs (AWS Labs): <https://github.com/awslabs/mls-rs> | 3 | `MLS/quellen/repos/mls-rs_README.md` |
| GH-MLSPP-R | README mlspp (Cisco): <https://github.com/cisco/mlspp> | 3 | `MLS/quellen/repos/mlspp_README.md` |
| GH-CC-R | README Wire CoreCrypto: <https://github.com/wireapp/core-crypto> | 3 | `MLS/quellen/repos/core-crypto_README.md` |
| ADR-0012 | ZaPuK ADR-0012 Ende-zu-Ende-Verschlüsselungsschicht (v1.1.1) | 3 | `ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-0012-Ende-zu-Ende-Verschlüsselungsschicht.md` |
| ADR-1101 | ZaPuK ADR-1101 Mehrbenutzer-Kommunikation, Festlegung E2EE-Endpunkte | 3 | `ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1101-Mehrbenutzer-Kommunikation-Festlegung-E2EE-Endpunkte.md` |
| ADR-1147 | ZaPuK ADR-1147 Schlüsselwiederherstellung | 3 | `ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1147-Schluesselwiederherstellung.md` |
| NEO-UMS | Neo: Umsetzung der ZaPuK-ADRs im Zeitverlauf (Megolm statt MLS) | 3, Git-Auswertung mit Stichproben | `ZaPuK/Neo-ADR-Umsetzung.md` |
| ARM | Referenzen Arminius (MLS-Pläne der BWI, Segimer) | 2, Herstellerankündigung | `Referenzen-Arminius.md` |

Nicht lokal abgelegt, aber in den Analysen genutzt: GitHub-API-Daten und Advisories der Bibliotheken (Release- und Pushdaten, GHSA-Liste), BSI-Webseiten (Übersicht TR-02102, Anforderungsprofil BSI-CI-RP-0024, FAQ), EU-Quellen, Presse und Herstellerseiten; siehe `MLS/quellen/*/_index.md`, Abschnitte `Nicht abrufbar / nicht gespeichert`.

## Nachweise je Dimension

MLS betrifft nur die Verschlüsselungsschicht. Dimensionen ohne Bezug sind nicht aufgeführt. Die Aussagen sind Eigenschaften des Protokolls bzw. Bewertungen aus `eignung-d-box.md` (dort eigene Einschätzung); keine Aussage ist eine Eigenschaft einer Lösung in `existing_solutions.csv`.

| Dimension | Aussage | Quellen | Stufe |
|---|---|---|---|
| Ü2 Vertraulichkeit | MLS ist Gruppenschlüsselvereinbarung mit Forward Secrecy und Post-Compromise Security, asynchron, für Gruppen von zwei bis zu tausenden Mitgliedern; Forward Secrecy durch Löschen alter Schlüssel, PCS durch regelmäßige Aktualisierung der Leaf-Schlüssel; kein Anspruch auf Abstreitbarkeit (Deniability) | R9420 (Abstract, 3.2, 16.6); R9750 (8.2.3); Analyse `protokoll-grundlagen.md` Abschnitt 2 | 3 |
| Ü2 | Anwendungsnachrichten müssen als `PrivateMessage` (verschlüsselt und signiert) gesendet werden; Handshake-Nachrichten dürfen als `PublicMessage` laufen und zeigen dann Gruppenstruktur und Credentials | R9420 (6.2, 6.3, 16.4); R9750 (8.1.2) | 3 |
| Ü2 | Rollen: Der Authentication Service (AS) bindet Identitäten an Signaturschlüssel und wird als vertraut angenommen; der Delivery Service (DS) verwaltet KeyPackages und leitet Nachrichten weiter, gilt als „largely untrusted“ und kann Nachrichten nicht fälschen oder den Gruppenschlüssel gewinnen, aber verzögern, verwerfen oder blockieren | R9420 (3, 16.9, 16.10); R9750 (4, 5, 8.4) | 3 |
| Ü2, I1 | Fällt der AS mit dem DS beim Betreiber zusammen, ist „Betreiber ohne Klartextzugriff“ nicht mehr kryptografisch durch das Protokoll garantiert [Indiz]; Schluss aus der AS-Rolle (kann Credentials für beliebige Identitäten ausstellen) | R9750 (4, 8.4.3); R9420 (16.10); Analyse `eignung-d-box.md` 3.8 | 3, Schluss auf die d-box: 2 |
| Ü2 | Metadaten sichtbar für DS und Beobachter: KeyPackages, GroupInfo, `group_id`, Epoche, Nachrichtentyp, Nachrichtenhäufigkeit; MLS verhindert keine Korrelation über IP-Adressen und Push-Dienste | R9420 (16.4); R9750 (8.1, 8.4.1.1) | 3 |
| Ü2 | Erstzustellung: Eine Gruppe lässt sich nur an Personen hinzufügen, deren KeyPackage beim DS liegt; für eine Bürger:in ohne hinterlegtes KeyPackage ist die verschlüsselte Erstnachricht ungelöst (Bezug Bekanntgabe, Fristen) | R9750 (5.1); Analyse `eignung-d-box.md` 3.1 (eigene Einschätzung) | 3, Folgerung für die d-box: 2 |
| Ü2, I4 | Mehrgeräte: Jedes Gerät ist ein eigener MLS-Client und erhält keine Historie; MLS unterstützt keine Wiederherstellung der Historie, Lösungen außerhalb von MLS können FS und PCS abschwächen | R9750 (6.7) | 3 |
| Ü2, I4 | Zustandsverlust: Ein Client tritt als neues Mitglied erneut bei und entfernt den alten Zustand, optional mit Nachweis früherer Mitgliedschaft per PSK; während des Verlustfensters gesendete Nachrichten bleiben unlesbar. Ein Key-Backup-Verfahren wie bei Matrix gibt es in den RFCs nicht (Fehlanzeige) | R9750 (6.6); R9420 (Fehlanzeige) | 3, Fehlanzeige: 2 |
| Ü2 | Zugriffskontrolle (wer hinzufügen oder entfernen darf) ist nicht Teil von MLS, sondern Richtlinie von Anwendung bzw. AS/DS | R9750 (3.5, 6.4); R9420 (16.11) | 3 |
| Ü2, I4 | Passung zur d-box: Endet die Verschlüsselung an der Organisationsgrenze, besteht die Gruppe je Vorgang aus Bürger:in und einem Gateway-Client der Organisation; Vertretung und Sachbearbeiterwechsel liegen dann außerhalb von MLS. Eigene Einschätzung, Skalierung bei sehr vielen Gruppen im Gateway nicht belegt [Annahme] | Analyse `eignung-d-box.md` 3.2, 3.5; ADR-1101 | 3 (ADR), Bewertung: 1 |
| Ü2 | ZaPuK nennt MLS als Zielschicht, übergangsweise Olm/Megolm; MLS sei für zentralisierte Systeme entworfen und in dezentralen nicht trivial einsetzbar | ADR-0012 | 3 |
| Ü2 | MLS-Pläne der BWI-Linie (Segimer, VS-NfD-Ziel) sind Herstellerankündigung; kein Release geprüft [Indiz] | ARM | 2 |
| Ü2, I1 | BSI: MLS 1.0 steht in TR-02102-1 (Anhang C.2, seit Version 2024-01); empfohlen sind genau drei Suites: `MLS_128_DHKEMP256_AES128GCM_SHA256_P256` (0x0002), `MLS_256_DHKEMP384_AES256GCM_SHA384_P384` (0x0007), `MLS_256_DHKEMP521_AES256GCM_SHA512_P521` (0x0005) | TR1 (Anhang C.2, Tabelle C.1, Änderungshistorie); R9420 (17.1) | 3 |
| Ü2 | Die Pflicht-Suite aus RFC 9420 (0x0001, X25519/AES-128-GCM/Ed25519) steht nicht in der BSI-Liste; X25519, Ed25519 und ChaCha20 kommen in TR-02102-1 und -2 nicht vor (Volltextsuche). Die TR hält fest, dass nicht aufgeführte Verfahren nicht zwangsläufig als unsicher gelten | TR1; TR2; R9420 (17.1) | 3, Schluss aus fehlendem Treffer: 2 |
| Ü2, Ü3 | PQ-Fristen des BSI: klassische Schlüsselvereinbarung allein nur bis Ende 2031 empfohlen (bei sehr hohem Schutzbedarf Umstieg bis Ende 2030), klassische Signaturen bis Ende 2035; die drei MLS-Suites sind rein klassisch, in der TR ist keine MLS-PQ-Suite aufgeführt | TR1 (2.1, Anhang C.2) | 3 |
| Ü2 | PQ-Suites für MLS (`draft-ietf-mls-pq-ciphersuites-08`): elf Suites (Hybrid mit ML-KEM-768 und X25519 oder P-256, ML-KEM-1024 mit P-384, rein ML-KEM, ML-DSA-Signaturen); in der WG-Liste „IESG Evaluation: Defer“, kein RFC; Suite-Nummern können sich bis zur Veröffentlichung ändern | DT-PQ; DT-WG | 3 |
| Ü2 | Eine RFC-Veröffentlichung der PQ-Suites vor Mitte 2027 ist unsicher [Indiz]; Schluss aus Statusstand | DT-WG; Analyse `regulatorik-standardisierung.md` Abschnitt 4 | 2 |
| Ü2, Ü3 | Eine BSI-Zulassung (VS-NfD) für MLS als Protokoll gibt es nicht; Zulassung betrifft konkrete Produkte [Indiz]; weitere BSI-Aussagen zu MLS: Fehlanzeige nach gezielter Suche | Analyse `regulatorik-standardisierung.md` 1.4, 1.5 (BSI-Webseiten, nicht lokal) | 2 |
| Ü5, Ü7 | Föderation: MLS verlangt je Gruppe eine einheitliche Ordnung der Handshake-Nachrichten; zwischen Betreibern fehlt dafür ein Standardverfahren. Die MIMI-Entwürfe (Protokoll -07, Architektur -03, Content -10, Room Policy -04) sind WG-Entwürfe, kein RFC; deren Inhalt wurde nicht ausgewertet | R9750 (5.2); DT-MIMI-DOCS; Analyse `eignung-d-box.md` 3.10 | 3 (Ordnung, Status), Eignung für Verbund: 1 |
| Ü7 | Austauschstandard Matrix mit MLS ist in ZaPuK vorgesehen, Matrix-MLS ist experimentell, kein Release gefunden [Indiz] | ADR-0012; Analyse `implementierungen-oekosystem.md` (Reifegrad, Suche) | 3 (ADR), Matrix-MLS: 2 |
| P5 Clients | Bibliotheken: OpenMLS (Rust, Suites 0x0001, 0x0002, 0x0003, Feature `js` für WASM), mls-rs (Rust, Apache-2.0 oder MIT, mehrere Provider, WASM, „has not yet received a full security audit by a 3rd party“), mlspp (C++, README nennt MLS noch als Entwurf), Wire CoreCrypto (Rust, Bindings für Kotlin, Swift, WASM) | GH-OMLS-R; GH-MLSRS-R; GH-MLSPP-R; GH-CC-R | 3 |
| P5, I1 | Reife der Bibliotheken: OpenMLS und mls-rs mit Vorbehalt produktionsreif; Advisories zu OpenMLS, Drittaudit nur für OpenMLS und nur nach Projektangabe [Indiz]; Release- und Advisory-Daten stammen aus API-Abrufen und sind nicht lokal abgelegt | Analyse `implementierungen-oekosystem.md` (GH-OMLS, GH-OMLS-ADV, OMLS-AUDIT) | 2 |
| I1 | Lizenz CoreCrypto GPL-3.0 (Copyleft); im README nicht genannt, nur Verweis auf LICENSE [Indiz] | Analyse `implementierungen-oekosystem.md` (GH-CC); GH-CC-R | 2 |

## Bezug zu Neo und ZaPuK

| Punkt | Aussage | Quellen | Stufe |
|---|---|---|---|
| ADR-0012 | MLS ist Zielschicht der Ende-zu-Ende-Verschlüsselung, übergangsweise Olm/Megolm; ZaPuK fordert Perfect Forward Secrecy, Post-Compromise Security, Plausible Deniability, Krypto-Agilität und kein Brechen durch Betreiber oder Dritte | ADR-0012 (SIC_VER_ÜBE_029, -031, -032 laut Analyse) | 3 |
| Megolm in Neo | Neo nutzt Olm/Megolm statt MLS (matrix-rust-sdk, `m.megolm.v1.aes-sha2`), Abweichung von ADR-0012; Wechsel später machbar, wenn das SDK die Verschlüsselung kapselt [Annahme] | NEO-UMS (Zeilen 2025-11-05 und 2026-05-26); Analyse `eignung-d-box.md` Abschnitt 4 | 3, Wechselaufwand: 1 |
| ADR-1147 | Key Backup mit Wiederherstellungsschlüssel (Option A) und Re-Authentisierung (Option B, nachrangig) sind mit dem Wechsel auf MLS neu zu bewerten; MLS bringt kein Äquivalent zum Matrix-Key-Backup | ADR-1147; R9750 (6.6, 6.7); Analyse `eignung-d-box.md` 3.4 | 3 |
| ADR-1101 | Option C (technischer Nutzer mit Klartextzugriff an der Organisationsgrenze) entspricht dem Gateway-Modell der Variante 2 | ADR-1101; Analyse `eignung-d-box.md` 3.2 | 3 |
| Empfehlung der Analyse | MLS als Zielschicht hinter einer austauschbaren SDK-Schnittstelle kapseln, Megolm als Übergang; zuerst AS-Betrieb, Erstzustellung und Recovery klären, dann Machbarkeitstest | Analyse `eignung-d-box.md` (Empfehlung); eigene Einschätzung | 1 |

## Prüfung der Analysen

Stichprobe am 2026-12-15 gegen die lokalen Kopien in `MLS/quellen/`. Bestätigt: die drei BSI-Suites samt Suite-Nummern (TR1 Anhang C.2, R9420 17.1); Fristen 2031 und 2035 (TR1 2.1); Fehlanzeige X25519, Ed25519, EdDSA und ChaCha20 in TR1 und TR2; Pflicht-Suite 0x0001 (R9420 17.1); AS „trusted“ und DS „largely untrusted“ (R9420 Abschnitt 3); Gruppengrößen (R9420 Abstract „two to thousands“, R9750 2.1 „hundreds of thousands“, 6 „tens of thousands“); Multi-Device (R9750 6.7), Zustandsverlust (R9750 6.6); Lizenz und Audit-Hinweis von mls-rs und die Suites von OpenMLS (READMEs); Status und Suites von `draft-ietf-mls-pq-ciphersuites-08` (Entwurfstext, WG-Liste).

Korrekturen an den Analysen:

- `protokoll-grundlagen.md`, Abschnitt 4, Tabelle AS/DS: Der Beleg für „AS vertraut“ lautete `5.3.1 [R9420]`; 5.3.1 ist „Credential Validation“. Die Aussage steht in Abschnitt 3 von RFC 9420. Korrigiert zu `3 [R9420]`.
- `implementierungen-oekosystem.md`, Tabelle Bibliotheken: Lizenz mls-rs „Apache-2.0“ ergänzt zu „Apache-2.0 oder MIT“ (README).
- `regulatorik-standardisierung.md`, Abschnitt 4: Die Werte `0x647a`, `0x0050`, `0x0051` sind HPKE-KEM-IDs, keine Suite-Nummern; die Suite-Nummern (0x0010 bis 0x0017, 0x0020 bis 0x0022) stehen jetzt dabei, wie in `implementierungen-oekosystem.md`.

Nicht geprüft: Aussagen zu Advisories, Audits, Produkten, EU-Regulierung, formalen Papieren, Signal und Megolm (siehe Analysedateien).

## Evidenzstufen der markierten Stellen

MLS hat keine Spalte und keine Einträge in `existing_solutions.csv` oder `morph_box.csv`; es gibt daher keine markierten CSV-Stellen. Die markierten Aussagen dieser Datei, Stand 2026-12-15:

| Datei, Dimension | Aussage | Stufe | Begründung | Prüfweg |
|---|---|---|---|---|
| diese Datei, Ü2, I1 | Klartextausschluss nicht mehr garantiert, wenn AS und DS beim Betreiber liegen | 2 | Schluss aus der AS-Rolle in RFC 9750 | mit BSI und Kryptografen klären; Entwurf eines AS-Betriebsmodells |
| diese Datei, Ü2 | Erstzustellung an Bürger:innen ohne KeyPackage | 2 | Folgerung aus R9750 5.1 für die d-box | Machbarkeitstest; Konzept für Last-Resort-KeyPackages (DT-EXT) prüfen |
| diese Datei, Ü2, I4 | Gateway-Modell, Skalierung bei vielen Gruppen | 1 | eigene Einschätzung | Last im Machbarkeitstest messen |
| diese Datei, Ü2 | Segimer und VS-NfD-Ziel der BWI | 2 | Herstellerankündigung (ARM) | Segimer-Repo nach Veröffentlichung prüfen |
| diese Datei, Ü2 | X25519, Ed25519, ChaCha20 nicht in der TR | 2 | Schluss aus fehlendem Volltexttreffer | BSI anfragen, ob die Suites bewusst fehlen |
| diese Datei, Ü2 | RFC-Veröffentlichung der PQ-Suites vor Mitte 2027 unsicher | 2 | Schluss aus Status „IESG Evaluation: Defer“ | Datatracker-Status verfolgen |
| diese Datei, Ü2, Ü3 | keine BSI-Zulassung für MLS-Produkte gefunden | 2 | Fehlanzeige bei gezielter Suche; BSI-Webseiten nicht lokal abgelegt | BSI-Zulassungsliste und BSI-CI-RP-0024 im PDF prüfen |
| diese Datei, Ü5, Ü7 | Eignung von MIMI für einen Verbund | 1 | Entwürfe nicht ausgewertet | `draft-ietf-mimi-protocol`, `-arch`, `-room-policy` lesen |
| diese Datei, Ü7 | Matrix-MLS experimentell, kein Release | 2 | Suchtreffer in `implementierungen-oekosystem.md` | Matrix-Spec-Proposals und Repos prüfen |
| diese Datei, P5, I1 | Reife der Bibliotheken, Audits, Advisories | 2 | API-Abrufe und Sekundärtexte, nicht lokal abgelegt | GitHub-Advisories und Auditbericht (SRLabs) abrufen |
| diese Datei, I1 | CoreCrypto GPL-3.0 | 2 | Angabe aus Repo-Metadaten, README nennt nur LICENSE | LICENSE-Datei im Repo lesen |
| Bezug Neo, Megolm | späterer Wechsel von Megolm auf MLS machbar | 1 | eigene Einschätzung | im Machbarkeitstest mit dem Client SDK prüfen |
| Bezug Neo, Empfehlung | Empfehlung der Analyse | 1 | eigene Einschätzung, fachlich nicht abgestimmt | mit Architekturteam und BSI klären |
