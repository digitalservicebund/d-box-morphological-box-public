# Digital Post (Dänemark): Zusammenfassung für die d-box

Wie Digital Post, die staatliche Postlösung Dänemarks nach dem Gesetz über Digital Post von öffentlichen Absendern, aufgesetzt ist: Betrieb, Anbindung, Recht. Eingeordnet nach den Zeilen von `morph_box.csv`. Die Zusammenfassung verweist auf die Quellen, statt sie zu wiederholen. Für Details den Pointer öffnen.

Stand: 2026-11-23. Grundlage ist `../Referenzen-Digital-Post-Daenemark.md`, ergänzt um Bekendtgørelser, die MeMo-Spezifikation, Leitfäden der Digitaliseringsstyrelsen und die Anlagen der Tilslutningsaftale. Alle Quellen liegen in `quellen/`, jeder Unterordner hat eine `_index.md` mit URL, Herausgeber, Datum und Inhaltsnotiz. Die Quellen sind dänisch, TI und MeMo englisch.

## Kennzeichnung

Wie in `../Referenzen-Digital-Post-Daenemark.md`:

- Ohne Kennzeichnung: Stufe 3, in einer Primärquelle im Volltext belegt.
- **[Indiz]**: Stufe 2, Sekundärquelle, nur plausibler Rückschluss aus einer Primärquelle (logisch zwingend: Stufe 3) oder Fehlanzeige nach gezielter Suche.
- **[Annahme]**: Stufe 1, kein Beleg.

## Kürzel für Quellen

Pfade relativ zu `quellen/`. Z. = Zeile der Markdown-Kopie, S. = PDF-Seite. Kürzel wie in `../Referenzen-Digital-Post-Daenemark.md`, neue Kürzel sind mit (neu) markiert.

