# MLS (RFC 9420): Implementierungen, Produkte und Reifegrad

Stand: 2026-12-15. Belegstufe: ohne Marker = Primärquelle (Repo, Spec, Datatracker, offizielle Doku) abgerufen; `[Indiz]` = Sekundärquelle, Herstellerangabe, Pressemeldung, Schlussfolgerung oder Suchtreffer ohne Volltextprüfung; `[Annahme]` = ohne Beleg. Quellenkürzel siehe `Hauptquellen`.

## Kurzfazit

- MLS ist als RFC 9420 (Proposed Standard) und RFC 9750 (Architektur, informational) standardisiert [DT-MLS].
- Mehrere Open-Source-Bibliotheken sind aktiv (OpenMLS, mls-rs, mlspp, CoreCrypto). Nur OpenMLS hat nach eigener Angabe ein unabhängiges Audit [Indiz] [OMLS-AUDIT].
- Produktiv im Einsatz: Wire (Messenger), Discord (nur Audio/Video über DAVE), Webex (Meetings), Google Messages/Apple RCS (GSMA UP 3.0, Apple als Beta gemeldet) [Indiz].
- Post-Quanten-Cipher-Suites (`draft-ietf-mls-pq-ciphersuites-08`) sind bei der IESG in Evaluation, aber noch kein RFC [DT-MLS].
- MIMI (Interoperabilität) ist noch Entwurfsstand, kein RFC [DT-MIMI].
- Für die d-box relevant: MLS ist für Gruppen mit gleichzeitiger Mehrgeräte-Nutzung ausgelegt. Zwei-Parteien-Profile und Verwaltungsszenarien (Behörde zu Bürger:in) sind in Arbeit (`draft-kohbrok-mls-two-party-profile-01`, nur Individual-Draft) [DT-MLS].

## Open-Source-Bibliotheken

| Bibliothek | Sprache | Lizenz | Aktivität (Stand 2026-12-15) | Cipher Suites | Bindings / Hinweise |
|---|---|---|---|---|---|
| OpenMLS | Rust | MIT | Release v0.9.0 vom 2026-08-25; letzter Push 2026-12-15 [GH-OMLS] | CS 1, 2, 3 (X25519/AES-128-GCM/Ed25519 als MTI, P-256, X25519/ChaCha20-Poly1305) [GH-OMLS-R] | WASM-Verzeichnis (`openmls-wasm`; Feature `js`), WASM-Target in CI gebaut, nicht getestet [GH-OMLS-R]. Weitere Bindings: im README nicht aufgeführt. Wartung durch Phoenix R&D und CE Labs [GH-OMLS-R] |
| mls-rs (AWS Labs) | Rust | Apache-2.0 oder MIT [GH-MLSRS-R] | Tag 0.58.0 (Commit 2026-11-18); letzter Push 2026-12-10 [GH-MLSRS] [GH-MLSRS-T] | CS 1-7 je nach Provider: OpenSSL 1-7, AWS-LC 1,2,3,5,7, RustCrypto 1,2,3, WebCrypto 2,5,7 (experimentell), CryptoKit 1,2,3,5,7; eigene Suites möglich [GH-MLSRS-R] | `mls-rs-ffi`, `mls-rs-uniffi` (u. a. Kotlin/Swift über UniFFI [Annahme]), WASM [GH-MLSRS-R]. Behauptet 100 % RFC-9420-Konformität und Interop-Tests mit Testvektoren. README: "has not yet received a full security audit by a 3rd party" [GH-MLSRS-R] |
| mlspp (Cisco) | C++ | BSD-2-Clause | Letzter Push 2026-09-21; im abgerufenen README keine Releases sichtbar [GH-MLSPP] | im README nicht genannt; Backend OpenSSL oder BoringSSL [GH-MLSPP-R] | Keine Bindings genannt. README bezeichnet MLS noch als "proposed" Draft (veraltet) [GH-MLSPP-R]. Frühe Interop mit OpenMLS beim IETF 110 [Indiz] [IETF-INTEROP] |
| Wire CoreCrypto | Rust | GPL-3.0 | Release v12.0.0 vom 2026-12-14; letzter Push 2026-12-14 [GH-CC] [GH-CC-REL] | im README nicht aufgezählt (Test-Feature `test-all-cipher`) [GH-CC-R] | Bindings für Kotlin (JVM, Android, KMP), Swift/iOS (XCFramework), TypeScript/WASM. Multiplexer MLS/Proteus mit verschlüsselter Persistenz; die zugrunde liegende MLS-Bibliothek ist im README nicht benannt (OpenMLS naheliegend [Annahme]). Copyleft GPL-3.0 beachten [GH-CC-R] |
| libdave (Discord) | C++ | MIT | Letzter Push 2026-11-10 [GH-DAVE] | nicht geprüft | Client-Bibliothek für das DAVE-Protokoll (Audio/Video), nutzt MLS für den Gruppenschlüsselaustausch [DISCORD-DAVE] |

