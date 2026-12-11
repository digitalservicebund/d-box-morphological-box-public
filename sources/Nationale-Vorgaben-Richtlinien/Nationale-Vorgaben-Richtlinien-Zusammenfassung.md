# Nationale Vorgaben und Richtlinien: Zusammenfassung für die d-box

Welche nationalen Vorgaben ein zentrales, bidirektionales Verwaltungspostfach (d-box) binden oder lenken: IT-Architekturrichtlinien (Bund, national, föderal), Beschlüsse des IT-Planungsrats, Veröffentlichungen des Föderalen IT-Architekturboards (FIT-AB) und des Föderalen IT-Standardisierungsboards (FIT-SB), das OZG-Änderungsgesetz mit seinen Folgeänderungen. Eingeordnet nach den Zeilen von `morph_box.csv`. Die Zusammenfassung verweist auf die Quellen, statt sie zu wiederholen. Für Details den Pointer öffnen.

Stand: 2026-12-11. Grundlage ist eine Webrecherche in fünf Teilen. Alle Primärquellen liegen in `quellen/`, jeder Unterordner hat eine `_index.md` (URL, Herausgeber, Datum, Inhaltsnotiz) und eine `_befunde.md` (Befunde mit Fundstellen, Relevanz je Dimension, offene Punkte). Quellen, die schon in `../BundID-ZBP/`, `../MUK/`, `../MJP/` oder `../ZaPuK/` liegen, sind dort nicht doppelt abgelegt, sondern referenziert. Belege je Dimension mit Kürzeln: `../Referenzen-Nationale-Vorgaben-Richtlinien.md`.

## Kennzeichnung

- Ohne Kennzeichnung: in einer Primärquelle im Volltext geprüft (Stufe 3).
- **[Indiz]**: Sekundärquelle, Pressemitteilung, Rückschluss aus einer Primärquelle, Fehlanzeige nach gezielter Suche (Stufe 2). Aussagen wie „erzwingt“, „schließt aus“, „begünstigt“ sind eigene rechtliche oder fachliche Ableitungen und daher [Indiz], soweit die Quelle die Folge nicht wörtlich anordnet.
- **[Annahme]**: ohne Beleg (Stufe 1).
- **Entwurf**: Status der Quelle (z. B. Föderale IT-Architekturrichtlinie v2.0, Branch `next`), keine Evidenzstufe. „Der Entwurf sieht X vor“ ist Stufe 3, dass X gilt, nicht.
- Keine Rechtsberatung.

## Unterordner

| Ordner | Thema | Kern |
|---|---|---|
| `quellen/architekturrichtlinie-bund/` | IT-Architekturrichtlinie Bund v6.2.1, Nationale IT-Architekturrichtlinie 1.0.1, OZSV, § 16a EGovG, § 44 BSIG, BSI-Mindeststandards | Was ein Bundesvorhaben verwaltungsintern binden muss |
| `quellen/it-planungsrat-beschluesse/` | Beschlüsse der 44., 47., 49., 50. und 51. Sitzung (alle 77 gesichtet, relevante abgelegt), Protokolle 44–50, Pressemitteilungen, Anlagen | Beschlusslage zu Postfach, D-Stack, Datenaustausch, Verbindlichkeit |
| `quellen/foederales-it-architekturboard/` | FIT-AB: Mandat, Beschlussliste bis 2026/14, Föderale IT-Architekturrichtlinie v1.9.0 und Entwurf v2.0, Leitlinien, EfA-Mindestanforderungen, ZaPuK-Foliensatz 32. Sitzung, API-Autorisierung | Föderale Architekturvorgaben und ZaPuK-Empfehlungen |
| `quellen/fit-sb/` | FIT-SB: IT-Staatsvertrag §§ 1–3, Einrichtung, Geschäftsordnung, Protokolle, FIT-Standards-Datensatz, OSCI/XTA-Beschlüsse, Fraunhofer-Studie B2G/G2G, D-Stack-Standards | Welche Standards verbindlich sind, Ablösung OSCI/XTA |
| `quellen/ozg-aendg/` | OZGÄndG (BGBl. 2024 I Nr. 245), Bundesrat-Drucksachen, Folgeänderungen 2026 (VwVfG §§ 3a–3c n. F., § 1a Abs. 5 und § 13 OZG, DIdG), ITSiV-PV, § 2 EGovG | Geltendes Recht für Postfach, Bekanntgabe, Schriftform |

