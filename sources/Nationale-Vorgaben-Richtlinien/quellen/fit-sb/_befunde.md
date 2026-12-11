# Befunde FIT-SB – IT-Standards und Vorgaben mit Relevanz für die d-box (Stand 2026-12-11)

Fundstellen: Datei (Kurzname) + Z. (Zeile) / S. (PDF-Seite; bei der Fraunhofer-Studie gedruckte Seite) / Ziff. Evidenz: unmarkiert = Primärquelle im Volltext geprüft (Stufe 3); **[Indiz]** = Sekundärquelle, Pressemitteilung, Rückschluss aus Primärquellen oder Fehlanzeige nach gezielter Suche (Stufe 2); **[Annahme]** = kein Beleg (Stufe 1).

Kurzformen:

- ITStV = `BMJ_IT-Staatsvertrag-Par1-3_2026-12-11.md`
- B2405 = `IT-PLR_Beschluss-2024-05_Standardisierungsboard_2024-03-20.md`; KON = `IT-PLR_Beschluss2024-05_Standardisierungsboard_Konzept_2024-02-05.pdf`
- GO = `FITKO_FIT-SB-Geschaeftsordnung-v1.0_2024-06-06.pdf`; GS = `FITKO_FIT-SB-Gremienseite_2026-12-11.md`; SA = `FITKO_Standardisierungsagenda-Doku_2026-03-31.md`
- FS = `FITKO_FIT-Standards-Datensatz_2026-11-20.json` (Eintrag per `slug`); KK = `FITKO_FIT-Standards-Konformitaetskriterien-Changelog_2026-04-20.md`
- P4, P6, P7, P8, P10, P11, P12, P13 = `FITKO_FIT-SB-Protokoll-Sitzung-<Nr>_….pdf`; U7, U13 = `FITKO_FIT-SB-Sitzungsunterlagen-Sitzung-<Nr>_….pdf`
- B1706, B2203, B2230, B2338, B2518 = `IT-PLR_Beschluss-<Jahr>-<Nr>_….md`
- B2632 = `IT-PLR_B-2026-32-IT_Studie-B2G-G2G-Abloesung-OSCI-XTA_2026-11-25.md`; B2633 = `IT-PLR_B-2026-33-IT_FIT-SB-Vorsitz_2026-11-25.md`; B2616 = `IT-PLR_B-2026-16-IT_API-Autorisierungsinfrastruktur_2026-06-17.md`
- IESE = `IT-PLR_Beschluss_2026_32_Studie-B2G-G2G-Kommunikation_Fraunhofer-IESE_2026-08-21.pdf`; NA = `FITKO_FIT-AB-29-Sitzung_Studie-Nachrichtenaustausch-Status_2026-02-27.pdf`
- DST = `IT-PLR_Beschluss_2026_03_Deutschland-Stack_Standards.pdf`; B2603 = `../../../BundID-ZBP/quellen/recht-governance/IT-PLR_B-2026-03-IT_Deutschland-Stack.md`; DSP = `../../../BundID-ZBP/quellen/recht-governance/IT-PLR_Beschluss_2026_03_Deutschland-Stack_Portfolio.pdf`
- ADR-0010, ADR-0011 = `../../../ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-001x-*.md`

## Kern in fünf Sätzen

1. Das FIT-SB beschließt keine verbindlichen Standards. Verbindlich wird ein Standard nur durch einen IT-PLR-Beschluss nach **§ 2 Abs. 2 IT-StV** (nicht § 3; § 3 betrifft das Verbindungsnetz), den das FIT-SB empfiehlt. Bloße Empfehlungen kann das FIT-SB selbst aussprechen.
2. **OSCI und XTA 2 sind nie verbindlich beschlossen worden**, sie sind nur „Empfohlen (IT-PLR)“. Seit **B-2026/32-IT (25.11.2026)** sollen sie durch eine „Allgemeine Datenaustauschinfrastruktur als Teil des Plattformkerns des Deutschland-Stacks“ abgelöst werden. Die Roadmap kommt zur 53. Sitzung.
3. Für G2C-Postfächer gibt es keinen FIT-Standard, keinen Standardisierungsbedarf und keinen Steckbrief. Das gilt auch für Bekanntgabe, Nutzerkonten-Interoperabilität, OIDC/SAML/eIDAS und Matrix **[Indiz]** (Fehlanzeige im Datensatz vom 20.11.2026).
4. Die **D-Stack-Standards** (Anlage zu B-2026/03-IT) sind seit 18.03.2026 „verbindliche Grundlage der Lösungen des Deutschland-Stacks“. Sie nennen weder OSCI/XTA noch Matrix, AS4 oder FIT-Connect, aber HTTPS, REST, openAPI, JSON/XML, PDF/UA, OAuth/OIDC/JWT, BSI-TR, AES/RSA/ECC und ML-KEM. Fortgeschrieben werden sie über den FIT-SB-Prozess gemeinsam mit dem BMDS.
5. Ein Matrix-basiertes d-box-Backend (wie in ZaPuK) **kollidiert mit keinem verbindlichen Standard des IT-PLR** **[Indiz]**. Gegen OSCI spricht inzwischen die Beschlusslage. Zur Justiz (EGVP) braucht es aber weiter OSCI-Anbindungen, weil dort Fachrecht gilt (ERVV, siehe `../../../MJP/quellen/recht-governance/_befunde.md`).

