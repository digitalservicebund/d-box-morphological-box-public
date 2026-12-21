# Digital Post (Dänemark): Quellen

Nachweise für die Spalte `Dänemark` in `existing_solutions.csv` und die Dänemark-Einträge in `morph_box.csv`. Evidenzstufen: Statt `[unverifiziert]` stehen hier und in den Dänemark-Einträgen der CSV-Dateien `[Indiz]` (Stufe 2) und `[Annahme]` (Stufe 1); unmarkierte Aussagen sind Stufe 3. `Fehlanzeige` heißt: in den Quellen gesucht, nicht gefunden.

Evidenzstufen (Spalte `Stufe`):

- **3 (Belegt / Primärquelle):** Gesetzestext oder Betreiberdokument, online im Volltext geprüft.
- **2 (Sekundär / Indiz):** Herstelleraussage, Pressemitteilung, Sekundärquelle, veraltete Angabe oder nur plausibler Rückschluss aus einer Primärquelle (logisch zwingende Rückschlüsse mit Wortlaut und Herleitung: Stufe 3, siehe `AGENTS.md`); `Fehlanzeige` bei gezielter Suche zählt als Indiz für eine negative Aussage.
- **1 (Annahme / Hypothese):** kein Beleg, nicht einmal ein Indiz; offen und zu prüfen.

Bei gemischten Zeilen steht zuerst die Stufe des belegten Teils, danach die Stufe des Teils, der in der Aussage mit `[Indiz]` oder `[Annahme]` markiert ist.

Abgerufen am 2026-11-16 und 2026-11-17, ergänzt am 2026-11-23 (TI, VIRK, FP), nur öffentlich zugängliche Seiten und Dokumente ohne Anmeldung. Lokale Kopien aller Hauptquellen und weiterer Primärquellen (abgerufen 2026-11-23) liegen in `Digital-Post-Daenemark/quellen/`, Übersicht in `Digital-Post-Daenemark/Digital-Post-Daenemark-Zusammenfassung.md`.

## Hauptquellen