## 1. Ergebnis in Kürze

1. **Das geltende Recht koppelt das Postfach an das Nutzerkonto.** „Das Postfach ist Bestandteil eines Nutzerkontos“ (§ 2 Abs. 7 S. 2 OZG); die Bekanntgabefiktion des § 9 OZG und der Siegel-Schriftformersatz des § 9a Abs. 6 OZG hängen daran. Eine vom Nutzerkonto entkoppelte d-box braucht eine Gesetzesänderung (`quellen/ozg-aendg/_befunde.md`, P9). Die Experimentierklausel § 13 OZG trägt sie nicht.
2. **Keine Behörde ist verpflichtet, ein zentrales Postfach zu nutzen.** B-2026/03-IT „strebt“ die Nutzung nur an, B-2026/18-IT Ziff. 5 verpflichtet die Länder nur für eID/EUDI-Wallet, FIT-Connect und NOOTS, nicht für das Postfach; Hessen stellt klar: keine Abschaltpflicht für Bestandssysteme. B-2026/40-IT bindet nur die Entwicklung des Basisdienstes, nicht die Behörden (`quellen/it-planungsrat-beschluesse/_befunde.md`, Abschnitt 2).
3. **ZaPuK ist als Lösung benannt, aber nicht beschlossen.** B-2026/40-IT (51. Sitzung) führt „Postfach D-Stack (ZaPuK)“ als IT-Lösung des Funktionsbausteins Postfach; FIT-AB 2026/12 empfiehlt den Aufbau auf ZaPuK-Basis. Betriebs- und Finanzierungsmodell sind zur 52. Sitzung (17.03.2027) fällig.
4. **Kein verbindlicher Standard schreibt einen Austauschstandard für ein Postfach vor.** OSCI und XTA 2 waren nie verbindlich, nur „Empfohlen (IT-PLR)“, und sollen nach B-2026/32-IT durch eine „Allgemeine Datenaustauschinfrastruktur“ im Plattformkern abgelöst werden (Roadmap zur 53. Sitzung). Die verbindlichen D-Stack-Standards (HTTPS, REST, openAPI, JSON, OAuth/OIDC, BSI-TR, ML-KEM) schließen Matrix nicht aus [Indiz]. Harter OSCI-Zwang besteht nur im Fachrecht der Justiz (ERVV).
5. **Ende-zu-Ende-Verschlüsselung ist politisch gewollt, aber nirgends verbindlich vorgeschrieben.** OZG-Begründung: Umstieg „nach Zurverfügungstellung entsprechender Haushaltsmittel“; VwVfG 2027: Transportverschlüsselung „im Regelfall ausreichend“. EfA-Mindestanforderungen RT5 (für EfA-Onlinedienste) verlangen Verschlüsselung bis zu einem behördlich definierten Endpunkt; der Entwurf der Föderalen IT-Architekturrichtlinie v2.0 würde Inhaltsverschlüsselung zusätzlich zu TLS zur MUSS-Regel machen.
6. **Die Föderale IT-Architekturrichtlinie ist über die OZSV rechtsverbindlich** für Systeme des übergreifenden Zugangs (§ 1 OZSV), mit Abweichungsmöglichkeit bis 31.03.2030 für Systeme, die bis Ende 2027 in Betrieb gehen. Ob die d-box darunter fällt, ist nicht ausdrücklich geregelt [Indiz: naheliegend]. Für den Bund als Betreiber gilt ohnehin die IT-Architekturrichtlinie Bund v6.2.1 (Selbstprüfung, keine Genehmigungspflicht).

## 2. Die Quellen im Einzelnen

### 2.1 IT-Architekturrichtlinien (`quellen/architekturrichtlinie-bund/`, `quellen/foederales-it-architekturboard/`)

