# MLS: Regulatorik und Standardisierung (Stand 2026-12-15)

Frage: Wie einsetzbar ist MLS (Messaging Layer Security, RFC 9420) im deutschen und europäischen Behördenumfeld, insbesondere für die d-box? Belegstufe: ohne Marker = Primärquelle im Volltext geprüft; `[Indiz]` = Sekundärquelle, Herstellerangabe, Schlussfolgerung oder kein Fund nach gezielter Suche; `[Annahme]` = ohne Beleg. Quellenkürzel siehe `Hauptquellen`.

## Kurzfazit

- Das BSI führt MLS 1.0 ausdrücklich in TR-02102-1 (Anhang C.2) und empfiehlt dort drei von sieben RFC-9420-Cipher-Suites, ausschließlich mit NIST-P-Kurven [TR1, RFC9420]. MLS hat damit eine BSI-Grundlage, die bei vielen anderen E2EE-Protokollen fehlt.
- Die in RFC 9420 vorgeschriebene Pflicht-Suite (X25519/AES-128-GCM/Ed25519) steht nicht auf der BSI-Liste [TR1, RFC9420]. Für eine TR-konforme Umsetzung muss eine P-256-, P-384- oder P-521-Suite gewählt werden.
- Reines klassisches MLS ist nach BSI nur bis Ende 2031 empfohlen (Schlüsselvereinbarung), danach nur hybrid mit ML-KEM [TR1]. Die IETF-PQ-Suites für MLS sind noch nicht als RFC veröffentlicht [IETF-MLS].
- Eine BSI-Zulassung (VS-NfD) für MLS als solches gibt es nicht; Zulassung betrifft konkrete Produkte [BSI-RP24, BSI-FAQ].

## 1 BSI

### 1.1 TR-02102-1 (Version 2026-01, Stand 23.01.2026)

- MLS wurde mit Version 2024-01 aufgenommen (Änderungshistorie: "inclusion of the MLS protocol") [TR1].
- Anhang C.2 beschreibt MLS (TreeKEM, Forward Secrecy, Post-Compromise Security) und empfiehlt für MLS 1.0 genau diese Suites [TR1]:
  - `MLS_128_DHKEMP256_AES128GCM_SHA256_P256` (RFC 9420 Wert 0x0002)
  - `MLS_256_DHKEMP384_AES256GCM_SHA384_P384` (0x0007)
  - `MLS_256_DHKEMP521_AES256GCM_SHA512_P521` (0x0005)
- Nicht empfohlen bzw. nicht aufgeführt: 0x0001 (X25519/AES-GCM/Ed25519, Pflicht-Suite nach RFC 9420), 0x0003 (X25519/ChaCha20-Poly1305/Ed25519) sowie die X448/Ed448-Suites 0x0004 und 0x0006 [TR1, RFC9420].
- Wichtiger Vorbehalt der TR selbst: Nicht aufgeführte Verfahren gelten nicht zwangsläufig als unsicher [TR1, Abschnitt 1]. "Nicht empfohlen" ist daher keine BSI-Aussage "unsicher".

### 1.2 Kryptografische Kurzbewertung der RFC-9420-Primitive gegen TR-02102

| Primitiv | BSI-Stand (TR-02102-1 2026-01) | Beleg |
|---|---|---|
| AES-128/256-GCM | AES-GCM als Betriebsmodus empfohlen | [TR1, Abschnitt 3] |
| ChaCha20-Poly1305 | kein Treffer in TR-02102-1 und -2 (Volltextsuche) | [TR1, TR2] `[Indiz]` (Schluss aus fehlendem Treffer) |
| SHA-256, SHA-384, SHA-512 | empfohlen | [TR1, Abschnitt 4] |
| ECDH/ECDSA über P-256, P-384, P-521 | in TLS-Teil (TR-02102-2) empfohlen (secp256r1/384r1/521r1, bis 2031); in MLS-Suites empfohlen | [TR2, TR1] |
| Curve25519/X25519, Ed25519 (EdDSA), X448/Ed448 | kein Treffer in TR-02102-1 und -2; Signaturliste nennt ECDSA, ECKDSA, ECGDSA, RSA, DSA, aber kein EdDSA | [TR1 Tab. 5.3, TR2] `[Indiz]` (Schluss aus fehlendem Treffer) |
| Brainpool-Kurven | in Tabelle B.3 als EC-Systemparameter empfohlen | [TR1] |