## 1 Rolle, Mandat, Verbindlichkeit und Prozess

### Rechtsgrundlage (IT-Staatsvertrag)

- Nach § 1 Abs. 1 S. 1 Nr. 2 IT-StV „beschließt“ der IT-PLR „fachunabhängige und fachübergreifende IT-Interoperabilitäts- und IT-Sicherheitsstandards“ (ITStV Z. 18–19).
- § 2 IT-StV „Festlegung von IT-Interoperabilitäts- und IT-Sicherheitsstandards“ (ITStV Z. 78–105):
  - Abs. 1: Standards für Datenobjekte, Datenformate und Übertragungsverfahren sowie IT-Sicherheitsstandards sollen festgelegt werden, „soweit nicht eine spezialgesetzliche Regelungsbefugnis vorliegt“. Dabei „ist vorrangig auf bestehende Marktstandards abzustellen“ (Z. 80–86).
  - Abs. 2: Nötig sind die Zustimmung des Bundes und von elf Ländern mit zwei Dritteln der Finanzierungsanteile, soweit der Beschluss für den bund-länderübergreifenden Datenaustausch oder „zur Vereinheitlichung des Datenaustauschs der öffentlichen Verwaltung mit Bürgern und Wirtschaft notwendig ist“. Die Beschlüsse „entfalten Bindungswirkung“ und sind von Bund und Ländern binnen der vom IT-PLR gesetzten Fristen umzusetzen (Z. 87–96).
  - Abs. 3: Vor einem verbindlichen Beschluss prüft auf Antrag eine vom IT-PLR bestimmte unabhängige Einrichtung Bedarf, Qualität und Widerspruchsfreiheit. Der IT-PLR ist an das Ergebnis nicht gebunden (Z. 97–105).
- § 3 IT-StV regelt nur die Aufgaben im Verbindungsnetz (Z. 107–110). Die im Auftrag genannte Fundstelle „§ 3 IT-StV“ für Standards passt nicht zur geltenden Fassung. Auch FITKO und IT-PLR berufen sich auf § 2 (SA Z. 58, Z. 231ff.; KON S. 10; FIT-Standards-Startseite).
- Empfehlungen des IT-PLR für die öffentliche Verwaltung genügen nach § 1 Abs. 7 S. 2 IT-StV mit einfacher Mehrheit (ITStV Z. 65–71) **[Indiz]** (für den Status „Empfohlen (IT-PLR)“ ist das der naheliegende Weg, im Einzelfall nicht geprüft).

### Einrichtung, Zusammensetzung, Arbeitsweise