- **Drei Ausprägungen** einer Richtlinie auf openCode: Nationale IT-Architekturrichtlinie 1.0.1 (Master, empfohlen), IT-Architekturrichtlinie Bund v6.2.1 vom 25.03.2025 (für die unmittelbare und mittelbare IT des Bundes „zur Anwendung vorgegeben“ durch den CIO Bund, gestützt auf einen Maßgabebeschluss des Haushaltsausschusses 2015) und Föderale IT-Architekturrichtlinie 1.9.0 (IT-PLR B-2025/17-IT). Die angekündigte Bundesversion 7.0 (Cloud, Betrieb, Souveränität, Schnittstellen) ist nicht erschienen. SAGA ist seit 2019 abgelöst.
- **Verbindlichkeit Bund:** Muss-Vorgaben verbindlich, Soll-Abweichungen mit dokumentierter Begründung; Prüfung durch die Behörde selbst, „explizit keine Genehmigungspflicht“; kein eigenes Ausnahmeverfahren. Ein IT-Rats-Beschluss zu v6.2.1 ist nicht nachweisbar [Indiz]. Zuständig ist seit dem Organisationserlass 2025 das BMDS [Indiz].
- **Für die d-box einschlägige Bundesvorgaben:** BITV-Barrierefreiheit (AV-05, Muss), Open Source mit Veröffentlichung auf openCode (AV-07, Soll; § 16a EGovG), Souveränität und Austauschbarkeit (AV-09, Muss), Ablösung paralleler Lösungen gleicher Funktion (GV-01-R3, Muss), Nutzungspflicht für Dienste der Dienstekonsolidierung und höchstens zwei parallele Lösungen je Basisdienst (FV-01, Soll), dokumentierte Schnittstellen (FV-02, Muss), Web-Zugriff statt Client-Integration (FV-09-R3, Soll), Protokolldaten für das BSI (TV-02-R3, Muss), Kryptografie nach BSI TR-02102 / TR-03116 und Schadprogrammabwehr (TV-08, Muss), IPv6 (TV-09, Muss), Cloud priorisieren und Bundescloud prüfen (TV-10). Dazu § 44 BSIG mit IT-Grundschutz und Mindeststandards (TLS 1.2/1.3).
- **Nicht geregelt** in der Bundesrichtlinie: BundID, Postfach, FIT-Connect, OSCI, Matrix, Ende-zu-Ende-Verschlüsselung [Indiz, Fehlanzeige].
- **Entwurf Föderale IT-Architekturrichtlinie v2.0** (Branch `next`, 20.11.2026, nicht beschlossen): API-First als MUSS, OpenAPI ≥ 3.1, API-Katalog; FIT-Connect für Antragsdaten länderübergreifender Onlinedienste; Inhaltsverschlüsselung zusätzlich zu TLS bis zum Fachverfahren mit V-PKI-Zertifikaten; Systeme mit Daten über eine große Zahl an Individuen „MÜSSEN so ausgestaltet sein, dass staatliche Eingriffe zum Nachteil der betroffenen Personen nicht möglich sind“; BundID, eID oder EUDI-Wallet bzw. MUK als Mindestanbindung; die Postfachpflicht der EfA-Mindestanforderungen (NK1) entfällt [Indiz: Abgleich]; KERN-Designsystem.
- **Spannungen:** E2EE gegenüber FV-09 (serverbasiert), TV-02-R3 (Protokolldaten für das BSI) und TV-08 (Schadprogrammabwehr); keine Quelle löst sie auf. Ob die Matrix-Kryptografie (Olm/Megolm, MLS) TR-02102 entspricht, ist offen [Annahme].
- **Geplant:** Referentenentwurf zur Neuordnung der Bundes-IT (ITZBund als Anstalt beim BMDS ab 2028, gesetzliche Nutzungspflicht für ITZBund-Basisdienste, § 2 Abs. 3 ITZBundG-E), nur über die Bitkom-Stellungnahme belegt [Indiz].

### 2.2 Beschlüsse des IT-Planungsrats (`quellen/it-planungsrat-beschluesse/`)