Weitere Bibliotheken (Go, Dart, JS, Swift jenseits der oben genannten) wurden nicht systematisch geprüft. Der Treffer `openmls` auf pub.dev (Dart) ist ein Community-Wrapper, nicht im Detail geprüft [Indiz] [WEB-OMLS-DART]. Die Liste der Implementierungen und deren Interop-Status führt die MLS-Arbeitsgruppe im Repo `mlswg/mls-implementations` [GH-MLSIMPL]; eine aktuelle Matrix je Cipher Suite wurde hier nicht abgerufen. Offener Punkt.

### Interop-Tests

- Die MLS-WG pflegt Testvektoren (Baummathematik, Key Schedule, Nachrichtenformat) und einen gRPC-basierten Test-Runner mit Szenarien, der Cipher-Suite-Permutationen erzeugt [GH-MLSIMPL].
- Laut IETF-Folien waren mlspp und OpenMLS die ersten interoperablen Implementierungen (IETF 110); beim IETF 116 waren sechs Implementierungen beteiligt [Indiz] [IETF-INTEROP].
- Aktuelle Ergebnisse je Bibliothek: nicht geprüft.

## Produkte und Einsatz

| Produkt | Nutzt MLS? | Umfang | Belegstufe / Hinweis |
|---|---|---|---|
| Wire | Ja (Wire-Aussage: MLS-GA ab 2025-04-24, Wire Cloud, Tests bis 2.000 Mitglieder x 8 Geräte) | Messenger, Gruppen, Föderation | [Indiz] Herstellerangabe [WIRE-GA]; Seite widerspricht sich bei Zeitform des GA-Datums. Eigener Code über CoreCrypto [GH-CC] |
| Discord (DAVE) | Ja, aber nur für Gruppenschlüsselaustausch bei Audio/Video; Textnachrichten nicht E2EE | Seit Anfang März 2026 alle Sprach-/Videoanrufe E2EE per Default, außer Stage-Channels | [DISCORD-DAVE] (Herstellerblog, Entwicklerdoku nennt MLS-Gruppe); Trail-of-Bits-Review laut Berichterstattung [Indiz] [THN-DAVE] |
| Webex (Cisco) | Ja, "Zero-Trust End-to-End Encryption" für Meetings nutzt MLS | Meetings; weitere Funktionen laut Technical Paper für 2026 geplant | [WEBEX-DOC] Hilfeseite; GA-Zeitpunkt unklar [Indiz] |
| Google Messages (RCS) | Ja, MLS-basiert (GSMA RCS Universal Profile 3.0, März 2025) | Test seit Mitte 2025 | [Indiz] Presse [9TO5G] [EFF-RCS]; Primärspec (GSMA) nicht geprüft |
| Apple Nachrichten (RCS) | Ja, RCS-E2EE seit iOS 26.5 (Mai 2026), als Beta gemeldet | Nur wenn beide Netzbetreiber UP 3.0 unterstützen; iMessage selbst bleibt proprietär | [Indiz] [EFF-RCS] [GSMA-NEWS] |
| XMTP | Ja, libxmtp baut auf OpenMLS | Dezentrales Messaging | [NCC-XMTP] (Review der libxmtp-Implementierung, Dez. 2024) |
| Matrix / Element | Nein (nicht produktiv): MLS-Arbeit (dMLS) war BWI-/Element-gefördert; Stand 2026: Forschung ("Project Tachyon"), keine ausgelieferte Funktion gefunden | Matrix 2.0 bleibt bei Olm/Megolm [Annahme] | [Indiz] [MATRIX-MLS] [AREWEMLSYET]; undatiert/uneindeutig |
| AWS Wickr | Unklar. Wickr-Mitarbeitende sind in der MLS-WG aktiv; AWS pflegt mls-rs. Wickr-Doku nennt AES-256, ECDH521 und TLS, nicht MLS | Eigenes Wickr-Protokoll | [Indiz] [AWS-WICKR]; MLS-Einsatz nicht belegt |