- Zu Curve25519: BSI-Webseite nennt für TLS 1.3 die Hybridgruppe X25519MLKEM768 ausdrücklich als zulässig, empfiehlt aber primär SecP256r1MLKEM768 und SecP384r1MLKEM1024 [BSI-TR-Seite]. Das ist Hinweis auf Duldung, keine Aufnahme von X25519 in die Liste klassischer Gruppen.
- Beobachtung: Tabelle B.3 (EC-Systemparameter) listet im Volltext nur Brainpool-Kurven, während Anhang C.2 NIST-P-Suites empfiehlt [TR1]. Der Widerspruch bleibt in der TR unaufgelöst; NIST-P-Kurven sind in TR-02102-2 als TLS-Gruppen aufgeführt [TR2]. `[Indiz]` Für die d-box heißt das: P-Kurven-Suites sind durch C.2 gedeckt; eine Suite mit Brainpool gibt es in MLS nicht [RFC9420].
- Sicherheitsniveau: TR fordert seit 2023-01 mindestens 120 Bit [TR1, Änderungshistorie]. Eine 128-Bit-Suite (P-256/AES-128) liegt darüber und ist als Empfehlung gelistet [TR1].

### 1.3 Post-Quanten-Vorgaben des BSI

- Klassische Schlüsselvereinbarung allein nur bis Ende 2031 empfohlen; bei sehr hohem Schutzbedarf Umstieg bis Ende 2030; Begründung "Store Now, Decrypt Later" [TR1, Abschnitt 2.1].
- Klassische Signaturen nur bis Ende 2035 empfohlen, danach hybrid [TR1, Abschnitt 2.1].
- Empfohlen sind ML-KEM-768 und ML-KEM-1024 (Tab. 2.7) in hybrider Form; Kombinierer CatKDF und KeyCombine (Tab. 2.1) [TR1].
- Version 2026-01 führt "discontinuation of the sole use of classic asymmetric mechanisms" ein [TR1].
- Classic McEliece: BSI rät 2026 für Neuentwicklungen ab; Parameter der TR sind praktisch nicht angreifbar [BSI-TR-Seite].
- TLS (TR-02102-2, 2026-01): BSI wird SecP256r1MLKEM768 und SecP384r1MLKEM1024 (RFC 10024) empfehlen; TLS 1.2 wird ab Ende 2031 nicht mehr empfohlen [TR2, BSI-TR-Seite].
- MLS-Konsequenz: Die drei empfohlenen MLS-Suites sind rein klassisch [TR1]. Nach BSI-Logik sind sie ab 2032 nur noch mit PQ-Komponente empfohlen [TR1, Abschnitt 2.3]. Eine MLS-PQ-Suite ist in der TR bislang nicht aufgeführt [TR1]. Schluss: Eine d-box-Einführung ab 2027 braucht eine PQ-Migrationsstrategie `[Indiz]`.

### 1.4 Aussagen des BSI zu MLS jenseits der TR

- Gezielte Websuche nach BSI-Stellungnahmen, Bewertungen oder Zulassungsaussagen zu "MLS", "Messaging Layer Security" und "RFC 9420" fand keine weiteren BSI-Dokumente; einziger Treffer ist TR-02102-1 Anhang C.2 `[Indiz]` (kein Fund nach gezielter Suche).
- Eine BSI-Kategorie "MLS-Zertifizierung" wurde nicht gefunden `[Indiz]`.

### 1.5 Zulassung, VS-NfD

- Das BSI führt ein Anforderungsprofil "Secure Messenger" (BSI-CI-RP-0024, Version 1.0, 03.02.2023) für VS-NfD-Daten mit Ende-zu-Ende-Verschlüsselung zwischen Endgeräten [BSI-RP24]. Die Webseite nennt weder MLS noch TR-02102; Details stünden im verlinkten PDF, das nicht geprüft wurde `[Indiz]`.
- Eine Zulassung bestätigt, dass ein konkretes IT-System im definierten Rahmen VS-NfD verarbeiten darf [BSI-FAQ]. Zulassung ist produktbezogen, nicht protokollbezogen `[Indiz]`.
- Wenn die d-box VS-NfD-Inhalte tragen soll, wäre eine Zulassung des Clients bzw. Produkts nötig; ob ein MLS-basiertes Produkt dort gelistet ist, wurde nicht gefunden `[Indiz]`.