| Sitzung | Beschlüsse mit d-box-Bezug | Kern |
|---|---|---|
| 44., 19.06.2024 | 2024/28; 2024/21, 26, 35, 37 | Auftrag Zielarchitektur zur Konsolidierung der Postfächer mit Ziel E2EE und einheitlichen Schnittstellen; Protokollnotizen Bayern („ggf. auch mehr als eine Lösung“) und Bremen (MUK-Postfach absichern); Rahmenkonzept FIT-AM 2.0; Finanzierung Governikus (OSCI/XTA) |
| 47., 26.06.2025 | 2025/28; 2025/24, 25, 22 | ZaPuK v1.0 „begrüßt“, Phase II an FITKO, Rechtsgrundlage und Finanzierung bis zur 50. Sitzung; Einvernehmen zur OZSV; Reifegradmodell 2.0 (Bescheid ins Postfach des Nutzerkontos); Projekt API-Autorisierung |
| 49., 18.03.2026 | B-2026/03, 04; 01, 02, 08 | Postfach Teil des Plattformkerns, Nutzung nur „angestrebt“; D-Stack-Standards verbindliche Grundlage der D-Stack-Lösungen; Bund kündigt Rechtsverordnung an (nicht gefunden [Indiz]); Funktionsbaustein „Postfach und Interaktion (G2C)“ |
| 50., 17.06.2026 | B-2026/18; 14, 15, 16, 17, 19, 21, 26 | Bund fachlich verantwortlich für „Postfach/ Benachrichtigung (ZaPuk)“, ohne Finanzierungszusage und ohne Anbindungspflicht; Protokollnotizen: Bayern fordert „wirtschaftliche Neubewertung“ von ZaPuK und hält das ELSTER-Postfach für nicht ablösbar, Schleswig-Holstein lehnt Einzelanbindung kommunaler Fachverfahren ab, Hessen: keine Abschaltpflicht; API-Sicherheitsvorgaben zur Kenntnis; NOOTS-Anschlussbedingungen |
| 51., 25.11.2026 | B-2026/43, 40, 32, 31; 36, 38, 44, 46, 49, 50, 52 | Phase II abgeschlossen, Programmverantwortung Bund; „Postfach D-Stack (ZaPuK)“ als Lösung, Funktionsbausteine „verbindlich zu berücksichtigen“; Roadmap zur Ablösung von OSCI/XTA bis zur 53. Sitzung; MUK-Entwicklungsmittel bis zur Postfach-Entscheidung zurückgehalten; Governikus-Folgevertrag. Protokoll noch nicht veröffentlicht |

- **Verbindlichkeitsbegriffe:** Beschluss mit Bund und 11 Ländern (§ 1 Abs. 7 IT-StV), Empfehlung mit einfacher Mehrheit, Standard nach § 2 IT-StV (nicht § 3, der das Verbindungsnetz regelt). Keiner der Beschlüsse mit d-box-Bezug ist als Standard nach § 2 IT-StV gefasst. Unmittelbar bindende Beschlüsse brauchen die Zustimmung der betroffenen Mitglieder (GO § 7 Abs. 2 S. 4).
- **Entwicklungslinie:** Auftrag (2024/28) → v1.0 und Programmstart (2025/28) → Basisdienst im D-Stack (B-2026/03, 04) → Bundesverantwortung ohne Finanzierung (B-2026/18) → Abschluss Phase II, ZaPuK als Lösung benannt (B-2026/43, 40). Die nach 2025/28 Ziff. 6 bis zur 50. Sitzung fällige Klärung von Rechtsgrundlage und Finanzierung ist auf die 52. Sitzung verschoben [Indiz].

### 2.3 Föderales IT-Architekturboard (`quellen/foederales-it-architekturboard/`)

- **Rolle:** berät IT-PLR und AL-Runde, legt Vorlagen vor; seine ZaPuK-Beschlüsse sind Empfehlungen. Architekturrelevante IT-PLR-Vorlagen, ausdrücklich auch zu Basiskomponenten, erfordern seine Einbindung. Eigene verbindliche Vorgaben nur im vom IT-PLR gesteckten Rahmen; rechtsverbindlich wird nur die Föderale IT-Architekturrichtlinie über § 1 OZSV.
- **FIT-AB 2026/12 (15.09.2026):** empfiehlt ZaPuK als Basis des Funktionsbausteins „Postfach und Interaktion“, Phase III „unter Koordination des Bundes“, zentrales Frontend in Bundesportal und Deutschland-App, Matrix-Backends für Privatpersonen und Organisationen „in voneinander unabhängigen Betriebsorganisationen“, FIT-Connect-SSP als Rollout-Infrastruktur. **Neu:** Der Beschlussvorschlag nannte als Träger noch Bund (Privatpersonen) und FITKO (Organisationen) (Foliensatz 32. Sitzung S. 25); der Beschluss nennt keine Träger mehr.
- **Beschluss vom 17.11.2026:** schließt ZaPuK Phase 2 im FIT-AB ab, nur über einen Vermerk in einem openCode-Issue belegt; Wortlaut nicht veröffentlicht [Indiz].
- **Geltende Vorgaben:** Föderale IT-Architekturrichtlinie 1.9.0 (Marktstandards, Open Source vorziehen, Web-Zugriff, BSI-Kryptografie, TR Portalverbund); EfA-Mindestanforderungen v2.0 (NK1: interoperables Nutzerkonto „Authentifizierung und Postfach“, NK2: Organisationskonto, RT4: Antragsdaten über OSCI/XTA oder FIT-Connect, RT5: E2EE bis zu einem behördlich definierten Endpunkt mit V-PKI); Leitlinien v1.0 (Offenheit von Basiskomponenten für konkurrierende Dienste Dritter, technikneutrale Gesetze).
- **API-Autorisierungsinfrastruktur:** nennt Postfächer ausdrücklich als Basisdienste mit einheitlich autorisierten APIs, Profil FAPI 2.0 mit DPoP; Verbindlichkeit wird zur 52. Sitzung vorbereitet.