| Kürzel | Quelle | Stufe |
|---|---|---|
| LBK | Bekendtgørelse af lov om Digital Post fra offentlige afsendere, LBK nr. 686 af 15. april 2021 (§§ 2–5, 7, 8, 10, 10 a, 10 b, 10 c), Retsinformation: <https://www.retsinformation.dk/eli/lta/2021/686>; lokal: `Digital-Post-Daenemark/quellen/recht-governance/LBK_2021-686_lov-om-digital-post.pdf` | 3 |
| BD | borger.dk, Hilfe zu Digital Post (Verschlüsselung, Benachrichtigung, Ausland, Konkurs, Todesfall, forkyndelse): <https://www.borger.dk/hjaelp-og-vejledning/hvad-har-du-brug-for-hjaelp-til/digital-post/Post>; lokal: `Digital-Post-Daenemark/quellen/betreiber/borger-dk_digital-post_hjaelp.md` | 3 |
| DP | Digitaliseringsstyrelsen, Digital Post (Plattformen): <https://digst.dk/it-loesninger/digital-post/>; lokal: `Digital-Post-Daenemark/quellen/betreiber/digst_digital-post_startseite.md` | 3 |
| OM | Digitaliseringsstyrelsen, Om løsningen: <https://digst.dk/it-loesninger/digital-post/om-loesningen/>; lokal: `Digital-Post-Daenemark/quellen/betreiber/digst_digital-post_om-loesningen.md` | 3 |
| PF | Digitaliseringsstyrelsen, Platforme til Digital Post: <https://digst.dk/it-loesninger/digital-post/om-loesningen/platforme/>; lokal: `Digital-Post-Daenemark/quellen/betreiber/digst_digital-post_platforme.md` | 3 |
| LEV | Digitaliseringsstyrelsen, Leverandører til Digital Post-løsningen: <https://digst.dk/it-loesninger/digital-post/om-loesningen/leverandoerer/>; lokal: `Digital-Post-Daenemark/quellen/betreiber/digst_digital-post_leverandoerer.md` | 3 |
| AS | Digitaliseringsstyrelsen, Afsender- og modtagersystemer: <https://digst.dk/it-loesninger/digital-post/anvendelse-for-offentlige-myndigheder/afsender-og-modtagersystemer/>; lokal: `Digital-Post-Daenemark/quellen/anbindung-technik/digst_digital-post_afsender-og-modtagersystemer.md` | 3 |
| KS | Digitaliseringsstyrelsen, Kontaktstruktur: <https://digst.dk/it-loesninger/digital-post/anvendelse-for-offentlige-myndigheder/kontaktstruktur/>; lokal: `Digital-Post-Daenemark/quellen/anbindung-technik/digst_digital-post_kontaktstruktur.md` | 3 |
| RET | Digitaliseringsstyrelsen, Rettighedsstyring: <https://digst.dk/it-loesninger/digital-post/anvendelse-for-offentlige-myndigheder/rettighedsstyring/>; lokal: `Digital-Post-Daenemark/quellen/anbindung-technik/digst_digital-post_rettighedsstyring.md` | 3 |
| VK | Digitaliseringsstyrelsen, Bliv visningsklient: <https://digst.dk/it-loesninger/digital-post/bliv-visningsklient/>; lokal: `Digital-Post-Daenemark/quellen/anbindung-technik/digst_digital-post_bliv-visningsklient.md` | 3 |
| TA | Digitaliseringsstyrelsen, Tilslutningsaftale for kommercielle visningsklienter: <https://digst.dk/it-loesninger/digital-post/bliv-visningsklient/tilslutningsaftale-for-kommercielle-visningsklienter/>; lokal: `Digital-Post-Daenemark/quellen/anbindung-technik/digst_digital-post_tilslutningsaftale-visningsklienter.md` | 3 |
| HU | Digitaliseringsstyrelsen, Hjælpeunivers „Send bedre Digital Post“ (MeMo): <https://digst.dk/it-loesninger/digital-post/hjaelpeunivers-send-bedre-digital-post/>; lokal: `Digital-Post-Daenemark/quellen/anbindung-technik/digst_digital-post_hjaelpeunivers-send-bedre-digital-post.md` | 3 |
| VT | frühere Version von `existing_solutions.csv` (Teamrecherche, keine Primärquelle) | 2 |
| TI | Digitaliseringsstyrelsen, Digital Post – Technical Integration v1.51, exportiert am 04.05.2026 (Kap. 6.9.3, 10.2.3, 10.8, 12.4, 13.1, Fehlercodes): <https://www.digitaliser.dk/Media/639071721293694222/Digital%20Post%20-%20Technical%20Integration%20v1.51.pdf>; lokal: `Digital-Post-Daenemark/quellen/anbindung-technik/digst_digital-post_technical-integration_v1.51_2026-05.pdf` | 3 |
| WP | Digitaliseringsstyrelsen, Whitepaper „Sikkerhed i Digital Post-løsningen“, März 2022 (Kap. 1.1, 2, 3.1.1, 3.1.3, 3.1.6, 3.2, 4.1, 4.2, 5.2), abgerufen am 2026-12-15, vollständig gelesen am 2026-12-21: <https://digst.dk/media/26670/whitepaper-sikkerhed-i-digital-post-loesningen.pdf>; lokal: `Digital-Post-Daenemark/quellen/anbindung-technik/digst_whitepaper-sikkerhed-digital-post_2022-03.pdf` | 3 |
| PB25 | Deloitte, ISAE-3000-Typ-2-Erklärung zu allgemeinen IT-Kontrollen von Netcompany für Digital Post, Berichtsjahr 2025, 20 S. (Abschnitt 3.8, 3.11, Kontrollen 7.1.1 und 10.1.2), abgerufen am 2026-12-21, keine lokale Kopie: <https://digst.dk/media/5zeh3h50/bilag-4-netcompany-2025-isae-3000-type-2-gik-digital-post-end-030326.pdf> | 3 |
| VIRK | Virk, Hjælp zu Digital Post für Unternehmen (MitID Erhverv, Rettighedsportal, Modtagersystem): <https://virk.dk/vejledning/virk-hjaelp/digital-post>; lokal: `Digital-Post-Daenemark/quellen/betreiber/virk_hjaelp_digital-post.md` | 3 |
| KFST | Konkurrence- og Forbrugerstyrelsen, Freigabe der Übernahme von e-Boks durch CataCap, 10.04.2025, abgerufen am 2026-12-15 (nicht für die Spalte `Dänemark` genutzt): <https://kfst.dk/media/v5jlh0fp/20250410godkendelse-paa-baggrund-af-en-forenklet-sagsbehandling-af-catacaps-erhvervelse-af-e-boks.pdf>; lokal: `Digital-Post-Daenemark/quellen/betreiber/kfst_godkendelse-catacap-e-boks_2025-04-10.pdf` | 3 |
| EBP | e-Boks als Produkt: Auszüge aus Entwicklerdokumentation, Nutzungsbedingungen und Produktseiten, abgerufen am 2026-12-15 (nicht für die Spalte `Dänemark` genutzt): <https://developer-api.e-boks.com/documentation/security>; lokal: `Digital-Post-Daenemark/quellen/betreiber/e-boks_auszuege-produkt.md` | 3, Werbeaussagen 2 |
| FP | Dansk Blindesamfund, Vordruck Vollmacht zur Befreiung von Digital Post, erwähnt Fjernprint-Ordnungen (Sekundärquelle): <https://blind.dk/wp-content/uploads/2023/10/Fuldmagt-til-anmodning-om-fritagelse-fra-digital-post.pdf>; lokal: `Digital-Post-Daenemark/quellen/betreiber/dansk-blindesamfund_fuldmagt-fritagelse-digital-post_2021-11.pdf` | 2 |
| BEK17 | Bekendtgørelse om forvaltning af Digital Post fra offentlige afsendere, BEK nr. 2017 af 29. oktober 2021 (§ 13): <https://www.retsinformation.dk/eli/lta/2021/2017>; lokal: `Digital-Post-Daenemark/quellen/recht-governance/BEK_2021-2017_forvaltning-digital-post.pdf` | 3 |
| BEK985 | Bekendtgørelse om fritagelse af juridiske enheder …, BEK nr. 985 af 7. august 2013 (§§ 8, 9): <https://www.retsinformation.dk/eli/lta/2013/985>; lokal: `Digital-Post-Daenemark/quellen/recht-governance/BEK_2013-985_fritagelse-juridiske-enheder.pdf` | 3 |
| MEMO | Digitaliseringsstyrelsen, MeMo Modelbeskrivelse v1.2 (`reply`, `replyByDateTime`, ReplyData): <https://www.digitaliser.dk/Media/638930946151204384/MeMo%20Modelbeskrivelse%20v1.2.pdf>; lokal: `Digital-Post-Daenemark/quellen/anbindung-technik/digst_memo-modelbeskrivelse_v1.2_2025-10.pdf` | 3 |

