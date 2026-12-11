# Arminius (Matrix-Homeserver der BWI): Quellen

Nachweise zu Arminius, dem Matrix-Homeserver in Rust, den Famedly für die BWI GmbH (BundesMessenger) entwickelt. Arminius ist ein Baustein und keine Postfachlösung. Es hat daher keine eigene Spalte in `existing_solutions.csv`. Relevant ist es als mögliche Alternative zu Synapse für die Matrix-Homeserver in Neo (`neo-solution-architecture-develop/structurizr/model/backend.dsl`: Synapse und MAS je für Privatpersonen und Behörden; ADR-0001 bis ADR-0003) und damit für die ZaPuK-Umsetzung. Unmarkierte Aussagen sind Stufe 3, `[Indiz]` ist Stufe 2, `[Annahme]` ist Stufe 1. `Fehlanzeige` heißt: in den Quellen gesucht, nicht gefunden.

Evidenzstufen (Spalte `Stufe`):

- **3 (Belegt / Primärquelle):** Quellcode, Lizenzdatei, Repo-Metadaten oder technische Dokumentation des Projekts zum aktuellen Stand, im Volltext geprüft.
- **2 (Sekundär / Indiz):** Planungs- und Zielaussagen des Herstellers (Roadmap, FAQ-Ankündigungen), Community-Beiträge, Vortragsankündigungen, Rückschluss aus Code oder Repo-Struktur; `Fehlanzeige` bei gezielter Suche zählt als Indiz für eine negative Aussage.
- **1 (Annahme / Hypothese):** kein Beleg, nicht einmal ein Indiz; offen und zu prüfen.

Bei gemischten Zeilen steht zuerst die Stufe des belegten Teils, danach die Stufe des Teils, der in der Aussage mit `[Indiz]` oder `[Annahme]` markiert ist.

Stand: 2026-12-11. Repo-Stand: Commit `3a81cdbf38a59ec865afc2aef5c5cae77b2036c2` (2026-12-11) auf `main` von <https://gitlab.com/bundesmessenger/backend/neo/arminius/arminius>; einziges Tag `demo` (2026-10-19), keine Releases. Lokale Kopien liegen in `Arminius/quellen/` (Spalte `Lokal`). Das im BundesMessenger-README genannte GitLab `arminius.bundesmessenger.dev` antwortete am 2026-12-11 mit HTTP 403; das öffentliche Repo liegt auf gitlab.com.

## Hauptquellen

| Kürzel | Quelle | Stufe | Lokal |
|---|---|---|---|
| REPO | Arminius-Repository (gitlab.com), README, Lizenzen, Verzeichnis `crates/`: <https://gitlab.com/bundesmessenger/backend/neo/arminius/arminius> | 3 | `Arminius/quellen/repo-arminius/README.md`, `Apache-2.0.txt`, `client-handlers_ls.txt` |
| DOC | Arminius-Dokumentation (mdBook, GitLab Pages), Gesamtausgabe: <https://arminius-f3fbca.gitlab.io/print.html> (auch <https://bundesmessenger.gitlab.io/backend/neo/arminius/arminius>) | 3 | `Arminius/quellen/repo-arminius/docs/` (Quelldateien aus dem Repo) |
| FAQ | Arminius-Dokumentation, FAQ: <https://arminius-f3fbca.gitlab.io/faq.html> | 3, Pläne: 2 | `Arminius/quellen/repo-arminius/docs/faq.md` |
| ARCH | Arminius-Dokumentation, Architecture, Nuss, SCIM Client Component, Federation Output Component | 3 | `Arminius/quellen/repo-arminius/docs/architecture/` |
| ADM | Arminius-Dokumentation, Administration: Identity Provider, Admin API, Outbound Networking; Setup: Deployment, Helm Chart | 3 | `Arminius/quellen/repo-arminius/docs/administration/`, `docs/setup/` |
| ADR-IDP | ADR „Nuss and IdP at Famedly“ | 3 | `Arminius/quellen/repo-arminius/docs/adrs/nuss-and-idp-design.md` |
| ADR-PERM | ADR „Permissions in Arminius and Nuss“ | 3 | `Arminius/quellen/repo-arminius/docs/adrs/permissions_in_arminius.md` |
| ADR-MAP | ADR „User Info Mapping in Nuss“ | 3 | `Arminius/quellen/repo-arminius/docs/adrs/nuss_user_info_mapping.md` |
| ADR-MIG | ADR „Homeserver Migration Format“ | 3 | `Arminius/quellen/repo-arminius/docs/adrs/homeserver-migration.md` |
| BUM | BundesMessenger-Info-README auf openCode, „Herbst Edition – November 2026“ (Commit `73246127`, 2026-11-04): <https://gitlab.opencode.de/bwi/bundesmessenger/info> | 2 | `Arminius/quellen/bundesmessenger/info_README_73246127.md` |
| BUM-G | Projektliste der openCode-Gruppe `bwi/bundesmessenger` (u. a. `backend/synapse-config-operator`, `mls/synapse-mls`, `admin-portal/bumap-plugin-synapse-management`), API-Abruf 2026-12-11: <https://gitlab.opencode.de/bwi/bundesmessenger> | 2 | – |
| TWIM | Matrix.org, This Week in Matrix 2026-11-06, Abschnitt Arminius (Beitrag von Famedly): <https://matrix.org/blog/2026/11/06/this-week-in-matrix-2026-11-06/> | 2 | `Arminius/quellen/oeffentlichkeit/matrix-org_twim-2026-11-06_arminius.md` |
| TALK | The Matrix Conference 2026, Vortrag „Why Is There Rust in our Matrix?“ (BWI, Famedly), 22.10.2026, Abstract: <https://cfp.2026.matrix.org/matrix-conference-2026/talk/8EBDVB/> | 2 | `Arminius/quellen/oeffentlichkeit/matrix-conference-2026_talk-8EBDVB.md` |