## 2 ANSSI, NCSC, ENISA, EU

- Gemeinsame Erklärung von BSI, ANSSI, NCSC-NL und weiteren Mitgliedstaaten (30.11.2024) fordert zügigen Einsatz hybrider PQC-Lösungen [ANSSI-PQC, TR1 Verweis [29]]. `[Indiz]` (Datum und Inhalt aus ANSSI-Suchtreffer, Volltext nicht geprüft)
- ANSSI-Positionspapiere empfehlen hybride Schlüsselvereinbarung bzw. Signaturen [ANSSI-PQC] `[Indiz]`.
- EU-Roadmap für den PQC-Übergang (NIS Cooperation Group, 23.06.2025): Start in allen Mitgliedstaaten bis Ende 2026, Hochrisiko-Anwendungen spätestens Ende 2030, mittleres Risiko bis 2035 [EU-PQC, EU-PQC-Suche]. `[Indiz]` Meilenstein-Jahre aus Sekundärtreffern; das BSI übernimmt 2035 für Signaturen und verweist auf die Roadmap [TR1].
- G7-Cybersecurity-Working-Group-Erklärung zur PQC-Migration (2026) ist bei ANSSI gelistet [ANSSI-PQC] `[Indiz]`.
- Aussagen von ANSSI, NCSC (UK/NL) oder ENISA speziell zu MLS: nicht gefunden. Suche nach "Messaging Layer Security" in Kombination mit ANSSI, ENISA, NCSC, BSI ergab nur IETF-Material und Kommentare zu nationalen Behördenmessengern ohne MLS-Bezug [Suche-MLS-Behörden] `[Indiz]`.

## 3 EU-Regulierung

### 3.1 DMA und Messenger-Interoperabilität

- Art. 7 DMA verpflichtet benannte Gatekeeper (Meta: WhatsApp, Messenger) zur Interoperabilität nummernunabhängiger Kommunikationsdienste: Phase 1 Einzelnachrichten, Phase 2 Gruppen (WhatsApp/Messenger 07.09.2025), Phase 3 Audio/Video (07.09.2027) [DMA-Portal].
- Die Kommissionsseite nennt weder MIMI noch MLS noch ein bestimmtes Protokoll [DMA-Portal].
- Meta startete am 04.12.2026 Gruppenchats mit Drittanbietern; Drittanbieter müssen das gleiche E2EE-Niveau wie WhatsApp bieten; MLS oder MIMI nennt die Mitteilung nicht [Meta-DMA] `[Indiz]` (Herstellerangabe).
- Bezug zu MLS: MIMI baut Raum-Verschlüsselung auf MLS auf [MIMI-Proto]; ob Meta MIMI einsetzt, ist belegt nicht `[Indiz]`. Die DMA gilt nur für Gatekeeper, nicht für Behördenpostfächer `[Annahme]`.

### 3.2 Chat Control (CSA-Verordnung), nur E2EE-relevant

- Rat hat 2025 von verpflichtendem Scannen abgesehen (freiwillige Erkennung plus Risikominderung); Trilog läuft, sechster Trilog 29.09.2026, siebter für Dezember 2026 geplant; ein Teilergebnis zu Audio ist an den Schutz E2E-verschlüsselter Kommunikation geknüpft [Rat-CSA, EFF-CSA] `[Indiz]` (Sekundärquellen, Ratsdokumente nicht im Volltext geprüft).
- Kein Abschluss gefunden; Auswirkung auf Behördenkommunikation nicht belegt `[Indiz]`.

### 3.3 NIS2, CRA, eIDAS