- **Beschluss 2024/05 (43. Sitzung, 20.03.2024):** Der IT-PLR richtet das FIT-SB ein. Die Organisationsstruktur wird „vorläufig aufgebaut und für 2 Jahre erprobt“. Die FITKO entwickelt das Prozessmodell weiter. Der IT-PLR bekennt sich zu den 12 Prinzipien des European Interoperability Framework (B2405 Z. 12–27).
- **Aufgabe (KON S. 5):** Das FIT-SB soll den IT-PLR „weitreichend … entlasten“: strategische Leitlinien, Prioritäten, „verbindliches Prozessmodell zur föderalen Standardisierung“. Es entscheidet über die Umsetzung von Standardisierungsbedarfen „auf Basis der strategischen Vorgaben des IT-Planungsrats (die Verantwortung des IT-Planungsrats bleibt unberührt)“ (KON S. 6).
- **Genehmigung (KON S. 10, Ziff. 4.2.4; SA Z. 56–58):** Für eine verbindliche Einführung ist „nach §2 Abs. 2 des IT-Staatsvertrags ein Beschluss des IT-Planungsrats erforderlich. Dieser entscheidet auf Grundlage einer Entscheidungsempfehlung des Standardisierungsboards. Über einen ausschließlich empfohlenen Einsatz eines IT-Standards kann das Standardisierungsboard eigenständig einen Beschluss treffen.“
- **Mitglieder (GO Ziff. 1; GS Z. 53–82):** Den Vorsitz führen zwei IT-PLR-Mitglieder. Stimmberechtigt sind außerdem der Bund (BMDS), drei Länder (derzeit BW, BY, RP), die Kommunen, Vitako, Databund, DIN, KoSIT, FITKO und zwei kooptierte Sachkundige (seit 19.09.2024 NEGZ und BHT). Die FITKO ist zugleich Geschäftsstelle.
- **Beschlüsse:** Es gilt die einfache Mehrheit der anwesenden Stimmberechtigten, und der Vorsitz hat ein Vetorecht (GO S. 4, Ziff. 6.1). Beschlussfähig ist das FIT-SB, wenn die Mehrheit anwesend ist, darunter der Bund und zwei Länder (GO Ziff. 5.3).
- **Vorsitz:** Bis 2026 hatten Sachsen-Anhalt (B. Schlömer) und Thüringen bzw. zuvor Rheinland-Pfalz den Vorsitz (SA Z. 309; P4 S. 1). Mit **B-2026/33-IT (25.11.2026)** geht der Co-Vorsitz von Sachsen-Anhalt auf Mecklenburg-Vorpommern über (B2633 Z. 12–14). Die Gremienseite nennt „aktuell die CIOs der Länder Thüringen und Mecklenburg-Vorpommern“ (GS Z. 53–56).
- **Evaluation:** Die zweijährige Erprobung (B2405 Ziff. 1) wird vorbereitet. Für die IT-PLR-Sitzung im Juni 2026 sollte ein Bericht entstehen (P10 S. 6). Ein Antrag, dem FIT-SB ein Stimmrecht im Portfoliomanagement zu geben, fand am 14.01.2026 keine Mehrheit (P10 S. 6). Einen Evaluationsbeschluss des IT-PLR habe ich nicht gefunden **[Indiz]**.

### Lebenszyklus und Bewertungsmaßstab

- Der Lebenszyklus hat sieben Phasen: Bedarfsmeldung, Aufnahme/Prüfung/Entscheidung durch das FIT-SB, Umsetzung, Genehmigung (IT-PLR), Regelbetrieb, Monitoring durch die FITKO und Dekommissionierung durch das FIT-SB (SA Z. 29–80; KON S. 9–10).
- Ein Standardisierungsbedarf muss „föderal, fachübergreifend, fachunabhängig“ sein (Quelltext `docs/210_Anmeldung_Standardisierungsbedarf.md` der Standardisierungsagenda, gelesen, hier nicht abgelegt) **[Indiz]**.
- **Konformitätskriterien:** Das FIT-SB hat im September 2025 auf Basis von CAMSS zwei Profile beschlossen, eines für XÖV-Konformität und eines für „fachunabhängige und fachübergreifende IT Standards“ (KK Z. 7–16). Getestet wurde die Methode seit dem Beschluss vom 30.01.2025 (P4 S. 4).
- **Abgrenzung Produkt und Standard (SA Z. 222–228):** „Produkte wie FIT-Connect sind keine reinen Spezifikationen, sondern IT-Systeme, die Schnittstellen anbieten. Die Definition und Pflege dieser Schnittstellen obliegen der Verantwortung des jeweiligen Produktmanagements.“ FIT-Connect ist deshalb **kein FIT-Standard**, sondern ein Produkt des IT-PLR. Für ZaPuK als Architektur bzw. künftiges Produkt gilt dasselbe **[Indiz]**.

### Verhältnis zu KoSIT (XÖV)

- Die KoSIT ist stimmberechtigtes institutionelles Mitglied des FIT-SB (GO Ziff. 1 h). Sie betreibt u. a. OSCI, XTA, XBezahldienste, xdomea, XRechnung, XUnternehmen und eForms-DE (FS, Feld `operator.organisation`) und auf Bitte des IT-PLR „XTA 2 dauerhaft“ (B1706 Ziff. 1).
- Die XÖV-Zertifizierung soll vom ITZBund auf die KoSIT übergehen (P4 S. 3). XÖV-Konformität ist eines der beiden CAMSS-Profile (KK Z. 13).
- Fachspezifische XÖV-Standards liegen in der Zuständigkeit der Fachministerkonferenzen. Die Definitionen der Standardisierungsagenda gelten aber „auch“ für sie (SA Z. 218–220).

### Verhältnis zum D-Stack (2026)