| Kürzel | Datei | Inhalt |
|---|---|---|
| LBK | `recht-governance/LBK_2021-686_lov-om-digital-post.pdf` | Gesetz über Digital Post, konsolidiert 2021 |
| BEK17 (neu) | `recht-governance/BEK_2021-2017_forvaltning-digital-post.pdf` | Verwaltung der Digital Post, Befreiung von Personen, Papier durch den Absender (§ 13) |
| BEK985 (neu) | `recht-governance/BEK_2013-985_fritagelse-juridiske-enheder.pdf` | Befreiung von Unternehmen, Fjernprint für Weiterleitung (§ 8) |
| BEK19 (neu) | `recht-governance/BEK_2021-2019_dataansvar-offentlige-afsendere.pdf` | Digitaliseringsstyrelsen als Datenverarbeiter, Sicherheitsmaßnahmen |
| BEK331 (neu) | `recht-governance/BEK_2022-331_godkendelse-visningsklienter.pdf` | Zulassung privater Clients |
| BD | `betreiber/borger-dk_digital-post_hjaelp.md` | Hilfe für Personen |
| DP / OM / PF / LEV | `betreiber/digst_digital-post_startseite.md`, `…_om-loesningen.md`, `…_platforme.md`, `…_leverandoerer.md` | Betreiberseiten |
| TAL (neu) | `betreiber/digst_digital-post_tal-og-statistik.md` | Nutzungszahlen |
| VIRK | `betreiber/virk_hjaelp_digital-post.md` | Hilfe für Unternehmen |
| FP | `betreiber/dansk-blindesamfund_fuldmagt-fritagelse-digital-post_2021-11.pdf` | Vollmachtsvordruck, Sekundärquelle |
| TI | `anbindung-technik/digst_digital-post_technical-integration_v1.51_2026-05.pdf` | Kernspezifikation für Absender-, Empfangssysteme und Clients |
| WP (neu) | `anbindung-technik/digst_whitepaper-sikkerhed-digital-post_2022-03.pdf` | Whitepaper zur Sicherheit, März 2022 |
| RN (neu) | keine lokale Kopie; <https://digst.dk/media/5dsggmjh/notat-om-risici-ved-digitaliseringsstyrelsens-behandling-af-personoplysninger-som-databehandler.pdf>, abgerufen 2026-12-21 | Bilag C zur Datenschutz-Folgenabschätzung (DPIA), Version 1.2, November 2024, 36 S.: Risiken der Verarbeitung als Datenverarbeiterin |
| AB25 (neu) | keine lokale Kopie; <https://digst.dk/media/ps2ph3as/bilag-2-digitaliseringsstyrelsens-redegoerelse-om-tilsyn-med-behandling-af-personoplysninger-jf-bekendtgoerelserne-om-digital-post-i-2025.pdf>, abgerufen 2026-12-21 | Aufsichtsbericht der Digitaliseringsstyrelsen zur Verarbeitung von Personendaten in Digital Post 2025, August 2026, 23 S. |
| MB25 (neu) | keine lokale Kopie; <https://digst.dk/media/syfb0bfz/bilag-1-tilsynsrapport-for-departementalt-tilsyn-med-digsts-tilsyn-med-behandling-af-personoplysninger.pdf>, abgerufen 2026-12-21 | Tilsynsrapport 2026 des Ministeriumsdepartements über die Aufsichtspflicht der Digitaliseringsstyrelsen, Berichtsjahr 2025, 3 S. |
| PB25 (neu) | keine lokale Kopie; <https://digst.dk/media/5zeh3h50/bilag-4-netcompany-2025-isae-3000-type-2-gik-digital-post-end-030326.pdf>, abgerufen 2026-12-21 | Deloitte, ISAE-3000-Typ-2-Erklärung zu allgemeinen IT-Kontrollen von Netcompany für Digital Post, 2025, 20 S. |
| PG25 (neu) | keine lokale Kopie; <https://digst.dk/media/iqif0txx/bilag-3-netcompany-2025-isae-3000-type-2-gdpr-digital-post-end-030326.pdf>, abgerufen 2026-12-21 | Deloitte, ISAE-3000-Typ-2-Erklärung zu den Datenschutzkontrollen von Netcompany für Digital Post, 2025, 21 S. |
| MEMO (neu) | `anbindung-technik/digst_memo-modelbeskrivelse_v1.2_2025-10.pdf` | MeMo-Datenmodell |
| AS / KS / RET | `anbindung-technik/digst_digital-post_afsender-og-modtagersystemer.md`, `…_kontaktstruktur.md`, `…_rettighedsstyring.md` | Behördenanbindung |
| ADM / RETV (neu) | `anbindung-technik/digst_vejledning-administrativ-adgang_2026-09.pdf`, `…_vejledning-rettighedsportalen_v2.0_2026-08.pdf` | Leitfäden Administrativ Adgang und Rettighedsportal |
| HU | `anbindung-technik/digst_digital-post_hjaelpeunivers-send-bedre-digital-post.md` | MeMo-Auszeichnung |
| VK / TA | `anbindung-technik/digst_digital-post_bliv-visningsklient.md`, `…_tilslutningsaftale-visningsklienter.md` und `.pdf` | Zulassung privater Clients |
| UB04A (neu) | `anbindung-technik/digst_tilslutningsaftale-underbilag-04a-teknik-sikkerhed_2025-03.pdf` | Sicherheitsanforderungen an Clients |

## 1. Systembild

- Eine zentrale Postlösung der Digitaliseringsstyrelsen (LBK § 2, S. 1). Behörden senden über **Absendersysteme** und empfangen über **Empfangssysteme** (Modtagersystemer); ohne angeschlossenes Absendersystem kein Versand (AS Z. 10–18; ADM S. 13).
- Nachrichten im XML-Format **MeMo** mit Hauptdokument, bis zu 10 weiteren Dokumenten und Auszeichnungen wie `reply` und `replyByDateTime` (MEMO S. 9; TI Kap. 10.2.3, 13.1).
- Ein Postfach je CPR- oder CVR-Nummer; alle Clients greifen auf dieselben Daten im Hintergrundsystem zu (PF Z. 12): staatlich borger.dk, Virk, Digital Post-App, privat e-Boks und mit.dk (OM Z. 30–32).
- Unternehmen können statt der Clients ein eigenes Empfangssystem anschließen (VIRK Z. 390 ff.; TI Kap. 12.4).
- Schnittstellen: REST über mTLS mit OCES-Zertifikaten (TI S. 21); Zertifikate und TLS-Suites in TI-Anhang.
- Historie: Neue Lösung („NgDP“) seit 2022 nach Hjemtagelse von Datenverantwortung und Entscheidungskompetenz zur Digitaliseringsstyrelsen (LBK S. 1, Vorbemerkung zu Lov nr. 1941/2020; `betreiber/digst_digital-post_baggrund.md`). Umzug der Post beim Lieferantenwechsel nach BEK 2010/2020.