### 2.4 FIT-SB (`quellen/fit-sb/`)

- **Rolle:** seit 2024/05 (43. Sitzung, 20.03.2024) in zweijähriger Erprobung; beschließt Empfehlungen selbst, verbindliche Standards nur der IT-PLR nach § 2 Abs. 2 IT-StV auf FIT-SB-Empfehlung. Produkte wie FIT-Connect (und ZaPuK) sind keine FIT-Standards; ihre Schnittstellen pflegt das Produktmanagement. Seit B-2026/03-IT schreibt das FIT-SB die D-Stack-Standards gemeinsam mit dem BMDS fort. Vorsitz geht mit B-2026/33-IT an Mecklenburg-Vorpommern.
- **Standards mit d-box-Bezug:** OSCI-Transport 1.2 und XTA 2 „Empfohlen (IT-PLR)“, zur Ablösung bestimmt; verbindlich laut Plattform XDatenfelder, XProzess, XZuFi, xdomea, String.Latin (DIN 91379), ODF ab 2027 (nicht einzeln gegen die Beschlusstexte geprüft); D-Stack-Standards verbindlich für D-Stack-Lösungen. Kein FIT-Standard und keine Bedarfsmeldung zu Postfach, Bekanntgabe, Nutzerkonten, OIDC/SAML/eIDAS oder Matrix [Indiz, Fehlanzeige].
- **Fraunhofer-IESE-Studie (Anlage zu B-2026/32-IT):** OSCI bewährt, XTA 2 mit „deutlichen Defiziten“, Ursache vor allem fragmentierte Governance; ZaPuK und Matrix „in Summe als angemessen“, aber nicht vollständig bewertbar; Matrix ohne native Postfachverwaltung und Nichtabstreitbarkeit; Brückenlösungen für die Übergangszeit (XTA-Server mit Matrix oder FIT-Connect als Transport).

### 2.5 OZG-Änderungsgesetz und Folgeänderungen (`quellen/ozg-aendg/`)

- **Gang:** Bundesrat verweigert am 22.03.2024 die Zustimmung, Vermittlungsausschuss (Einwilligungsfiktion für alle Nutzerkonten, vierter Tag), Zustimmung am 14.06.2024, verkündet 23.07.2024 (BGBl. 2024 I Nr. 245), in Kraft seit 24.07.2024; der „vierte Tag“ in § 9 gilt seit 01.01.2025.
- **Folgeänderungen 2026:** VwVfG §§ 3a–3c n. F. ab 01.07.2027 (elektronisches Dokument wahrt die Schriftform, „sichere Übermittlungswege“ per Verordnung; De-Mail-Zustellung gestrichen); § 1a Abs. 5 OZG (gemeinsames Verwaltungsportal bis Ende 2027); § 13 OZG (Experimentierklausel für den EUDI-Wallet-Probebetrieb); DIdG (§ 3 Abs. 1 OZG n. F.: Bürgerkonto, eID oder EUDI-Wallet, Bürgerkonto „stets gewährleistet“; Bundesrat stimmte am 20.11.2026 zu, Verkündung nicht gefunden [Indiz]).
- **Kernnormen:** § 2 Abs. 5 und 7 (Nutzerkonto mit Postfach, „vorgangsbezogen“, „senden und empfangen“), § 3 (Bürgerkonto freiwillig; Organisationskonto für anbietende Stellen Pflicht; Katalog der Identifizierungsmittel), § 5 mit ITSiV-PV (Postfach ausdrücklich prüfpflichtig: Pentest, Webcheck, jährliche Eigenerklärung), § 6 (Interoperabilitätsstandards per Verordnung, Frist 31.12.2026, nicht erlassen [Indiz]), § 8 (Postfachreferenz, Kommunikationsinhaltsdaten, Löschung nach zwei Jahren Inaktivität), § 9 (Bekanntgabe am vierten Tag nach Bereitstellung, Nachweis der Bereitstellung, Benachrichtigungspflicht), § 9a (Schriftformersatz über Formular bzw. Siegel an das Postfach eines Nutzerkontos).
- **Ende-zu-Ende-Verschlüsselung** steht nur in der Begründung, abhängig von Haushaltsmitteln.