- Nach B-2026/03-IT Ziff. 3 beschließt der IT-PLR die Anlage „Standards“ „in ihrer aktuellen Fassung als verbindliche Grundlage der Lösungen des Deutschland-Stacks“. Ziff. 4 regelt die Fortschreibung „im Rahmen der für das Föderale IT-Standardisierungsboard festgelegten Prozesse gemeinsam mit dem Bund als Federführer“ (B2603 Z. 28–37).
- Das FIT-SB hatte um frühzeitige Beteiligung gebeten (P8 S. 7). Das BMDS bat am 14.01.2026 um „regelmäßige Empfehlungen zur Fortschreibung der Standards des D-Stack“ (P10 S. 7).
- **Workshop vom 23.04.2026 (P12 S. 5):** Neue D-Stack-Standards bringt jeder über die Bedarfsmeldung der Standardisierungsagenda ein. Bewertet wird nach einem Kriterienkatalog, und „Das FIT-SB entscheidet gemeinsam mit dem BMDS als Federführer über zukünftige IT-Standards für den Deutschland-Stack“.
- Am 23.06.2026 wurde der FIT-SB-Kriterienkatalog für D-Stack-Standards übernommen. Es liegen etwa 250 mögliche Erweiterungen vor. Vorgeschlagen wurde, dass eine Rechtsverordnung nach dem OZG zu Interoperabilitätsstandards auf die D-Stack-Standards verweist (P13 S. 6).

## 2 Für die d-box relevante Standards mit Status

Quelle der Spalte „Status lt. Plattform“: FS (Feld `liability`, Datensatz vom 20.11.2026). Ein Eintrag „verbindlich“ ohne eigenen Beschlusstext ist hier nur nach der Plattform belegt. Die Beschlussseiten selbst habe ich nur für die in `_index.md` abgelegten Beschlüsse geprüft.