## 2. Betrieb, Governance, Teilnahme

- Betreiber Digitaliseringsstyrelsen; Netcompany (Entwicklung, Betrieb, Wartung), Fellowmind (Entwicklung), Statens IT (Teile des Betriebs) (LEV Z. 14–16).
- Datenschutz: Behörden sind für Inhalte verantwortlich, Digitaliseringsstyrelsen Datenverarbeiter (LBK § 2 a, S. 1; BEK19). Jährliche Aufsicht mit Revisionserklärungen (`recht-governance/digst_digital-post_tilsyn.md`).
- Rollenmodell: Behörden sind für Inhalte verantwortlich; die Digitaliseringsstyrelsen verarbeitet sie als Datenverarbeiterin nur „via instruks“ und hat „hverken indflydelse på, hvornår meddelelser er afsendt eller på indholdet“. Für Unternehmen speichert sie als Datenverarbeiterin; für Postfächer von Personen nicht, weil Personen nicht unter die DSGVO fallen und nach dem Empfang „de eneste med råde- og ejendomsret“ über ihre Post sind (WP S. 12).
- Standortpflicht: Die verarbeiteten Personendaten gelten als sicherheitsrelevant für den Staat (Datenschutzgesetz § 3 Abs. 9); sie werden nur auf Servern in Dänemark gespeichert (WP S. 13).
- Kontrollen statt Schlüsselhoheit der Nutzer: Lieferanten müssen ISO 27001 erfüllen, es gibt laufende Risikobewertung, Revisionserklärungen und Penetrationstests (WP S. 8–10); Handlungen des Lieferanten mit direktem Zugriff auf Komponenten stehen im Systemlog (WP S. 7). Die erste Risikobewertung stammt von externen Fachleuten und ist nicht veröffentlicht (WP S. 11).
- Datenschutz-Folgenabschätzung: Die Digitaliseringsstyrelsen hat 2021 mit Kammeradvokaten eine DPIA erstellt und 2024 neu bewertet. Veröffentlicht ist nur Bilag C (RN, Version 1.2, November 2024) mit acht Risiken der Verarbeitung als Datenverarbeiterin, vorgesehen als Hilfe für die Verantwortlichen: falscher Empfänger, Massenversand an falsche Empfänger, unbefugter Zugriff auf Unternehmenspostfächer, Komplexität, Fehler im Empfangssystem der Behörde, Datenverantwortung bei Zustellfehlern, Lese- und Schreibzugang, Datenanhäufung bei aufgelösten Unternehmen (RN S. 4, 11–24). Nach den Maßnahmen bleiben die Risiken mittel oder niedrig, Risiko 2 niedrig-mittel und Risiko 3 mittel-hoch (RN S. 5).
- Schlüsselverwaltung beim Lieferanten: Netcompany verwaltet Verschlüsselungsschlüssel durch die Kundenteams und Netcompany Operations auf den gemeinsamen Systemen (PB25 PDF-S. 11). Für den Zugang zu den Schlüsseln in der Produktionsumgebung von Digital Post verlangt die Digitaliseringsstyrelsen eine PET-Sicherheitsfreigabe (PB25 S. 10); wer Schlüssel verwaltet, braucht zusätzlich eine Freigabe der Stufe 3 („HEM“, Abkürzung im Bericht nicht erklärt) (PB25 Kontrolle 7.1.1, S. 14). Es gibt eine Richtlinie für den gesamten Lebenszyklus der Schlüssel; geprüft wurde, dass nur anerkannte Algorithmen genutzt werden, ohne Bemerkungen (PB25 Kontrolle 10.1.2, S. 17). Die Schlüssel liegen also beim Lieferanten, nicht bei den Nutzenden. Ob Netcompany damit Nachrichteninhalte entschlüsseln kann, sagt der Bericht nicht ausdrücklich **[Indiz]**: Zusammen mit der Klartextverarbeitung auf der Plattform ist es naheliegend.
- Aufsicht 2025: Die Digitaliseringsstyrelsen kommt zum Ergebnis, dass sie als Systemverantwortliche die Datenschutzregeln eingehalten hat; sie registrierte 3 Verletzungen des Schutzes personenbezogener Daten, die der Datatilsynet ohne Kritik abschloss (AB25 S. 3). Geprüft werden Organisation, Lieferantensteuerung und Verfahren anhand eines Kontrollkatalogs zu den Pflichten aus den Bekendtgørelser; Verschlüsselung erscheint dort nur im Wortlaut von BEK19 § 6 Abs. 2 als eine mögliche Maßnahme „alt efter, hvad der er relevant“ neben Protokollierung, Wiederherstellung und regelmäßiger Überprüfung (AB25 PDF-S. 12).
- Private Clients nur nach Zulassung und Tilslutningsaftale (LBK § 10 b; BEK331; VK; TA). Clients dürfen keine Daten der Lösung dauerhaft speichern (UB04A K-10, S. 6) und keine Kopie von MeMo oder Personendaten halten; nach Sitzungsende darf nichts bleiben (WP S. 13).
- Nutzung: 253.774.703 Nachrichten 2025; 2. Halbjahr 2026 95,6 % der Personen angeschlossen, 4,4 % befreit (TAL Z. 28, 33).