## 3. Wirkung je Dimension

Kurzfassung; Belege und Stufen je Zeile in `../Referenzen-Nationale-Vorgaben-Richtlinien.md`. „Erzwingt“, „schließt aus“, „begünstigt“ sind, soweit nicht wörtlich angeordnet, Ableitungen [Indiz].

| Dimension | Wirkung der nationalen Vorgaben |
|---|---|
| B1 Anbindung von Fachverfahren | begünstigt offene, dokumentierte API und SDK, FIT-Connect-SSP (FIT-AB 2026/12); XTA wird abgelöst; Anbindung über Landes-Infrastruktur statt Einzelanbindung (PN Schleswig-Holstein); einheitliche API-Autorisierung (FAPI 2.0) in Vorbereitung; verbindliche Schnittstelle nur per VO nach § 6 Abs. 1 Nr. 3 OZG möglich, nicht erlassen |
| B2 Zugang ohne Fachverfahren | keine Vorgabe; Organisationskonto für anbietende Stellen Pflicht (§ 3 Abs. 3 OZG) |
| B3 Adressierung | Postfachreferenz als Datum des Nutzerkontos, Übermittlung auf Veranlassung (§ 8 OZG) begünstigt Adresse aus dem Antrag; Verzeichnis und anlasslose Erstansprache ohne Rechtsgrundlage; DVDV nur Betriebssicherung |
| B4 Inhalt an die Person / Organisation | bekanntzugebender VA muss speicherbar sein (§ 9 Abs. 1 S. 3 OZG); qualifiziertes Siegel begünstigt (§ 9a Abs. 6 OZG, § 2a EGovG) |
| B5 Formate und Nachweise | verbindlich JSON, XML, ODF, PDF/UA (D-Stack), XDatenfelder/XProzess, DIN 91379; PDF/A nicht vorgeschrieben; Nachweise über NOOTS bzw. EUDI-Wallet |
| P1 Benachrichtigung | Pflicht bei Bekanntgabe nach § 9 OZG und § 41 Abs. 2a VwVfG, „keine“ damit unvereinbar; E-Mail und Mobilnummer dürfen verarbeitet werden |
| P2 Authentifizierung | Katalog § 3 Abs. 4 OZG (eID, ELSTER, eIDAS-notifiziert), mit DIdG EUDI-Wallet; OIDC/OAuth als D-Stack-Standard; Entwurf v2.0: BundID/eID/EUDI-Wallet bzw. MUK als Mindestanbindung; Lücke „hoch“ im Organisationskonto |
| P3 Organisationszugang | Rollen und Handlungsbefugnis im Organisationskonto (§ 8 Abs. 2 OZG), Access Management (FV-08) sprechen gegen geteilte Zugangsdaten; Bayern warnt vor zwei Postfächern für Unternehmen |
| P4 Vertretung / P10 Nachweis und Ende | Abruf durch Bevollmächtigte (§ 9 Abs. 1 OZG); Vertretung im Bürgerkonto nur „künftig“ angekündigt, Datengrundlage fehlt |
| P5 Clients | barrierefrei nach BITV (Muss); Web-Zugriff begünstigt (FV-09, Soll); zentrales Frontend in Bundesportal und D-App (FIT-AB 2026/12); gemeinsames Verwaltungsportal bis Ende 2027 (§ 1a Abs. 5 OZG); Offenheit für Clients Dritter (FIT-AB-Leitlinien) |
| P6 Anbindung eigener Systeme | dokumentierte offene API (FV-02, Muss); API-First als MUSS im Entwurf v2.0; Unternehmensleistungen nach Bundesrecht ab 2030 ausschließlich elektronisch (§ 1a Abs. 1 OZG) |
| P7 Antwort und Erstkontakt | Rückkanal erzwungen („senden und empfangen“, § 2 Abs. 7 OZG); Erstkontakt durch „vorgangsbezogen“ nicht ausdrücklich gedeckt |
| P8 Inhalt an die Behörde | Schriftformersatz nur über Online-Formular (§ 9a Abs. 5 OZG); ab 07/2027 elektronisches Dokument, „elektronische Form“ nur über sicheren Übermittlungsweg per VO |
| P9 Postfach und Nutzerkonto | geltendes Recht erzwingt Kopplung (§ 2 Abs. 7 S. 2 OZG); Entkopplung braucht Änderung von §§ 2, 8, 9, 9a OZG, § 122a AO, § 130a ZPO; FIT-AB und ZaPuK entkoppeln; Entwurf v2.0 streicht die Postfachpflicht |
| Ü1 Modus | Abrufmodell (§ 9 OZG) begünstigt asynchronen Brief; Studie: ZaPuK asynchron mit „Bausteinen“, synchron nein |
| Ü2 Vertraulichkeit | nichts erzwungen; E2EE begünstigt (2024/28, OZG-Begründung, EfA RT5, FIT-AB 2026/12); Entwurf v2.0 würde Inhaltsverschlüsselung zusätzlich zu TLS und Schutz vor staatlichen Eingriffen verlangen; BSI-TR, ML-KEM; Spannung zu BSI-Protokolldaten und Malware-Prüfung |
| Ü3 Echtheit | qualifiziertes Behördensiegel begünstigt (§ 9a Abs. 6 OZG, § 3b VwVfG n. F., § 371a ZPO); V-PKI-Zertifikate (EfA RT5); Nichtabstreitbarkeit bei Matrix laut Studie eine Lücke |
| Ü4 Ereignisse und Bestätigungen | Bereitstellungsnachweis mit Zeitpunkt und Abrufzeitpunkt erzwungen (§ 9 OZG); Protokollierung nach BSI-Mindeststandard |
| Ü5 Interoperabilität mit Systemen außerhalb | Brücken OSCI–Matrix–FIT-Connect für die Übergangszeit (Studie, FIT-AB-Foliensatz); Justiz bleibt bei OSCI (ERVV); EU-Zustelldienstadresse speicherbar (§ 8 Abs. 5 OZG) |
| Ü6 Malware-Prüfung | Schadprogrammabwehr Muss (TV-08), Ort offen; Verhältnis zu E2EE ungeregelt |
| Ü7 Austauschstandard | kein Pflichtstandard; OSCI/XTA abgewertet (B-2026/32-IT); Matrix vereinbar mit D-Stack-Standards [Indiz] und von FIT-AB 2026/11, 2026/12 begünstigt; Marktstandards und offene Standards verlangt; Gateways in der Übergangszeit realistisch |
| I1 Betrieb und Governance | Bund programmverantwortlich (B-2026/18, 43), Portfolio-Board, getrennte Betriebsorganisationen (FIT-AB 2026/12), Träger offen; für den Bund Dienstekonsolidierung, Bundescloud, höchstens zwei parallele Lösungen; private Betreiber im OZG nicht vorgesehen |
| I2 Datenhaltung und Versand | Löschung des Bürgerkontos nach zwei Jahren Inaktivität (§ 8 Abs. 7 OZG), Verantwortlichkeit bei föderierten Backends zuzuweisen; Mandantentrennung (FV-08) |
| I3 Betriebsmodell für Organisationen | für Bundesbehörden Minimalanbindung begünstigt (FV-01), eigenes Backend wäre Soll-Abweichung; zentrale Organisations-Backends mit SSP/SDK (FIT-AB 2026/12) |
| I4 Funktionspostfächer und interne Bearbeitung | außerhalb der FIT-AB-Zuständigkeit; Bundesclient (FV-04), Access Management |
| I5 Aufnahme in den Verbund | ITSiV-PV-Prüfungen für jedes angebundene Backend, rein vertragliches Modell genügt nicht; NOOTS-Anschlussbedingungen als Vorbild; FIT-Connect-SSP als Anbindungsinfrastruktur; verbindliches Profil über FIT-SB / D-Stack-Standards |
| R1 Schriftformersatz | heute nur Formular (§ 9a Abs. 5) und Siegel an das Nutzerkonto-Postfach (§ 9a Abs. 6); ab 01.07.2027 §§ 3a–3c VwVfG n. F., d-box müsste als sicherer Übermittlungsweg per VO festgelegt werden |
| R2 Teilnahmepflicht | Pflicht für Personen ausgeschlossen (Bürgerkonto freiwillig); Einwilligungsfiktion mit Opt-out je Verwaltungsleistung; Unternehmen: ausschließlich elektronisch ab 2030 nach Bundesrecht begünstigt |
| R3 Bekanntgabe und förmliche Zustellung | Fiktion vierter Tag nur für Postfach eines Nutzerkontos; förmliche Zustellung über die d-box ohne Rechtsgrundlage, De-Mail-Zustellung gestrichen; Bericht nach § 9 Abs. 2 OZG nicht gefunden |
| R4 Teilnahme der Behörden | freiwillig; Organisationskonto für anbietende Stellen Pflicht; keine Pflicht, Post über das Postfach zu versenden (§ 9 Kann-Regel); Pflicht bräuchte Aufnahme in B-2026/18-IT Ziff. 5, Gesetz oder Staatsvertrag; Standard über § 6 Abs. 3 OZG durchsetzbar |