| Standard | Status | Beschluss / Fundstelle | d-box-Bezug |
|---|---|---|---|
| OSCI-Transport 1.2 | „Empfohlen (IT-PLR)“ ab 09.03.2022 lt. Plattform (FS `osci`). Laut Plattform gibt es keinen Standardbeschluss, weil der Standard vor dem IT-PLR entstanden ist. B-2026/32-IT: **Ablösung** | B2203 Ziff. 2 („grundsätzlich als Ausgangspunkt geeignet“); B2230 Ziff. 3 (OSCI-Bibliothek „wesentlicher Bestandteil seiner sicheren Infrastruktur“); B2518; B2632 Ziff. 1 (B2632 Z. 12–19) | Ü7 Opt. 2, Ü5, B1 Opt. 5 |
| XTA 2 | „Empfohlen (IT-PLR)“ ab 22.06.2022 (FS `xta`); B-2026/32-IT: **Ablösung** | B1706 Ziff. 2 („empfiehlt den Einsatz von XTA 2“; verbindliche Vorgabe nach Prüfung durch die Fachministerkonferenzen vorbehalten, Ziff. 3, nicht erfolgt **[Indiz]**); B2230 Ziff. 2 | B1 (Fachverfahrensanbindung) |
| Allgemeine Datenaustauschinfrastruktur (D-Stack) | **in Arbeit**: Roadmap bis zur 53. Sitzung, ohne Standardfestlegung | B2632 Ziff. 1; Ziff. 2: Fachministerkonferenzen sollen in Rechtsnormen nur funktionale Anforderungen regeln, technische Standards „per Bekanntmachung“ (B2632 Z. 20–23) | B1, Ü7, Ü5 |
| FIT-Connect | **kein FIT-Standard**, Produkt des IT-PLR (SA Z. 227); D-Stack-Basisdienst „Datenaustausch“ (DSP S. 2) | – | B1 Opt. 3, B1 Opt. 6 |
| eDelivery AS4, X-Road | kein FIT-Standard (Fehlanzeige in FS) **[Indiz]**; in der Studie positiv bewertet (IESE S. xvi) | B2518 (Teil der Studie) | Ü7 Opt. 5 |
| Matrix | kein FIT-Standard, nicht in der D-Stack-Anlage „Standards“ (DST S. 1–8) **[Indiz]** (Fehlanzeige) | – | Ü7 Opt. 1 |
| D-Stack-Standards (Anlage „Standards“) | **verbindlich** als Grundlage der D-Stack-Lösungen (B-2026/03-IT Ziff. 3, 18.03.2026) | DST S. 5: REST, gRPC, GraphQL, MQTT, openAPI; „Vorausgesetzt werden international anerkannte Transport- und Kommunikationsprotokolle wie beispielsweise IPv6, HTTPS, FTPS, SMTPS, QUIC“; S. 3: JSON, XML, CSV, ODF, PDF/UA; S. 7: BSI IT-Grundschutz, „technische Richtlinien BSI“, C5, AES, RSA, ECC, ML-KEM, OAuth, OIDC, JWT, OTP; Festlegungsbedarf „Format für Krypto-Agilität“ | P2, Ü2, Ü3, B4, B5, P6 |
| Föderale API-Sicherheitsvorgaben (OAuth 2.0, OIDC, FAPI 2.0) | **zustimmend zur Kenntnis genommen**; Verbindlichkeit wird vorbereitet (Projektgruppe FIT-AB mit BMDS, BSI und FIT-SB, Beschlussvorschlag zur 52. Sitzung) | B2616 Ziff. 1.1–1.2; P13 S. 12 | B1, P6 (API-Zugriff von Fachverfahren auf Basisdienste) |
| XZuFi | „Verbindlich (IT-PLR)“ ab 28.06.2018 (FS `xzufi`, Beschluss 2018/24) | lt. Plattform | B3/B1 Zuständigkeitsfindung **[Indiz]** |
| XDatenfelder, XProzess (FIM) | „Verbindlich (IT-PLR)“ ab 01.07.2019 bzw. 01.01.2020 (FS, Beschlüsse 2019/15, 2019/14) | lt. Plattform | B5 Opt. 3 (strukturierte Daten) |
| xdomea | „Verbindlich (IT-PLR)“ ab 05.10.2017 (FS, Beschluss 2017/39) | lt. Plattform | Veraktung/Übergabe an die E-Akte **[Indiz]** |
| String.Latin / DIN 91379 | „Verbindlich (IT-PLR)“, Umsetzung bis 01.11.2024 (FS, Beschluss 2019/53) | lt. Plattform | B3, P2 (Namen und Adressen), B4 |
| ODF | „Verbindlich (IT-PLR)“ ab 01.01.2027 (FS, B-2025/44-IT); auch in DST S. 3 | lt. Plattform | B5 (Dokumentformate G2G) |
| XBezahldienste | „Verbindlich (IT-PLR)“ ab 01.01.2026 (FS, Beschluss 2023/51) | lt. Plattform | Gebühren im Vorgang, nur am Rand |
| Servicestandard, DIN SPEC 66336 | „OZG RV – Rechtsverordnung nach §6 OZG“ ab 01.10.2025 (FS, BGBl. 2025 I Nr. 221, OZSV) | lt. Plattform | P5, P1 (Nutzerzentrierung, Barrierefreiheit, offene Standards) |
| WCAG | „Rechtsverordnung“ (BITV 2.0) (FS `wcag`); PDF/UA in DST S. 3 | lt. Plattform | P5, B5 |
| XFall | in Dekommissionierung (FS `xfall`) | – | – |
| Postfach-, Bekanntgabe-, Nutzerkonto- und Identitätsstandards (OIDC, SAML, eIDAS, TR-03160), XNachweis, XInneres | **nicht vorhanden** als FIT-Standard oder Bedarfsmeldung **[Indiz]** (Fehlanzeige in FS mit 32 Einträgen; Volltextsuche nach Postfach, Nutzerkonto, Servicekonto, Bekanntgabe, OpenID, eIDAS, TR-03, Matrix ohne Treffer außer XFall/FIT-Connect) | – | P2, P9, R3 |

Zur Kategorie „Empfohlen (FIT-SB)“ (seit Februar 2025 auf der Plattform möglich, KK Changelog 2025-02-13) gibt es im Datensatz keinen Eintrag **[Indiz]**.

### Weg zur Ablösung von OSCI/XTA (2025–2026)