## Sicherheit: Audits und Schwachstellen

| Thema | Befund | Quelle |
|---|---|---|
| OpenMLS-Audit | Audit durch SRLabs, gefördert von der Sovereign Tech Agency: 8 Findings, 1 "High"; laut Spiegel-Beiträgen 7 von 8 behoben (Crate-Versionen 0.8.1/0.7.3 genannt, Angabe uneinheitlich). Originalbericht (PDF) nicht abgerufen | [Indiz] [OMLS-AUDIT] |
| OpenMLS-Advisories (GitHub) | GHSA-qr9h-x63w-vqfm (Secret Tree nicht persistiert, Moderate, 2025-09-26); GHSA-8x3w-qj7j-gqhf (Improper tag validation, High, 2026-02-04, Fix 0.7.2 laut Drittdatenbank); GHSA-rrmv-c79f-cf5r und GHSA-w62v-gv48-63rh (DoS, Moderate, 2026-08-25); GHSA-gc79-23g3-8g52 (unbegrenzte Rekursion beim Dekodieren, High, 2026-10-08); GHSA-94v4-rg25-x625 (entfernte Leaves tauchen wieder auf, Moderate) und GHSA-p276-g3f3-wwgh (Low), beide 2026-10-22. CVE-Nummern und Fix-Versionen: in der Liste nicht ausgewiesen | [GH-OMLS-ADV]; Fix-Version [Indiz] [SNYK-OMLS] |
| mls-rs | Kein vollständiges Drittaudit laut README | [GH-MLSRS-R] |
| XMTP/libxmtp | Review durch NCC Group (Dez. 2024); empfiehlt Drittreview angrenzenden Codes wie OpenMLS | [NCC-XMTP] |
| CoreCrypto, mlspp, libdave | Kein Auditbericht gefunden (gezielte Suche ohne Treffer, keine Aussage über Nichtexistenz) | [Indiz] |
| Protokollebene | Formale Analysen und Architektur-Sicherheitsüberlegungen: RFC 9750 [DT-MLS]; eigene Auswertung der Literatur nicht erfolgt | |

Einschätzung [Indiz]: Die Advisory-Häufung 2026 betrifft überwiegend Parser-/Zustandsfehler (DoS, Persistenz, Tag-Validierung), nicht das Protokolldesign. Für den Einsatz ist ein Update-/Patch-Prozess und ein eigenes Audit der gewählten Bibliothek einzuplanen.

## Post-Quanten- und Hybrid-Cipher-Suites

| Dokument | Stand | Inhalt |
|---|---|---|
| `draft-ietf-mls-pq-ciphersuites-08` | 2026-11-18; bei IESG eingereicht, "IESG Evaluation: Defer", Telechat 2027-01-07, 2 DISCUSS; SECDIR-Review "Not ready"; IANA "Not OK" [DT-PQ] | Registriert 11 Suites: 0x0010-0x0014 Hybrid (ML-KEM-768/X25519, ML-KEM-768/P-256, ML-KEM-1024/P-384), 0x0015-0x0017 reines ML-KEM, 0x0020-0x0022 mit ML-DSA-Signaturen (Ed25519/ECDSA-Signatur bei den ersten acht) |
| `draft-ietf-mls-combiner-02` | Abgelaufen, wartet auf Chair-Entscheidung [DT-MLS] | Zwei parallele MLS-Sessions (klassisch plus PQ), PQ-Geheimnis als PSK importiert [Indiz] [WEB-PQ] |
| `draft-adyta-mls-pq-00` | Individual-Draft Oktober 2026 | Hybrid-KEM im Ratchet-Baum; kein Update des Combiners [Indiz] [WEB-PQ] |

- Die MLS-WG führt einen PQ-Meilenstein mit Ziel 2026-12-31 [Indiz] [WEB-MLS-MATRIX].
- Unterstützung in Bibliotheken: In den README von OpenMLS und mls-rs wird PQ nicht erwähnt [GH-OMLS-R] [GH-MLSRS-R]. Ein Cryspen-Beitrag "Post-Quantum OpenMLS" existiert (nicht geprüft) [Indiz] [WEB-OMLS-AUDIT].
- Vorläufige Einschätzung: Hybrid-Suites sind noch nicht als RFC verfügbar; die Suite-Nummern können sich bis zur Publikation ändern.