## 4. Widersprüche und Abweichungen

- **Inkrafttreten der Einwilligungsfiktion:** nach Art. 9 OZGÄndG am 24.07.2024, das ZaPuK-Rechtsgutachten schreibt „seit Beginn des Jahres 2025“ (`quellen/ozg-aendg/_befunde.md`, offener Punkt 1).
- **EfA NK1 gegenüber Entwurf v2.0:** Die geltenden EfA-Mindestanforderungen verlangen ein Nutzerkonto mit Postfach; der Entwurf v2.0 fordert nur noch Authentifizierung.
- **FIT-AB 2026/12:** Vorschlag mit Trägern (Bund, FITKO) gegenüber Beschluss ohne Träger.
- **OSCI auf der FIT-Standards-Plattform:** „Empfohlen (IT-PLR)“ mit Verweis auf 2022/03, der Beschlusstext stellt nur die Eignung „als Ausgangspunkt“ fest.
- **Rechtsgrundlage für Standards:** § 2 IT-StV, nicht § 3 (§ 3 regelt das Verbindungsnetz). Der Rechercheauftrag ging von § 3 aus.
- **Föderale Ländervorbehalte:** Bayern (2024 und 2026), Schleswig-Holstein und Hessen gegenüber dem Konsolidierungsziel von 2024/28 und 2025/28.
- **Zwei Fassungen der API-Autorisierung:** FIT-AB-Kurzfassung 08.05.2026 (57 S.) und IT-PLR-Anlage 29.05.2026 (64 S.), beide abgelegt.