- NIS2UmsuCG in Kraft seit 06.12.2025; Bundesverwaltung unterliegt Mindeststandards auf Basis IT-Grundschutz-Kompendium [NIS2-DE] `[Indiz]` (Sekundärquellen). Krypto-Vorgaben im engeren Sinn nicht gefunden; siehe auch `../pflichten.md` (NIS2-Pflichten der d-box).
- CRA: Meldepflichten gelten ab 11.09.2026, übrige Pflichten (Anhang I, Konformitätsbewertung) ab 11.12.2027 [CRA]. `[Indiz]` (Kanzlei- und Kommissionsmeldung; Verordnungstext nicht geprüft). Für MLS-Bibliotheken und d-box-Clients als Produkte mit digitalen Elementen potenziell relevant `[Annahme]`.
- eIDAS 2.0/EUDI-Wallet: Wallet-Bereitstellung durch Mitgliedstaaten Ende 2026 bzw. Anfang 2027 (Quellen uneinheitlich) [eIDAS]. Anforderungen an E2EE-Nachrichten oder MLS wurden nicht gefunden `[Indiz]` (kein Fund nach gezielter Suche).

## 4 IETF-Status

| Dokument | Status (Datatracker, Abruf 2026-12-15) | Beleg |
|---|---|---|
| RFC 9420 The MLS Protocol | Proposed Standard, Juli 2023 | [IETF-MLS, RFC9420] |
| RFC 9750 MLS Architecture | Informational, April 2025 | [IETF-MLS] |
| draft-ietf-mls-extensions (-11) | in Wartezustand "Waiting for Implementation", Proposed Standard | [IETF-MLS] |
| draft-ietf-mls-pq-ciphersuites (-08) | IESG Evaluation (Defer), Telechat 2027-01-07, 2 DISCUSS, SECDIR-Review "Not ready" | [IETF-PQ] |
| draft-ietf-mls-combiner (-02) | abgelaufen (Amortized PQ MLS Combiner) | [IETF-MLS] |
| draft-ietf-mls-partial (-02) | abgelaufen | [IETF-MLS] |
| draft-ietf-mimi-protocol (-07), -content (-10), -arch (-03), -room-policy (-04) | WG-Drafts, kein RFC | [IETF-MIMI] |

- `draft-ietf-mls-pq-ciphersuites` definiert elf Suites: hybride mit ML-KEM-768+X25519 (HPKE-KEM-ID 0x647a; Suites 0x0010 und 0x0011), ML-KEM-768+P-256 (KEM-ID 0x0050; Suites 0x0012 und 0x0013), ML-KEM-1024+P-384 (KEM-ID 0x0051; Suite 0x0014), reine ML-KEM-Suites (0x0015 bis 0x0017) sowie Suites mit ML-DSA-44/65/87 (PQ-Signaturen, 0x0020 bis 0x0022) [IETF-PQ]. Geprüft gegen die lokale Kopie `quellen/ietf-drafts/draft-ietf-mls-pq-ciphersuites.txt` (Revision -08).
- Passung zum BSI: Die Hybrid-Suites ML-KEM-768+P-256 und ML-KEM-1024+P-384 entsprechen der Kombination, die das BSI für TLS als SecP256r1MLKEM768/SecP384r1MLKEM1024 vorsieht [IETF-PQ, TR2]. Ob das BSI sie für MLS aufnimmt, ist offen `[Indiz]`. Reine ML-KEM-Suites widersprechen der BSI-Hybridempfehlung [TR1, IETF-PQ].
- Wegen IESG-Defer und SECDIR "Not ready" ist eine RFC-Veröffentlichung vor Mitte 2027 unsicher `[Indiz]` (Schluss aus Statusstand).
- MIMI (Interoperabilität zwischen Anbietern) hat bislang kein RFC; Drafts sind laut IETF nur "work in progress" [IETF-MIMI, MIMI-Proto].

## 5 Kryptoagilität und PQ-Migration

- MLS trägt die Cipher Suite pro Gruppe und erlaubt Registrierung neuer Suites über IANA; eine Gruppe nutzt genau eine Suite [RFC9420, Abschnitt 5.1, 17.1]. Ein Suite-Wechsel innerhalb einer bestehenden Gruppe ist in RFC 9420 nicht vorgesehen; Migration erfordert neue Gruppe oder Reinit `[Annahme]`.
- RFC 9420 sieht die Einspeisung externer PSKs vor, die Sicherheit auch gegen "quantum adversaries" liefern können [RFC9420, PSK-Abschnitt]. Das ist ein Zwischenweg zu PQ-Schutz ohne neue Suite `[Indiz]`.
- Hinweis zu Behörden-Aufbewahrung: "Store Now, Decrypt Later" betrifft langlebige Verwaltungsinhalte besonders; BSI begründet damit die PQ-Empfehlung [TR1].