## 3. Identität und Adressierung

- Adressierung an CPR- bzw. CVR-Nummer, die Behörde pflegt kein Empfängerverzeichnis (OM Z. 21).
- Absendersystem kann vorab abfragen, ob Empfänger befreit sind oder NemSMS nutzen (TI Kap. 12.4.2, S. 241).
- Personen: MitID (BD). Unternehmen: MitID Erhverv, Zugang über Rechteadministrator:in im Rettighedsportal (VIRK Z. 40–48).
- Behörden: Kontaktstruktur als Adressbuch mit Kontaktpunkten, jeder Kontaktpunkt hängt an einem Empfangssystem (KS Z. 12–16).

## 4. Postfach und Konto

- Ein Postfach je CPR- oder CVR-Nummer, Zugang über mehrere Clients (OM; PF). Bei Tod gesperrt, Aufbewahrung 5 Jahre (BD).
- Lese- bzw. Lese- und Schreibzugang für Dritte, ersetzt keine Vollmacht (BD Z. 133–142).
- Für Unternehmen und Behörden Rechte im Rettighedsportal, u. a. „Skrive, besvare og videresende post“ (RETV S. 8; RET Z. 14).

## 5. Einordnung nach `morph_box.csv`

### Behörde

| Zeile | Digital Post |
|---|---|
| B1 Anbindung von Fachverfahren | Absender- und Empfangssysteme an der zentralen REST-Schnittstelle, Format MeMo; Anschluss in Administrativ Adgang (AS; ADM S. 13; TI Kap. 12.4). |
| B2 Zugang ohne Fachverfahren | Versand setzt ein Absendersystem voraus (ADM S. 13). Papier für befreite Empfänger liegt beim Absender (BEK17 § 13; BEK985 § 9); Digital Post weist nicht obligatorische Post an Befreite ab (TI S. 256). Fjernprint ist primär nur für die Weiterleitung ungeöffneter Post belegt (BEK985 § 8, S. 2); „Papier aus demselben Versand über Distributionsdienstleister“ bleibt **[Indiz]** (FP). |
| B3 Adressierung der Person / Organisation | CPR- oder CVR-Nummer, kein eigenes Verzeichnis (OM Z. 21). |
| B4 Inhalt an die Person / Organisation | MeMo mit Hauptdokument und bis zu 10 weiteren Dokumenten, Format-Whitelist (TI S. 245); Antwortmöglichkeit, Frist, Links zu Selbstbedienung (MEMO S. 9; HU Z. 10; OM Z. 22). |

### Person / Organisation

| Zeile | Digital Post |
|---|---|
| P1 Benachrichtigung | E-Mail, SMS, Push; SMS zwischen 10 und 18 Uhr (BD Z. 229–252). |
| P2 Authentifizierung | MitID, MitID Erhverv (BD; VIRK Z. 40). |
| P3 Organisationszugang | Rettighedsportal mit Rechteadministrator:innen (RET Z. 14; VIRK Z. 46–48; RETV). |
| P4 Vertretung | Lese- und Schreibzugang; Insolvenz- und Nachlassverwaltung (BD Z. 133–142). |
| P5 Clients | borger.dk, Virk, Digital Post-App, e-Boks, mit.dk (OM Z. 30–32; PF Z. 16–18). |
| P6 Anbindung eigener Systeme | Modtagersystem für Unternehmen (VIRK Z. 390 ff.; TI Kap. 12.4.3). |
| P7 Antwort und Erstkontakt | `reply` / ReplyData (MEMO S. 9, 29); anlasslos an Kontaktpunkte (KS). |
| P8 Inhalt an die Behörde | Freitext und Anhänge, je Anhang 10 MB (TI S. 114, 127). |
| P9 Postfach und Nutzerkonto | ein Postfach je CPR/CVR (OM; BD). |