## 5. Lücken und offene Punkte

- Protokoll der 51. IT-PLR-Sitzung, FIT-SB-Protokolle ab der 14. Sitzung, Unterlagen der 33. FIT-AB-Sitzung (Beschluss 17.11.2026): nicht veröffentlicht.
- Rechtsverordnungen nach § 6 Abs. 1 Nr. 3 OZG (Interoperabilitätsstandards, Frist 31.12.2026), § 3 Abs. 1 S. 3 OZG, § 3c VwVfG n. F. (vor 01.07.2027 nötig) und die zu B-2026/03-IT angekündigte Verordnung: nicht gefunden [Indiz].
- Bekanntmachung der Föderalen IT-Architekturrichtlinie 1.9.0 im Bundesanzeiger (§ 1 Abs. 2 OZSV) und Anwendbarkeit der OZSV auf die d-box: nicht belegt.
- DIdG-Verkündung, Bekanntmachung nach § 12 Abs. 1 S. 2 OZG (Fristbeginn Länderkonten), Bericht nach § 9 Abs. 2 OZG: nicht gefunden.
- 52. Sitzung (17.03.2027): Betriebs- und Finanzierungsmodell Postfach, Meilensteinplanung, Verbindlichkeit der API-Sicherheitsvorgaben. 53. Sitzung (16.06.2027): Roadmap Datenaustauschinfrastruktur, Wallet-Governance. Verhältnis der Datenaustauschinfrastruktur zu FIT-Connect, NOOTS und ZaPuK ist offen.
- Fähigkeitenlandkarte zu B-2026/40-IT (nur Hinweis auf Open CoDE), Anlage zu B-2026/15-IT: nicht veröffentlicht.
- Nicht abrufbar: cio.bund.de (leitet auf digitale-verwaltung.de um, Host nicht freigegeben), Tagesspiegel Background (Paywall), Kommentare in openCode-Issues (Anmeldung nötig). Die IT-PLR-Protokolle sind gescannt und teilgeschwärzt, Zitate am Seitenbild abgelesen.