## Nachweise je Dimension

| Dimension | Aussage | Quellen | Stufe |
|---|---|---|---|
| B1 | Behörden brauchen ein Absender- und ein Empfangssystem; Versand und Empfang aus Fachsystemen wie Outlook und E-Akte (ESDH); Nachrichtenformat MeMo | AS; OM; HU | 3 |
| B2 | Versand über Distributionsdienstleister, Papier für befreite Empfänger aus demselben Versand (Fjernprint) [Indiz]; Digital Post weist nicht obligatorische Post an befreite Empfänger ab (`recipient.is.exempt`), Absendersystem kann den Befreiungsstatus vorher abfragen; bei nicht angeschlossenen Empfängern sorgt der Absender für Papierpost, Fjernprint nur für die Weiterleitung ungeöffneter Post an Unternehmen geregelt | TI Kap. 12.4.2, Fehlercodes; BEK17 § 13; BEK985 §§ 8, 9; FP | 3, Fjernprint: 2 |
| B3 | Adressierung an CPR- oder CVR-Nummer, ohne dass die Behörde ein eigenes Empfängerverzeichnis pflegt | OM | 3 |
| B4 | MeMo mit Auszeichnung von Antwortmöglichkeiten, Fristen, Terminen und Links zu Selbstbedienungslösungen | OM; HU; MEMO | 3 |
| B4 | Hauptdokument mit bis zu 10 weiteren Dokumenten (AdditionalDocuments / TechnicalDocuments); Formate nach Whitelist, z. B. PDF und HTML für das Hauptdokument | TI Kap. 10.2.3, 13.1 | 3 |
| P1 | E-Mail und SMS ohne klickbaren Link, Push in der Digital Post-App, Zeitfenster wählbar; Papier nur nach Befreiung | BD | 3 |
| P2 | MitID für Personen | BD | 3 |
| P2, P3 | MitID Erhverv für Unternehmen; Zugang zur Digital Post des Unternehmens zusätzlich über Rechteadministrator:in im Rettighedsportal | VIRK | 3 |
| P3 | Behörden verwalten Rechte von Mitarbeitenden und Partnern im Rettighedsportal, mindestens eine Rechteadministratorin bzw. ein Rechteadministrator | RET | 3 |
| P4 | Lese- und Schreibzugang für andere Personen; Insolvenzverwalter:in auf Anordnung des Gerichts für höchstens 90 Tage; Nachlassverwalter:in über das Rettighedsportal für Digital Post | BD | 3 |
| P5 | staatliche Clients borger.dk, Virk und Digital Post-App; private Clients e-Boks und mit.dk, von Digitaliseringsstyrelsen zugelassen; alle zeigen dasselbe Postfach | DP; OM; PF; LBK § 10 b | 3 |
| P6 | Unternehmen können Post über ein Modtagersystem in eigenen Systemen empfangen; diese Post ist dann nicht mehr in den Clients lesbar | VIRK; TI Kap. 12.4 | 3 |
| P7 | Behörde zeichnet Antwortmöglichkeiten aus; anlasslose Nachricht an sichtbare Kontaktpunkte der Kontaktstruktur; Behörden müssen Digital Post empfangen und beantworten können | OM; KS | 3 |
| P8 | Personen und Unternehmen können über Digital Post mit Behörden kommunizieren | LBK § 8; BD | 3 |
| P8 | Freitext (HTML-Hauptdokument eines Entwurfs) und Dateianhänge über die Clients; je Anhang höchstens 10 MB, je Nachricht höchstens 70 MB | TI Kap. 6.9.3, 10.2.3 | 3 |
| P9 | ein Postfach je CPR- oder CVR-Nummer, Zugang mit MitID über mehrere Clients; bei Tod gesperrt, Aufbewahrung 5 Jahre | OM; BD | 3 |
| Ü1 | asynchroner digitaler Brief | OM; LBK § 7 | 3 |
| Ü2 | verschlüsselte Übermittlung und Speicherung; Plattform prüft Inhalte und scannt sie auf Viren (Klartext auf der Plattform); Inhaltsdaten beim Lieferanten gespeichert und an private Clients vermittelt, daher keine Ende-zu-Ende-Verschlüsselung (Nachweis: `Digital-Post-Daenemark/Nachweis-keine-E2EE.md`); Verschlüsselungsschlüssel werden beim Lieferanten verwaltet, Zugang zu den Schlüsseln in der Produktionsumgebung nur mit Sicherheitsfreigabe | WP S. 4, 6, 8; TI PDF-S. 203, 256; BD; LBK §§ 10 b, 10 c; PB25 PDF-S. 10, 11, 14 | 3 |
| Ü3 | Nachricht gilt gesetzlich als vom angegebenen Absender stammend; Zugang mit MitID | LBK § 10 Nr. 2; BD | 3 |
| Ü4 | Bereitstellung an Behörde; Digital Post sendet je MeMo eine Geschäftsquittung (Business Receipt) an das Absendersystem, sobald die Nachricht validiert und bereit zur Zustellung in Postfach oder Empfangssystem ist (`COMPLETED`); Ereignisse zur Nachricht im Ereignisprotokoll abrufbar, u. a. erstes Öffnen einer forkyndelse | TI Kap. 7.2, 10.8, 12.4.2 | 3 |
| Ü4 | forenklet digital forkyndelse: Gericht wird beim Öffnen automatisch benachrichtigt; Aktivitätsprotokoll für Postfachinhaber:in | BD | 3 |
| Ü5 | keine Interoperabilität nach außen [Indiz]; Fehlanzeige in TI und den übrigen lokalen Quellen zu eDelivery, Peppol oder grenzüberschreitender Zustellung | TI; lokale Quellen | 2 |
| Ü6 | Virenprüfung von Anhängen beim Versand und im Client (`memo.infected`, `message.file.content.infected`, `scanState`); zulässige Dateiformate je Dokumenttyp per Whitelist; HTML-Dokumente gegen Whitelist validiert | TI Kap. 10.8.5, 13.1, Fehlercodes | 3 |
| I1 | Digitaliseringsstyrelsen als Betreiber; Netcompany, Fellowmind und Statens IT als Lieferanten für Entwicklung und Betrieb | LBK § 2; LEV | 3 |
| I2 | eine Postlösung, ein Postfach, alle Clients greifen auf dieselben Daten zu | LBK § 2; OM; PF | 3 |
| I3 | Behörden binden eigene Absender- und Empfangssysteme an, kein eigenes Postfach-Backend | AS | 3 |
| I4 | Eingang über Kontaktpunkte, Weiterleitung über Empfangssystem in Fachsysteme, Rechte im Rettighedsportal | KS; RET | 3 |
| I5 | private Clients nur mit Zulassung durch Digitaliseringsstyrelsen, Nachweis sicherheitstechnischer und technischer Anforderungen, Tilslutningsaftale | LBK § 10 b; VK; TA; OM | 3 |
| R1 | Kommunikation in beide Richtungen mit Rechtswirkung, auch für Entscheidungen | LBK §§ 7, 8, 10; OM | 3 |
| R2 | Pflicht für Personen ab 15 Jahren mit Wohnsitz in Dänemark und für juristische Einheiten mit CVR-Nummer; Befreiung durch die Kommune; freiwillige Teilnahme ohne Wohnsitz in Dänemark | LBK §§ 3–5; BD | 3 |
| R3 | Zugang, sobald die Nachricht für die Person abrufbar ist, auch in einem Client; forenklet digital forkyndelse der Gerichte, wirksam beim Öffnen oder Bearbeiten | LBK § 10 Nr. 1; BD | 3 |
| R4 | Behörden müssen Digital Post empfangen und beantworten können; Versand über Digital Post ist eine Kann-Bestimmung | OM; LBK § 7 | 3 |