- **2022:** Der IT-PLR hält die Infrastruktur aus OSCI, XTA 2, DVDV, Anwendung Governikus und SAFE für „grundsätzlich als Ausgangspunkt geeignet“ (B2203 Ziff. 2). Er erneuert die Empfehlung für XTA 2 und bittet die KoSIT um eine „Best-Practice-Vorgabe für E2E-Verschlüsselung mittels OSCI/XTA“ (B2230 Ziff. 2, 5).
- **2023:** Der IT-PLR nimmt die OSCI-Studie zur Kenntnis. Für NOOTS beauftragt er eine eigene Kommunikationsinfrastruktur, die einen späteren Wechsel „zu europäisch oder international genutzten Alternativen“ erlauben soll (B2338 Ziff. 1–2).
- **26.03.2025, Beschluss 2025/18:** Eine unabhängige Studie soll die Ausrichtung des B2G- und G2G-Nachrichtenaustauschs „inklusive (OSCI und XTA, FIT-Connect, AS4, NOOTS, etc.) verbindlich … klären“, abgestimmt mit FIT-SB und FIT-AB. Die Beratung zu OSCI/XTA in Bremen wird für drei Jahre finanziert (B2518 Z. 12–26).
- Am 02.07.2025 benannte das FIT-SB Mitglieder für eine gemeinsame Arbeitsgruppe mit dem FIT-AB (P7 S. 4; U7 S. 10–16). Durchgeführt wurde die Studie von ST, FITKO, GovTech Deutschland und Fraunhofer IESE von Dezember 2025 bis Juli 2026 (NA S. 3–6).
- Am 23.06.2026 war OSCI/XTA ein „Boxenstopp“ im Portfolio-Board des IT-PLR: „Bewertung der Zukunftsausrichtung von OSCI, u. a. auf Grundlage der Studie“, Federführung „FIT-SB(?)“ (U13 S. 7; P13 S. 11).
- **Studie (IESE, v1.0 vom 21.08.2026, veröffentlicht im Oktober 2026):**
  - OSCI ist „hohe Bewährtheit, Stabilität und Resilienz“. XTA 2 zeigt „deutliche Defizite“ (Unterspezifizierung, Überkomplexität). Viele Defizite folgen aus der „fragmentierten Verteilung von Verantwortlichkeiten und Governance“ (S. xv–xvi).
  - FIT-Connect ist für asynchrone Szenarien breit nutzbar, aber noch nicht für synchrone und noch nicht voll skalierbar (S. xvi). AS4 und X-Road haben gute Ökosysteme und Governance (S. xvi).
  - ZaPuK nennt die Studie „die für den Deutschland-Stack beschlossene »Zielarchitektur für Postfach- und Kommunikationslösungen«“, als „Außenseiter“ wegen Matrix und G2C. Die Autoren halten „Matrix und die bekannten Kernkonzepte von ZaPuK in Summe als angemessen“, eine vollständige Bewertung ist aber nicht möglich (S. xvii). Matrix hat „keine native Unterstützung für die Verwaltung von Postfächern und die Nichtabstreitbarkeit“ (S. 88).
  - Für eine mehrjährige Übergangszeit empfiehlt die Studie Brückenlösungen, z. B. „ein XTA-Server, der neben OSCI auch Matrix oder FIT-Connect als Transportschicht verwenden kann“ (S. 171). PKI, Identity-Management und Verzeichnisdienste sollten angeglichen werden (S. 172). FIT-Connect sei in der Governance besser gelöst als OSCI/XTA (S. 175).
- **25.11.2026, B-2026/32-IT:** Der Bund soll mit der FITKO eine Umsetzungsroadmap für eine „Allgemeine Datenaustauschinfrastruktur als Teil des Plattformkerns des Deutschland-Stacks zur Ablösung von OSCI / XTA und für Anwendungsfälle (G2G und B2G)“ bis zur 53. Sitzung vorlegen. Die Fachlichkeit „insb. aus Justiz und Inneres“ wird einbezogen (B2632 Z. 12–19). Die Fachministerkonferenzen sollen in Rechtsnormen nur noch funktionale Anforderungen regeln (Z. 20–23).
- Der Beschluss legt keinen Nachfolgestandard fest. Dass die Infrastruktur „Teil des Plattformkerns“ ist, in dem Datenaustausch = FIT-Connect gilt (DSP S. 2; B-2026/40-IT, gesichtet), legt FIT-Connect als Basis nahe **[Indiz]**. Presseberichte sprechen von einem Streit „Fit-Connect oder OSCI“ mit dem Databund **[Indiz]** (Tagesspiegel Background, nur Snippet).
- Die 53. Sitzung ist laut IT-PLR-Terminliste für den 16.06.2027 geplant (`../../../ZaPuK/quellen/recht-governance/IT-PLR_Sitzungstermine_2026-11-19.md`) **[Indiz]** (Termin aus Nachbarquelle übernommen).

## 3 Relevanz je d-box-Dimension

- **Ü7 Austauschstandard:**
  - Kein verbindlicher IT-PLR-Standard schreibt einen Austauschstandard für ein Postfach vor **[Indiz]** (Fehlanzeige in FS).
  - **Opt. 2 (OSCI über Intermediäre)** wird nicht erzwungen, sondern politisch **abgewertet**: Ablösung beschlossen (B2632 Ziff. 1), Empfehlung nur aus 2017/2022.
  - **Opt. 1 (Matrix/MLS)** ist nicht ausgeschlossen. Matrix steht nicht in der D-Stack-Liste, die Liste ist aber offen formuliert („wie beispielsweise“, DST S. 5), und Matrix nutzt REST/JSON über HTTPS (IESE S. 87). Ich halte Matrix deshalb für vereinbar mit den verbindlichen D-Stack-Standards **[Indiz]**. Gestützt wird Opt. 1 durch die Aufnahme von ZaPuK als D-Stack-Basisdienst Postfach (DSP S. 2) und die Bewertung „angemessen“ (IESE S. xvii).
  - **Opt. 5 (AS4)** ist weder FIT-Standard noch D-Stack-Standard. Die Studie bewertet AS4 positiv (IESE S. xvi). Es bleibt eine Option für B2G/G2G, für ein G2C-Postfach gibt es dazu keinen Beschluss **[Indiz]**.
  - **Opt. 6 (mehrere Standards über Gateways)** passt zur Übergangsempfehlung der Studie (S. 171) **[Indiz]**.
  - Offen bleibt das Verhältnis der „Allgemeinen Datenaustauschinfrastruktur“ zum Postfach. B-2026/32-IT nennt G2G und B2G, nicht G2C.