### Übermittlung

| Zeile | Digital Post |
|---|---|
| Ü1 Modus | asynchron (LBK § 7; TI). |
| Ü2 Vertraulichkeit | Transport über mTLS (TI S. 21); Verschlüsselung als Sicherheitsmaßnahme genannt (BEK19 § 6, S. 3); borger.dk: Post „kann nie von anderen gelesen werden als dir und der Behörde“ (BD Z. 219). Gleichzeitig validiert die Plattform Inhalte und scannt Nachrichten auf Viren (WP S. 6; TI S. 203, 256) und stellt Inhalte über eine API allen Clients bereit (PF Z. 12); also keine Ende-zu-Ende-Verschlüsselung (zwingender Rückschluss, `Nachweis-keine-E2EE.md`). |
| Ü3 Echtheit | gesetzliche Absendervermutung (LBK § 10). |
| Ü4 Ereignisse und Bestätigungen | Business Receipt je MeMo, sobald validiert und bereit zur Zustellung in Postfach oder Empfangssystem (TI S. 189); Ereignisprotokoll, u. a. erstes Öffnen einer forkyndelse (TI S. 136). |
| Ü5 Interoperabilität mit Systemen außerhalb | keine **[Indiz]**: Fehlanzeige zu eDelivery, Peppol, SDG in allen lokalen Quellen. |
| Ü6 Malware-Prüfung | Virenprüfung (`virus.detected`, `memo.infected`) (TI S. 193, 201, 256); Format-Whitelist (TI S. 245). |

### Infrastruktur und Betrieb

| Zeile | Digital Post |
|---|---|
| I1 Betrieb und Governance | Digitaliseringsstyrelsen mit Lieferanten (LBK § 2; LEV). |
| I2 Datenhaltung und Versand | zentral, zentrales Archiv (PF Z. 12; `anbindung-technik/digst_tilslutningsaftale-bilag-04-…pdf` S. 6). |
| I3 Betriebsmodell für Organisationen | eigene Absender- und Empfangssysteme, kein eigenes Postfach-Backend (AS). |
| I4 Funktionspostfächer und interne Bearbeitung | Kontaktpunkte, Empfangssystem, Rettighedsportal (KS; RET; RETV); keine E2EE, wie Ü2. |
| I5 Aufnahme in den Verbund | private Clients nur nach Zulassung (LBK § 10 b; BEK331; TA). |

### Recht

| Zeile | Digital Post |
|---|---|
| R1 Schriftformersatz | Kommunikation mit Rechtswirkung in beide Richtungen (LBK §§ 7, 8, 10). |
| R2 Teilnahmepflicht | Pflicht ab 15 und für CVR-Einheiten, Befreiung über die Kommune (LBK §§ 3–5; BEK17; BEK985; BD Z. 22). |
| R3 Bekanntgabe und förmliche Zustellung | Zugang mit Abrufbarkeit (LBK § 10 Nr. 1); forenklet digital forkyndelse (BD; TI S. 136). |
| R4 Teilnahme der Behörden | Empfang und Antwort Pflicht, Versand Kann (OM Z. 16; LBK § 7). |

## 6. Widersprüche und offene Punkte