## 6 Formale Analysen und Sicherheitsbeweise

- Cohn-Gordon, Cremers, Garratt, Millican, Milner (2018): "On Ends-to-Ends Encryption: Asynchronous Group Messaging with Strong Security Guarantees" (ART/Vorläufer von TreeKEM) [ePrint-2017-666] `[Indiz]` (Metadaten geprüft, Volltext nicht).
- Alwen, Coretti, Dodis, Tselekounis (CRYPTO 2020): Sicherheitsanalyse und Verbesserungen für MLS-Entwurf; TreeKEM erreicht PCS, FS war im Entwurf nicht angemessen, Modifikation vorgeschlagen [ePrint-2019-1189, Suche-Formal] `[Indiz]`.
- Bhargavan et al.: TreeSync, maschinengeprüfte Spezifikation, fand neuen Angriff, Änderungen im MLS-Draft [ePrint-2022-1732, Suche-Formal] `[Indiz]`.
- Azari, Ellison et al.: "Tighter Provable Security for TreeKEM" (2024) [ePrint-2024-1878] `[Indiz]`.
- Cremers, Günsay, Wesselkamp, Zhao: ETK, Analyse der finalen RFC 9420 inklusive External Commits/Proposals (Konsistenz, Vertraulichkeit, Authentifizierung) [Suche-Formal] `[Indiz]`.
- Wallez, Protzenko, Bhargavan (2025): erste maschinengeprüfte symbolische Analyse von TreeKEM in MLS, komponierbar mit TreeSync [ePrint-2025-410] (Titel und Autoren geprüft; Aussagen aus Suchtreffer) `[Indiz]`.
- RFC 9750 (Architektur) benennt Sicherheits- und Betriebsannahmen (Authentifizierungsdienst, Delivery Service) [RFC9750-Suche] `[Indiz]` (Volltext nicht geprüft).
- Gesamteinschätzung: MLS ist unter den Gruppen-E2EE-Protokollen vergleichsweise gut analysiert; Beweise betreffen das Protokoll, nicht konkrete Implementierungen oder die Authentifizierungsinfrastruktur `[Annahme]`.

## 7 Einordnung für die d-box

- Positiv: BSI-Grundlage (TR-02102-1 C.2), IETF-Standard mit Architektur-RFC, formale Analysen, PQ-Suites im IESG-Verfahren [TR1, IETF-MLS, IETF-PQ].
- Kritisch: Pflicht-Suite von RFC 9420 nicht BSI-empfohlen; BSI-Suites klassisch mit Verfallsdatum 2031; PQ-Suites noch Draft; keine Zulassungspraxis für MLS-Produkte gefunden [TR1, RFC9420, IETF-PQ] `[Indiz]`.
- d-box-Ableitung: BSI-konform nur mit P-256/P-384/P-521-Suites starten und PQ-Hybridsuite (ML-KEM+P-Kurve) als Migrationspfad einplanen `[Indiz]`.

## Offene Punkte

- BSI-Kontakt/Anfrage: Aufnahme der Hybrid-Suites aus `draft-ietf-mls-pq-ciphersuites` in TR-02102-1 Anhang C.2; Stellung von X25519/Ed25519.
- Inhalt von BSI-CI-RP-0024 (PDF) auf Krypto-Anforderungen prüfen.
- EU-PQC-Roadmap, Chat-Control-Trilogstand und CRA-Text im Primärtext prüfen.
- Formale Papiere im Volltext lesen (ePrint war per Abruf teilweise gesperrt).

## Hauptquellen