- **Ü5 Interoperabilität mit Systemen außerhalb:** Die Studie empfiehlt Brücken zwischen OSCI, Matrix und FIT-Connect (S. 171–172). Das stützt Opt. 3 (Protokollkonverter, wie ZaPuK ADR-0010) bzw. Opt. 2 während der Übergangszeit **[Indiz]**. Für die Justiz bleibt OSCI per Fachrecht (ERVV) bis auf Weiteres nötig, weil B-2026/32-IT Justiz und Inneres nur „einbezogen“ (B2632 Z. 16–19).
- **B1 Anbindung von Fachverfahren:**
  - XTA 2 ist nur empfohlen und soll abgelöst werden (B1706, B2632).
  - FIT-Connect ist D-Stack-Basisdienst Datenaustausch (DSP S. 2), aber kein FIT-Standard. Das stützt Opt. 3 und Opt. 6 (SDK) **[Indiz]**.
  - Für API-Zugriffe auf Basisdienste sollen die föderalen Sicherheitsvorgaben (OAuth 2.0, OIDC, FAPI 2.0) verbindlich werden (B2616 Ziff. 1.2, Vorschlag zur 52. Sitzung).
  - Opt. 5 (EGVP) bleibt fachrechtlich bestehen.
- **B4 Inhalt / B5 Formate und Nachweise:**
  - D-Stack verbindlich: JSON, XML, ODF, PDF/UA (DST S. 3). ODF ist ab 01.01.2027 FIT-Standard (FS `odf`).
  - PDF/A ist nicht genannt, nur PDF/UA. Opt. 2 (PDF/A-Pflicht) ist damit nicht vorgegeben, aber auch nicht ausgeschlossen **[Indiz]**.
  - Opt. 3 (XÖV/FIM-Schemata) wird durch die verbindlichen FIT-Standards XDatenfelder und XProzess sowie das XÖV-Rahmenwerk begünstigt **[Indiz]**.
  - DIN 91379 (String.Latin) ist für Namen verbindlich (FS).
- **P2 Authentifizierung:** D-Stack verbindlich: OAuth, OIDC, JWT, OTP für MFA (DST S. 7). Einen FIT-Standard zu eID, eIDAS, SAML oder TR-03160 gibt es nicht **[Indiz]**. Für P2 folgt daraus vor allem: Anmeldung an d-box-Clients über OIDC ist anschlussfähig, SAML-only wäre im D-Stack nicht abgedeckt **[Indiz]**.
- **Ü2 Vertraulichkeit / Ü3 Echtheit:** D-Stack verbindlich: „technische Richtlinien BSI“, AES, RSA, ECC, ML-KEM für Post-Quanten-Kryptografie, Festlegungsbedarf Krypto-Agilität (DST S. 7). Für Matrix/MLS ergibt sich daraus der Bedarf, die MLS-Ciphersuites mit BSI TR-02102 und einem PQ-Pfad (ML-KEM) abzugleichen **[Indiz]**. Die Studie hebt bei OSCI die Signaturen und Quittungen (Laufzettel) als Stärke hervor (IESE S. xv; KoSIT-Seite). Für Ü3/Ü4 bleibt Nichtabstreitbarkeit bei Matrix eine Lücke (IESE S. 88).
- **P5 Clients / Barrierefreiheit:** WCAG über BITV 2.0 (Rechtsverordnung), Servicestandard und DIN SPEC 66336 über die OZSV ab 01.10.2025 (FS). Für EfA-Leistungen gibt es eine Servicestelle digitale Barrierefreiheit (B-2026/35-IT, gesichtet). Keine Ausprägung ist ausgeschlossen; jeder Client muss diese Anforderungen erfüllen.
- **P6 Anbindung eigener Systeme:** Die D-Stack-Prinzipien API-First und openAPI (DST S. 5) und die API-Sicherheitsvorgaben (B2616) begünstigen eine offene, dokumentierte API **[Indiz]**.
- **I1 Betrieb und Governance:** Der Studienbefund, dass Probleme aus fragmentierter Governance folgen und zentrale Steuerung von Schnittstellen, Implementierungen und Infrastruktur wie bei FIT-Connect besser ist (IESE S. xv–xvi, S. 175), spricht für ein klar verantwortliches Produktmanagement **[Indiz]**. Standards, die ein Produkt wie ZaPuK definiert, verwaltet dessen Produktmanagement, nicht das FIT-SB (SA Z. 227).
- **I5 Aufnahme in den Verbund:** Soll ein d-box-Austauschprofil (z. B. Matrix-Profil mit Anbindungsbedingungen) für Länder und Kommunen verbindlich werden, wäre der Weg: Bedarfsmeldung, Bewertung im FIT-SB (CAMSS), Empfehlung, dann IT-PLR-Beschluss nach § 2 Abs. 2 IT-StV mit Bund und elf Ländern. Alternativ ginge es über die Fortschreibung der D-Stack-Standards durch FIT-SB und BMDS (P12 S. 5) **[Indiz]**.
- **R4 Teilnahme der Behörden:** Ein Standardbeschluss nach § 2 Abs. 2 IT-StV bindet Bund und Länder an einen Standard „für den … Datenaustausch“. Ob daraus eine Pflicht folgt, ein bestimmtes Postfach zu nutzen, ist offen. Das ZaPuK-Rechtsgutachten verlangt dafür ein Gesetz oder einen Staatsvertrag (siehe `../../../ZaPuK/quellen/recht-governance/_befunde.md`) **[Annahme]** (für FIT-SB-Beschlüsse nicht geprüft).