## Nachweise je Dimension

Arminius deckt als Homeserver nur Transport, Speicherung und Anmeldung ab. Dimensionen ohne Bezug (B2, B3, B5, P1, P4, P7 bis P10, Ü1, Ü3, Ü4, Ü6, I3, R1 bis R4) sind nicht aufgeführt.

| Dimension | Aussage | Quellen | Stufe |
|---|---|---|---|
| B1, P6 | Anbindung eigener Software über Matrix Application Service API geplant („Extension API“, streng nach Matrix-Spezifikation, bestehende Appservices sollen laufen) [Indiz]; in der Architektur als noch nicht implementiert gekennzeichnet | FAQ („Can I Use Existing Matrix Clients, Bridges, and Bots?“); ARCH (High-Level Architecture, Hinweis zu gestrichelten Komponenten) | 3, Extension API: 2 |
| B4, P8 | keine Medien-/Anhang-Schnittstelle im Client-Server-Teil implementiert [Indiz]; Migrationsformat exportiert keine Mediendateien | REPO (`crates/servers/arminius-server-client/src/handlers/`: kein Media-Handler; Fehlanzeige für `/_matrix/media` und `/_matrix/client/v1/media` in `crates/`); ADR-MIG („Media files“) | 3, keine Medien: 2 |
| P2 | Anmeldung OIDC-nativ über externen IdP; Identity Broker Nuss (eigene Datenbank) hält langlebige Matrix-Sitzungen und synchronisiert Nutzende per SCIM (eigene, nicht standardisierte Erweiterungen); Referenz-IdP Zitadel; eigener IdP ohne Nuss möglich, wenn er die SCIM-Erweiterungen bietet; Nuss-Dev-Modus ohne echte Authentifizierung als Voreinstellung | ARCH (Nuss, SCIM Client Component); ADM (Identity Provider); ADR-IDP | 3 |
| P2 | Anbindung der BundID (SAML) nur über einen OIDC-Proxy-IdP vor Nuss, analog zu Keycloak in Neo [Annahme]; Nuss ersetzt dabei MAS | Fehlanzeige für BundID und SAML in DOC; Neo `structurizr/model/backend.dsl` | 1 |
| P3 | Gruppenzugehörigkeit im Upstream-IdP steuert Berechtigungsumfänge (Admin, Moderation, Nuss); Nutzende werden per SCIM aus dem Organisations-IdP übernommen und dort deaktivierte Konten zeitnah gesperrt; Autorisierung der Admin-API noch nicht geprüft (jede angemeldete Person ist Admin) | ADR-PERM; ARCH (Nuss); ADM (Admin API, FIXME #2215) | 3 |
| P2, P9 | pseudonyme Localparts vorgesehen, Pseudonymisierung liegt beim Upstream-IdP; pseudonyme, dynamisch angelegte Nutzende für MLS-Fluss geplant [Indiz]; Ziel „unlinkability“ [Indiz] | ADR-MAP; ADR-IDP (Constraints 4, Solution); REPO (README) | 3, MLS und Unlinkability: 2 |
| P5 | Priorität auf Element-basierte Clients wie BundesMessenger; Kompatibilität über Matrix-Complement-Tests und eigene E2E-Tests mit Matrix Rust SDK, auch Föderation mit Synapse; volle Spezifikationsabdeckung nicht beansprucht | FAQ | 3 |
| Ü2, I4 | Ende-zu-Ende-Verschlüsselung clientseitig wie bei Matrix üblich; Server hält Geräteschlüssel, One-Time- und Fallback-Keys, Cross-Signing und serverseitiges Schlüssel-Backup (`room_keys`) | REPO (Handler `user_keys`, `cross_signing`, `room_keys`, `to_device`); DOC (Database Tables) | 3 |
| Ü2 | MLS geplant (Segimer als MLS-Kern für Clients, Arminius oder jeder andere Homeserver darunter; Ziel VS-NfD-Zulassung über MLS-Komponenten) [Indiz]; Arminius selbst nicht für Verschlusssachen zertifiziert | BUM (Abschnitte Zwei und Segimer); FAQ („Is Arminius Certified…“); TWIM; TALK | 3, MLS und VS-NfD: 2 |
| Ü5, Ü7 | Matrix Client-Server- und Server-Server-API (Föderation über Federation Input/Output Component); dokumentierte Abweichung von der Spezifikation: `GET /members` akzeptiert zusätzlich Sync-Tokens; Proxy und eigene CA für ausgehende Föderation konfigurierbar | ARCH; REPO (`docs/matrix-specification-deviations/`); ADM (Outbound Networking) | 3 |
| Ü5 | Föderation mit fremden Servern derzeit riskant: kann Raumzustand beschädigen | DOC (Einleitung, Deployment) | 3 |
| I1 | Entwicklung durch Famedly im Auftrag der BWI, seit etwa Anfang 2025 nicht öffentlich, seit 2026 offen auf gitlab.com (Projekt angelegt 2026-07-24) [Indiz]; Lizenz Apache 2.0 (einzelne Dateien laut `REUSE.toml` CC0 1.0 oder MIT; `LICENSES/` enthält zusätzlich CC-BY-SA 4.0) | TWIM; REPO (Projektmetadaten, `LICENSES/`, `REUSE.toml`) | 3, Entwicklungsgeschichte: 2 |
| I1 | nicht produktionsreif; öffentlicher Betrieb ausdrücklich nicht empfohlen; erster produktiver Release für Sommer 2027 geplant [Indiz]; Sicherheitsaudit vor Nutzung angekündigt [Indiz] | DOC (Einleitung, Deployment); FAQ („Is Arminius Ready for Production?“); TWIM | 3, Planung: 2 |
| I1 | BundesMessenger läuft heute auf Synapse [Indiz]; Arminius soll es ablösen [Indiz] | BUM-G (Synapse-Repos); BUM (Abschnitt Zwei) | 2 |
| I1 | Migration von anderen Homeservern geplant, eigenes Exportformat (JSONL, ohne Medien), MSC angekündigt [Indiz]; erleichtert einen Wechsel von Synapse zu Arminius oder des Betreibers | ADR-MIG; ADR-IDP (Desiderata 7); TWIM | 3, MSC: 2 |
| I2 | verteilter Monolith: Client-, Föderations-, Raum-, Admin- und SCIM-Komponente, einzeln skalierbar; eine gemeinsame PostgreSQL-Datenbank; interner Nachrichtenbus NATS JetStream; Betrieb auf Kubernetes per Helm Chart (noch nicht produktionsreif); Föderationsausgang nur mit genau einer Replik | ARCH; ADM (Helm Chart); FAQ | 3 |
| I2 | PostgreSQL und NATS werden nicht für den Produktivbetrieb mitgeliefert, nur für Tests; Telemetrie über OpenTelemetry | FAQ; ADM (Telemetry Export) | 3 |
| I5 | Multi-Mandantenfähigkeit von Nuss und Zuordnung von Nutzenden eines IdP zu mehreren Homeservern als Anforderung | ADR-IDP (Constraints 3, Desiderata 3) | 3 |

## Bezug zu Neo und ZaPuK

| Punkt | Aussage | Quellen | Stufe |
|---|---|---|---|
| Homeserver-Implementierung | Neo modelliert Synapse mit MAS und Keycloak als Proxy-IdP zur BundID; Arminius wäre eine Alternative aus der Bundesverwaltung mit anderem Anmeldemodell (Nuss statt MAS) | Neo `structurizr/model/backend.dsl`; ARCH (Nuss) | 3 |
| Getrennte Homeserver und Betreiber | Neo ADR-0001 und ADR-0002 trennen Homeserver und Betreiber für Privatpersonen und Behörden; für den Behörden-Homeserver käme Arminius in Frage [Annahme] | Neo ADR-0001, ADR-0002; ADR-IDP (Constraints 3) | 1 |
| Anhänge | Neo überträgt Anhänge als Matrix-Medien (`m.file` nach MSC3551 mit `mxc://`-URI); Arminius fehlt die Medien-Schnittstelle bisher [Indiz] | Neo `05_building_block_view.md` (Dateiereignisse); REPO | 3, fehlende Medien-Schnittstelle: 2 |
| Anbindung FIT-Connect | Neo erweitert das FIT-Connect-SDK um Matrix; eine Anbindung über Appservices setzt die noch fehlende Extension API voraus [Annahme] | Neo `03_context_and_scope.md`; FAQ | 1 |
| Name `neo` im Repo-Pfad | Der gitlab.com-Pfad lautet `bundesmessenger/backend/neo/arminius/`. Kein Hinweis auf einen Bezug zum FITKO-Projekt Neo [Indiz]: Im Repo kommen FITKO, ZaPuK, BundID und OZG nicht vor. Wahrscheinlich nur Namensgleichheit, weil „Neo“ für Matrix-Projekte wegen des Films naheliegt | REPO (URL; Fehlanzeige in Code und `docs/`) | 2 |

## Evidenzstufen der markierten Stellen

Arminius hat keine Spalte und keine Einträge in `existing_solutions.csv` oder `morph_box.csv`; es gibt daher keine markierten CSV-Stellen. Die markierten Aussagen dieser Datei, Stand 2026-12-11:

| Datei, Dimension | Aussage | Stufe | Begründung | Prüfweg |
|---|---|---|---|---|
| diese Datei, B1, P6 | Extension API nach Application Service API geplant | 2 | Zielaussage im FAQ, Komponente als nicht implementiert gekennzeichnet | Repo auf Appservice-Endpunkte und Konfiguration prüfen |
| diese Datei, B4, P8 | keine Medien-Schnittstelle | 2 | Rückschluss aus Fehlanzeige im Code | Complement-Blacklist (`nix/packages/complement_utils`) und Issues auf Media prüfen; bei BWI/Famedly nachfragen |
| diese Datei, P2 | BundID nur über OIDC-Proxy-IdP | 1 | keine Aussage in den Quellen | mit Neo-Team klären, ob Keycloak-BundID-Extension vor Nuss funktioniert |
| diese Datei, P2, P9 | pseudonyme MLS-Nutzende, Unlinkability | 2 | Ziel- und Anforderungsaussagen | Umsetzung in Nuss und Segimer nach Release Januar 2027 prüfen |
| diese Datei, Ü2 | MLS über Segimer, VS-NfD-Ziel | 2 | Herstellerankündigung | Segimer-Repo nach Veröffentlichung prüfen; BSI-Zulassungsstand erfragen |
| diese Datei, I1 | Entwicklung seit etwa 2 Jahren durch Famedly | 2 | Community-Beitrag (TWIM) | Vergabe- oder Vertragsunterlagen der BWI |
| diese Datei, I1 | produktiver Release Sommer 2027, Audit vorher | 2 | Planungsaussage | Releases und Tags im Repo verfolgen |
| diese Datei, I1 | BundesMessenger heute auf Synapse | 2 | Rückschluss aus Repo-Namen auf openCode; Helm Chart am 2026-12-11 wegen API-Drosselung nicht geprüft | `Chart.yaml` und `values.yaml` in `bwi/bundesmessenger/backend/helm-chart` lesen |
| diese Datei, I1 | MSC zum Migrationsformat | 2 | Ankündigung | matrix-spec-proposals nach MSC suchen |
| Bezug Neo, Betreiber | Arminius für Behörden-Homeserver | 1 | eigene Einschätzung | mit FITKO/BMDS und BWI klären |
| Bezug Neo, Anhänge | fehlende Medien-Schnittstelle | 2 | wie B4 | wie B4 |
| Bezug Neo, FIT-Connect | Appservice-Anbindung setzt Extension API voraus | 1 | eigene Einschätzung | Neo-Architektur (Appservice oder Client-SDK) mit Extension-API-Stand abgleichen |
| Bezug Neo, Pfad `neo` | kein Bezug zu FITKO Neo, wohl Namensgleichheit | 2 | Fehlanzeige bei gezielter Suche im Repo | nur bei Bedarf bei BWI nachfragen |