## MIMI (More Instant Messaging Interoperability)

| Dokument | Version | Datum |
|---|---|---|
| `draft-ietf-mimi-protocol` (MIMI über HTTPS und MLS) | -07 | 2026-11-02 |
| `draft-ietf-mimi-content` | -10 | 2026-11-02 |
| `draft-ietf-mimi-arch` | -03 | 2026-07-06 |
| `draft-ietf-mimi-room-policy` | -04 | 2026-07-06 |
| Weitere (Provider-Auth, Identity, Portability, Attachments) | Individual-Drafts | 2026 |

- Alle MIMI-Dokumente sind Internet-Drafts; kein RFC [DT-MIMI-DOCS]. Die Charter nannte Abgabe an die IESG bis März 2025 (Protocol, Room Policy) und November 2025 (Discovery), diese Meilensteine sind verfehlt [DT-MIMI].
- Nicht im Scope: MLS-Erweiterungen, Spam-/Missbrauchsbehandlung, Gruppenverwaltung systemübergreifend [DT-MIMI].
- Relevanz für die d-box: MIMI adressiert Föderation zwischen Anbietern, nicht die Bürger-zu-Behörde-Beziehung. Eine Nutzung wäre Option, keine Voraussetzung [Annahme].

## Reifegrad-Einschätzung

| Bereich | Einstufung | Begründung |
|---|---|---|
| Protokoll RFC 9420 / Architektur RFC 9750 | Produktion (Standard) | Proposed Standard / Informational [DT-MLS] |
| MLS-Extensions | Fortgeschritten | `draft-ietf-mls-extensions-11` "Waiting for Implementation" [DT-MLS] |
| OpenMLS | Produktion mit Vorbehalt | Aktiv, Audit (laut Projekt), aber 0.x-Versionen und mehrere High-Advisories 2026 [Indiz] |
| mls-rs | Produktion mit Vorbehalt | Aktiv, breite Providerunterstützung, kein Drittaudit laut README [GH-MLSRS-R] |
| mlspp | Produktion mit Vorbehalt | In Webex/Discord vermutlich genutzt [Annahme]; Doku veraltet |
| CoreCrypto | Produktion (Wire) | Release 12.0.0 [GH-CC-REL]; GPL-3.0 |
| Produkte Wire, Discord A/V, Webex | Produktion | Herstellerangaben [Indiz] |
| RCS-E2EE (Google/Apple) | Beta bis früher Produktivbetrieb | Presse, Apple "Beta" [Indiz] |
| PQ-Suites | Experimentell/Entwurf | IESG-Evaluation, offene DISCUSS [DT-PQ] |
| MIMI | Entwurf | Kein RFC [DT-MIMI-DOCS] |
| Matrix-MLS | Experimentell | Forschung, kein Release gefunden [Indiz] |

## Offene Punkte

- Originalbericht des OpenMLS-Audits und genaue Fix-Versionen aller GHSA-Advisories prüfen.
- Cipher-Suite-Unterstützung und Interop-Ergebnisse je Bibliothek aus `mlswg/mls-implementations` auswerten.
- Verwendete MLS-Bibliothek in CoreCrypto, libdave und Webex verifizieren.
- GSMA-UP-3.0-Spezifikation als Primärquelle für RCS prüfen; Wickr-MLS-Status klären.
- Zwei-Parteien-Profil (`draft-kohbrok-mls-two-party-profile`) und PQ-Unterstützung in Bibliotheken auf Eignung für Bürger-Postfach prüfen.

## Hauptquellen