**Kollisionsprüfung Matrix-Postfach gegen OSCI/XTA:**

- Nach den abgelegten Quellen gibt es keine Kollision, denn OSCI und XTA sind nur empfohlen (FS) und zur Ablösung bestimmt (B2632) **[Indiz]**.
- Den einzigen harten Zwang zu OSCI enthält Fachrecht außerhalb des FIT-SB, etwa ERVV § 13 für den Elektronischen Rechtsverkehr; siehe `../../../MJP/quellen/recht-governance/_befunde.md` Z. 12.

## 4 Offene Punkte

- Wie die „Allgemeine Datenaustauschinfrastruktur“ technisch aussieht, ist offen: FIT-Connect, AS4, NOOTS-Transport oder eine Kombination. Offen ist auch, ob sie G2C-Postfachkommunikation einschließt (Roadmap zur 53. Sitzung, B2632).
- Wie ZaPuK/Matrix (Basisdienst Postfach) und die Datenaustauschinfrastruktur (Basisdienst Datenaustausch) zusammenspielen, z. B. ein Matrix-Modul im FIT-Connect-SDK wie in Neo (IESE S. 89), ist in den FIT-SB-Quellen nicht geregelt.
- Ob Matrix bzw. ein ZaPuK-Profil als FIT-Standard oder D-Stack-Standard vorgeschlagen wird: Fehlanzeige **[Indiz]**. Die Liste von ca. 250 möglichen D-Stack-Erweiterungen (P13 S. 6) ist nicht veröffentlicht.
- FIT-SB-Protokolle ab der 14. Sitzung (23.09.2026) sind nicht veröffentlicht. Damit fehlt die Vorbereitung von B-2026/32-IT im FIT-SB.
- Auf das Ergebnis der Evaluation des FIT-SB nach zwei Jahren Erprobung (B2405 Ziff. 1) fehlt jeder Hinweis **[Indiz]**.
- Ob die Plattform-Angaben „Verbindlich (IT-PLR)“ (XZuFi, XDatenfelder, xdomea, String.Latin, ODF) den Beschlusstexten entsprechen, habe ich nicht einzeln geprüft. Die Beschlüsse sind nur über FS verlinkt.
- Bei OSCI nennt FS „Empfohlen (IT-PLR) 2022-03-09“ mit Verweis auf 2022/03. Der Beschlusstext 2022/03 stellt aber nur die Eignung „als Ausgangspunkt“ fest und spricht keine ausdrückliche Empfehlung aus (B2203 Ziff. 2). Die Plattform-Einstufung ist insofern ungenau.
- Wie die D-Stack-Standards (Ziff. 3, „verbindliche Grundlage der Lösungen des Deutschland-Stacks“) über den D-Stack hinaus für Länder und Kommunen wirken, ist ungeklärt **[Indiz]**. Der Vorschlag, die OZG-Rechtsverordnung zu Interoperabilitätsstandards auf sie verweisen zu lassen, ist offen (P13 S. 6).