## Evidenzstufen der markierten Stellen

Einordnung der früheren `[unverifiziert]`-Stellen, Stand 2026-11-23. Stufe 1 und 2 werden über den genannten Prüfweg geprüft.

| Datei, Dimension | Aussage | Stufe | Begründung | Prüfweg |
|---|---|---|---|---|
| `existing_solutions.csv`, B2 | Papier für befreite Empfänger aus demselben Versand (Fjernprint) | 2 | Fjernprint nur in Sekundärquelle (FP) erwähnt; laut TI weist Digital Post nicht obligatorische Post an Befreite ab, nach BEK17 § 13 und BEK985 § 9 sorgt der Absender für Papierpost; Fjernprint primär nur für Weiterleitung ungeöffneter Post (BEK985 § 8) | Anfrage Digitaliseringsstyrelsen; Sagsbehandlingsvejledning prüfen |
| `existing_solutions.csv`, B4 | Hauptdokument und Anhänge, z. B. PDF | 3 | MainDocument mit bis zu 10 AdditionalDocuments, PDF in der Format-Whitelist (TI) | – |
| `existing_solutions.csv`, P2 | MitID Erhverv für Unternehmen | 3 | VIRK | – |
| `existing_solutions.csv`, P3 | Unternehmen über MitID Erhverv | 3 | VIRK, mit Rechteadministrator:in im Rettighedsportal | – |
| `existing_solutions.csv`, P6 | Unternehmen empfangen Post in eigenen Systemen | 3 | Modtagersystem (VIRK; TI) | – |
| `existing_solutions.csv`, P8 | Freitext und Dateianhänge | 3 | Entwurf mit HTML-Hauptdokument und Anhängen über die Clients (TI) | – |
| `existing_solutions.csv`, Ü2 | keine Ende-zu-Ende-Verschlüsselung | 3 (bis 2026-12-15: 2) | früher als „abgeleitet“ vermerkt (Folgerung aus Speicherung beim Lieferanten und Vermittlung an private Clients); WP (S. 6) und TI belegen Inhaltsprüfung und Virenscan auf der Plattform, was Klartext dort voraussetzt, also zwingender Rückschluss; ausdrückliche Aussage des Betreibers fehlt, Wortlaut in `Digital-Post-Daenemark/Nachweis-keine-E2EE.md`; borger.dk verspricht dagegen, dass nur Person und Behörde lesen können | – |
| `existing_solutions.csv`, I4 | keine Ende-zu-Ende-Verschlüsselung | 3 | wie Ü2 | – |
| `existing_solutions.csv`, Ü4 | Bereitstellung an Behörde | 3 | Geschäftsquittung wird erzeugt, wenn die Nachricht validiert und bereit zur Zustellung in Postfach oder Empfangssystem ist (TI Kap. 10.8, lokal PDF-S. 189); am 2026-11-23 im Volltext geprüft | – |
| `existing_solutions.csv`, Ü6 | Virenprüfung und Format-Whitelist | 3 | Zelle war `?`, am 2026-11-23 aus TI (Kap. 10.8.5, 13.1, Fehlercodes) gefüllt | – |
| `existing_solutions.csv`, Ü5 | keine Interoperabilität | 2 | Fehlanzeige in TI | Anfrage Digitaliseringsstyrelsen |
| `morph_box.csv`, B2 Ausprägung 2 | Distributionsdienstleister, digital und Papier aus einem Versand (Dänemark) | 2 | wie B2 oben | wie B2 oben |
| `morph_box.csv`, B4 Ausprägung 2 | Dokumente als Anhang, z. B. PDF (Dänemark) | 3 | wie B4 oben | – |
| `morph_box.csv`, P6 Ausprägung 3 | offene API (Dänemark für Unternehmen) | 3 | Modtagersystem für Unternehmen (VIRK; TI); Anschluss setzt Registrierung voraus | – |
| `morph_box.csv`, P8 Ausprägung 1 | Freitext (Dänemark) | 3 | wie P8 oben | – |
| `morph_box.csv`, P8 Ausprägung 2 | Dateien als Anhang (Dänemark) | 3 | wie P8 oben | – |
| `morph_box.csv`, Ü2 Ausprägung 1 | keine Ende-zu-Ende-Verschlüsselung (Dänemark) | 3 | wie Ü2 oben | – |
| `morph_box.csv`, Ü4 Ausprägung 1 | Bereitstellung oder Zustellstatus an Behörde (Dänemark) | 3 | wie Ü4 oben | – |
| `morph_box.csv`, Ü5 Ausprägung 1 | keine Interoperabilität (Dänemark) | 2 | wie Ü5 oben | wie Ü5 oben |
| `morph_box.csv`, I4 Ausprägung 5 | keine Ende-zu-Ende-Verschlüsselung (Dänemark) | 3 | wie Ü2 oben | – |