| Kürzel | Link | Abrufdatum |
|---|---|---|
| DT-MLS | https://datatracker.ietf.org/wg/mls/documents/ | 2026-12-15 |
| DT-PQ | https://datatracker.ietf.org/doc/draft-ietf-mls-pq-ciphersuites/ | 2026-12-15 |
| DT-MIMI | https://datatracker.ietf.org/wg/mimi/about/ | 2026-12-15 |
| DT-MIMI-DOCS | https://datatracker.ietf.org/wg/mimi/documents/ | 2026-12-15 |
| GH-OMLS | https://api.github.com/repos/openmls/openmls (Release: .../releases/latest) | 2026-12-15 |
| GH-OMLS-R | https://github.com/openmls/openmls | 2026-12-15 |
| GH-OMLS-ADV | https://github.com/openmls/openmls/security/advisories | 2026-12-15 |
| GH-MLSRS | https://api.github.com/repos/awslabs/mls-rs | 2026-12-15 |
| GH-MLSRS-T | https://api.github.com/repos/awslabs/mls-rs/tags | 2026-12-15 |
| GH-MLSRS-R | https://github.com/awslabs/mls-rs | 2026-12-15 |
| GH-MLSPP | https://api.github.com/repos/cisco/mlspp | 2026-12-15 |
| GH-MLSPP-R | https://github.com/cisco/mlspp | 2026-12-15 |
| GH-CC | https://api.github.com/repos/wireapp/core-crypto | 2026-12-15 |
| GH-CC-REL | https://api.github.com/repos/wireapp/core-crypto/releases/latest | 2026-12-15 |
| GH-CC-R | https://github.com/wireapp/core-crypto | 2026-12-15 |
| GH-DAVE | https://api.github.com/repos/discord/libdave | 2026-12-15 |
| GH-MLSIMPL | https://github.com/mlswg/mls-implementations (test-harness.md, test-vectors.md) | 2026-12-15 |
| IETF-INTEROP | https://datatracker.ietf.org/meeting/110/materials/slides-110-mls-mls-protocol-ietf110-01.pdf; .../meeting/116/materials/slides-116-mls-mls-protocol-00 | 2026-12-15 (Suchtreffer) |
| DISCORD-DAVE | https://discord.com/blog/meet-dave-e2ee-for-audio-video; https://daveprotocol.com/; https://docs.discord.com/developers/topics/voice-connections | 2026-12-15 (Suchtreffer) |
| THN-DAVE | https://thehackernews.com/2024/09/discord-introduces-dave-protocol-for.html | 2026-12-15 |
| WIRE-GA | https://wire.com/en/blog/wire-mls-is-now-generally-available | 2026-12-15 |
| WEBEX-DOC | https://help.webex.com/en-us/article/nhxkyce/Webex-Suite-Meetings-Security-technical-paper; https://help.webex.com/article/5h5d8ab | 2026-12-15 (Suchtreffer) |
| 9TO5G | https://9to5google.com/2025/07/16/google-messages-rcs-mls/ | 2026-12-15 (Suchtreffer) |
| EFF-RCS | https://www.eff.org/deeplinks/2026/05/victory-end-end-encrypted-rcs-comes-apple-and-android-chats | 2026-12-15 (Suchtreffer) |
| GSMA-NEWS | https://www.gsma.com/newsroom/?p=25794 | 2026-12-15 (Suchtreffer) |
| NCC-XMTP | https://www.nccgroup.com/research/public-report-xmtp-mls-implementation-review/ | 2026-12-15 (Suchtreffer) |
| OMLS-AUDIT | https://hackernews-dynamic.seasondane.workers.dev/news/48291825 (Spiegel des OpenMLS-Blogposts) | 2026-12-15 |
| SNYK-OMLS | https://security.snyk.io/vuln/SNYK-RUST-OPENMLS-15248401 | 2026-12-15 (Suchtreffer) |
| WEB-OMLS-AUDIT | https://cryspen.com/post/pq-openmls/ | 2026-12-15 (Suchtreffer) |
| WEB-OMLS-DART | https://pub.dev/documentation/openmls/1.0.1 | 2026-12-15 (Suchtreffer) |
| WEB-PQ | https://www.ietf.org/ietf-ftp/internet-drafts/draft-adyta-mls-pq-00.html | 2026-12-15 (Suchtreffer) |
| WEB-MLS-MATRIX | https://datatracker.ietf.org/group/mls/history/ | 2026-12-15 (Suchtreffer) |
| MATRIX-MLS | https://matrix.org/blog/2023/07/a-giant-leap-with-mls/; https://cfp.2026.matrix.org/matrix-conference-2026/talk/7GYBAP/ | 2026-12-15 (Suchtreffer) |
| AREWEMLSYET | https://arewemlsyet.com/ | 2026-12-15 (Suchtreffer) |
| AWS-WICKR | https://aws.amazon.com/wickr; https://wickr.com/the-messaging-layer-security-protocol | 2026-12-15 (Suchtreffer) |