| Kürzel | Link | Abrufdatum |
|---|---|---|
| TR1 | https://www.bsi.bund.de/SharedDocs/Downloads/EN/BSI/Publications/TechGuidelines/TG02102/BSI-TR-02102-1.pdf (Version 2026-01, PDF-Volltext) | 2026-12-15 |
| TR2 | https://www.bsi.bund.de/SharedDocs/Downloads/EN/BSI/Publications/TechGuidelines/TG02102/BSI-TR-02102-2.pdf (Version 2026-01, PDF-Volltext) | 2026-12-15 |
| BSI-TR-Seite | https://bsi.bund.de/dok/TR-02102-en | 2026-12-15 |
| BSI-RP24 | https://www.bsi.bund.de/EN/Themen/Oeffentliche-Verwaltung/Zulassung/VS-Anforderungsprofile/Anforderungsprofile/BSI-CI-RP-0024.html | 2026-12-15 |
| BSI-FAQ | https://www.bsi.bund.de/EN/Service-Navi/FAQ/EvaluierungundZulassung/faq_evaluierung-zulassung_node.html (nur aus Suchtreffer) | 2026-12-15 |
| RFC9420 | https://www.rfc-editor.org/rfc/rfc9420.txt | 2026-12-15 |
| RFC9750-Suche | https://www.rfc-editor.org/rfc/rfc9750.html | 2026-12-15 |
| IETF-MLS | https://datatracker.ietf.org/wg/mls/documents/ | 2026-12-15 |
| IETF-PQ | https://datatracker.ietf.org/doc/draft-ietf-mls-pq-ciphersuites/ | 2026-12-15 |
| IETF-MIMI | https://datatracker.ietf.org/wg/mimi/documents/ | 2026-12-15 |
| MIMI-Proto | https://datatracker.ietf.org/doc/html/draft-ietf-mimi-protocol | 2026-12-15 |
| DMA-Portal | https://digital-markets-act.ec.europa.eu/messaging-interoperability_en | 2026-12-15 |
| Meta-DMA | https://about.fb.com/news/2026/12/messaging-interoperability-whatsapp-brings-group-messaging-to-third-party-chats-in-europe/ | 2026-12-15 |
| Rat-CSA | https://data.consilium.europa.eu/doc/document/ST-10499-2026-INIT/en/pdf (nur Suchtreffer) | 2026-12-15 |
| EFF-CSA | https://www.eff.org/deeplinks/2025/12/after-years-controversy-eus-chat-control-nears-its-final-hurdle-what-know | 2026-12-15 |
| NIS2-DE | https://www.bundesregierung.de/breg-de/schwerpunkte/deutsche-einheit/nis-2-richtlinie-deutschland-2373174 (nur Suchtreffer) | 2026-12-15 |
| CRA | https://commission.europa.eu/news-and-media/news/safer-and-more-secure-digital-products-2026-09-11_en (nur Suchtreffer) | 2026-12-15 |
| eIDAS | https://ec.europa.eu/digital-building-blocks/sites/display/EUDIGITALIDENTITYWALLET/The+European+Digital+Identity+Regulation (nur Suchtreffer) | 2026-12-15 |
| EU-PQC | https://digital-strategy.ec.europa.eu/en/library/coordinated-implementation-roadmap-transition-post-quantum-cryptography | 2026-12-15 |
| EU-PQC-Suche | https://cyber.gouv.fr/en/publications/jointly-led-international-publications/roadmap-for-the-transition-to-pqc/ (nur Suchtreffer) | 2026-12-15 |
| ANSSI-PQC | https://cyber.gouv.fr/en/publications/jointly-led-international-publications/transitioning-to-post-quantum-cryptography/ (nur Suchtreffer) | 2026-12-15 |
| Suche-MLS-Behörden | Websuche "Messaging Layer Security" mit ANSSI/ENISA/NCSC/BSI, kein behördliches Dokument | 2026-12-15 |
| ePrint-2017-666 | https://eprint.iacr.org/2017/666 | 2026-12-15 |
| ePrint-2019-1189 | https://eprint.iacr.org/2019/1189 | 2026-12-15 |
| ePrint-2022-1732 | https://eprint.iacr.org/2022/1732 | 2026-12-15 |
| ePrint-2024-1878 | https://eprint.iacr.org/2024/1878 | 2026-12-15 |
| ePrint-2025-410 | https://eprint.iacr.org/2025/410 | 2026-12-15 |
| Suche-Formal | Websuche zu Alwen et al., TreeSync, ETK (CISPA), Wallez et al. | 2026-12-15 |