- **Verschlüsselung:** borger.dk verspricht, dass nur Person und Behörde die Post lesen können (BD Z. 219–223). Die TI beschreibt aber serverseitige Validierung und Virenprüfung der Inhalte und Bereitstellung über APIs an mehrere Clients. Das Whitepaper zur Sicherheit bestätigt Inhaltsprüfung und Virenscan aller Nachrichten auf der Plattform (WP S. 6). Damit liegt dort Klartext vor, was Ende-zu-Ende-Verschlüsselung ausschließt. Ausdrücklich sagt der Betreiber das nicht. Wortlaut: `Nachweis-keine-E2EE.md`.
- **Beweggründe für den Verzicht:** In den lokalen Primärquellen steht keine Begründung und keine Abwägung zu Ende-zu-Ende-Verschlüsselung (Fehlanzeige nach Durchsicht von LBK, BEK, WP, Tilslutningsaftale, TI und Betreiberseiten; das Whitepaper nennt „end-to-end“ nur für den E-Mail-Weg, WP S. 8). Die Designziele der Plattform sind belegt: Verteilung als Hauptzweck (WP S. 3), Inhaltsprüfung und Virenscan vor der Speicherung (WP S. 6), zentrales Archiv mit frei wählbaren Clients (Bilag 04 K-2), Quittungen und Ereignisprotokoll als Nachweis (WP S. 6–7). Vertraulichkeit sichern Rollenmodell, Standortpflicht und Kontrollen (Abschnitt 2). **[Indiz]** Diese Ziele und Kontrollen erklären, warum E2EE nicht vorgesehen ist; eine entsprechende Aussage des Betreibers gibt es nicht. Das Notat zur DPIA (RN) nennt Verschlüsselung nur einmal als Maßnahme gegen unbefugten Zugriff auf Unternehmenspostfächer („Stærk kryptering omkring alle komponenter“, RN PDF-S. 15); „end-to-end“, Klartext und Schlüssel kommen darin nicht vor, und der Zugriff des Betreibers oder der Lieferanten auf Inhalte ist kein eigenes Risiko (Netcompany nur als Beispiel für Unterauftragsverarbeiter in Risiko 4). Der Aufsichtsbericht 2025 (AB25) enthält ebenfalls keine Aussage zu Ende-zu-Ende-Verschlüsselung, zu Schlüsseln oder zum Zugriff des Betreibers auf Inhalte; Verschlüsselung steht dort nur im Wortlaut der Verordnung als mögliche Maßnahme (AB25 PDF-S. 12). Der Bericht des Ministeriums (MB25) und der Datenschutz-Prüfbericht (PG25) enthalten keine Begründung und nichts zu Verschlüsselung; der IT-Kontrollbericht (PB25) zeigt, dass Schlüssel beim Lieferanten verwaltet werden (Abschnitt 2), begründet aber ebenfalls nichts. Nicht eingesehen: die Hauptteile der DPIA (Suche am 2026-12-21 ohne Treffer; auf der Tilsyn-Seite ist nur das Notat verlinkt, **[Indiz]** dass sie nicht veröffentlicht sind), die interne Risikobewertung (WP S. 8, 11), das Anhörungsmaterial zu NgDP und der Aufsichtsbericht 2024 (beide per Suchtreffer-Adresse am 2026-12-21 mit 404 nicht abrufbar) und die Gesetzesmaterialien (L 47 2020/21).
- **Fjernprint:** FP und die frühere Tabelle beschreiben Papier aus demselben Versand. Nach BEK17 § 13 und BEK985 § 9 muss der Absender selbst für Papier sorgen, und Digital Post weist nicht obligatorische Post an Befreite ab (TI S. 256). Fjernprint ist primär nur für die Weiterleitung ungeöffneter Post an Unternehmen belegt (BEK985 § 8).
- **Rechtsstand:** LBK 686/2021 ist laut retsinformation.dk gültig; die Vorbemerkung nennt Teile mit Inkrafttreten auf Anordnung des Finanzministers (LBK S. 1). Die Inkraftsetzung ist nicht separat nachgewiesen.

## 7. Lücken

- Nicht gefunden: ausdrückliche Aussage, ob der Lieferant mit den von ihm verwalteten Schlüsseln Nachrichteninhalte entschlüsseln kann (Verwaltung der Schlüssel beim Lieferanten: PB25 S. 10, 11, 14; WP S. 8 nennt nur „stærk kryptering“), Aussage zur grenzüberschreitenden Zustellung, Sagsbehandlingsvejledning zu Fjernprint.
- Nicht abgerufen: weitere Anlagen der Tilslutningsaftale, MeMo-Nebendokumente, „Events In Event-log.xlsx“, Videos (media.videotool.dk gesperrt), Gesetzesmaterialien.
- Alle Hauptquellen der Referenzen-Datei waren abrufbar.

## 8. Verwandte lokale Quellen

- `../Referenzen-Digital-Post-Daenemark.md`: Nachweise je Dimension und Evidenzstufen.
- `../MUK/MUK-Zusammenfassung.md`: gleiche Struktur für das deutsche Organisationskonto.
