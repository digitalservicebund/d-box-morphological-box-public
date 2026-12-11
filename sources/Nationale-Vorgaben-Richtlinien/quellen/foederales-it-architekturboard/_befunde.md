# Befunde Föderales IT-Architekturboard (FIT-AB) – Vorgaben mit Relevanz für die d-box (Stand 2026-12-11)

Fundstellen: Datei (Kurzname) + Z. (Zeile) / S. (PDF-Seite). Evidenz: unmarkiert = Primärquelle im Volltext geprüft (Stufe 3); **[Indiz]** = Sekundärquelle, Rückschluss oder Fehlanzeige nach gezielter Suche (Stufe 2); **[Annahme]** = kein Beleg (Stufe 1). **[Entwurf]** = nur im nicht beschlossenen Entwurf v2.0 der Architekturrichtlinie.

Kurzformen:

- FAB = `FIT-AB_Beschluesse_2026-12-11.md` (eine Zeile je Beschluss)
- RM = `FIT-AB_Rahmenbedingungen-Mandat_2026-12-11.md`; AE = `FIT-AB_Arbeitsergebnisse_2026-12-11.md`; SIT = `FIT-AB_Sitzungstermine_2026-12-11.md`; ISS = `FIT-AB_Vorhaben-Steckbriefe-openCode-Issues_2026-12-11.md`; GS = `FITKO_Gremienseite-FIT-AB_2026-12-11.md`
- RK = `IT-PLR_Beschluss-2024-26_FIT-AM-Rahmenkonzept-v2-0_2024-05-03.pdf`
- LL = `FIT-AB_Leitlinien-Gestaltung-foederale-IT-Architektur-v1-0_2024-09.pdf`
- RL19 = `FIT-AB_Foederale-IT-Architekturrichtlinie-v1-9-0_2025-02-28.pdf` (geltend); RL20 = `FIT-AB_Foed-IT-Architekturrichtlinie-v2-0-Entwurf-next_2026-11-20.md` [Entwurf]; ST-RL = `FIT-AB_Steckbrief-Fortschreibung-Foed-Arch-RL_2026-04-28.pdf`
- OZSV = `../architekturrichtlinie-bund/BMJV_OZSV_2025-09-22.md` (Nachbarordner; § 1 Z. 28–32, § 3 Z. 40–42)
- EfA = `FIT-AB_EfA-Mindestanforderungen-v2-0_2022-11-09.md`
- FS32 = `FIT-AB_Foliensatz-Umsetzung-ZaPuK-32-Sitzung_2026-09-15.pdf`; ST-Z2 = `FIT-AB_Steckbrief-FIT-AG-ZaPuK-Phase-2_2025-10-29.pdf`
- API-K = `FIT-AB_API-Autorisierung-Zielarchitektur-Kurzfassung-v1-0_2026-05-08.pdf`; API-S = `FIT-AB_API-Sicherheitsvorgaben-Rahmendokument-v1-0_2026-05-08.pdf`; OSIP = `FIT-AB_NEOSiP-Executive-Summary_2026-04-27.pdf`; ITL = `FIT-AB_Dokumentation-Foederale-IT-Landschaft-v1-0_2021-11-17.pdf`
- STN22 = `../../../BundID-ZBP/quellen/recht-governance/IT-PLR_Beschluss2022-04_Zentrales_Buergerpostfach_Stellungnahme.pdf`; NEO-ST = `../../../ZaPuK/quellen/umsetzung-rezeption/fit-ab_neo_steckbrief_2023-06-05.pdf`

## 1. Rolle, Mandat und Verbindlichkeit

- **Gremium:** Das FIT-AB ist ein Gremium des IT-Planungsrats mit Vertretungen von Bund (BMDS), Ländern und FITKO; Vorsitz und Geschäftsstelle liegen bei der FITKO (RM Z. 17, Z. 89–112). Die FITKO-Seite nennt zusätzlich eine kommunale Vertretung (GS Z. 25); die Mitgliederliste auf docs.fitko.de führt 15 Länder ohne Berlin (RM Z. 96–110). Eingerichtet wurde es durch Beschluss der AL-Runde vom 15.12.2020 (RM Z. 64).
- **Arbeitsgrundlage:** Rahmenkonzept FIT-AM v2.0, beschlossen mit B-2024/26-IT (RM Z. 37; RK S. 1). Das Rahmenkonzept kann nur der IT-PLR ändern (RK S. 26), ebenso das Mandat des FIT-AB (RK S. 17).
- **Zuständigkeit:** nur IT für das Zusammenwirken von Bund und Ländern im Sinne von Art. 91c GG; „interne IT-Architekturen des Bundes und der Länder (inkl. Kommunen)“ sind ausgenommen (RM Z. 68).
- **Rolle:** Das FIT-AB berät IT-PLR und AL-Runde „in letzter Instanz“ und legt Vorlagen „zum Beschluss vor“ (RM Z. 78; RK S. 16). Viele seiner Beschlüsse sind daher **Empfehlungen** (z. B. FIT-AB 2026/12 „empfiehlt“, FAB Z. 21).
- **Eigene Vorgaben:** Nach Aufgabe A-3-III „definiert [das FIT-AB] Vorgaben der föderalen IT-Architektur und beschließt diese verbindlich“; die Verbindlichkeit „ergibt sich aus den jeweiligen Beschlussdokumenten“, Vorgaben außerhalb des vom IT-PLR gesteckten Rahmens gehen an den IT-PLR (RM Z. 188; RK S. 12). Architekturreviews kann das FIT-AB „einseitig initiieren“ (RM Z. 198).
- **Einbindungspflicht:** Architekturrelevante IT-PLR-Vorlagen „erfordern eine Einbindung“ des FIT-AB bis eine Woche vor der AL-Vorbesprechung (RM Z. 128). Architekturrelevant sind ausdrücklich auch Basiskomponenten wie ein Nutzendenkonto, unabhängig davon, ob sie verpflichtend oder optional sind (RM Z. 137–140). Die FITKO formuliert: AL-Runde und IT-PLR „sollen ohne vorherige Einbindung des Boards keine Entscheidungen“ mit Architekturrelevanz treffen (GS Z. 13). Eine d-box als föderaler Basisdienst fiele darunter. **[Indiz]** (Rückschluss)
- **Föderale IT-Architekturrichtlinie:** Sie wird vom FIT-AB fortgeschrieben (RL19 S. 66 Ziff. 4). Der IT-PLR hat v1.9.0 am 26.03.2025 beschlossen (B-2025/17-IT; OZSV Z. 32). Laut RL19 ist sie anzuwenden „bei Planung, Errichtung und Betrieb der informationstechnischen Systeme, die für das Zusammenwirken von Bund und Ländern … benötigt werden“ (RL19 S. 9), die Beachtung ist „gemäß Geltungsbereich … verbindlich“ (RL19 S. 65 Ziff. 1). Abweichungen von SOLL-Vorgaben sind zu begründen und zu dokumentieren (RL19 S. 64). Ein Genehmigungsvorbehalt des FIT-AB besteht ausdrücklich nicht (RL19 S. 66 Fn. 116). Die Einhaltung prüft jedes Ressort bzw. jede Behörde selbst (RL19 S. 65 Ziff. 2).
- **Rechtsverbindlichkeit über die OZSV:** Nach § 1 OZSV (BMDS, 22.09.2025, gestützt auf § 6 Abs. 1 OZG) sind informationstechnische Systeme, „die für den übergreifenden informationstechnischen Zugang zu den Verwaltungsleistungen von Bund und Ländern genutzt werden“, nach den Regeln der Föderalen IT-Architekturrichtlinie in der jeweils im Bundesanzeiger bekanntgemachten Fassung „auszugestalten“ (OZSV Z. 28–32). Für Systeme, die bis zum 31.12.2027 in Betrieb gehen, gilt eine Übergangsfrist bis 31.03.2030 (OZSV Z. 40–42). Der Entwurf v2.0 verweist für seine Verbindlichkeit ausdrücklich auf B-2025/17-IT und die OZSV (RL20 Z. 12–14) [Entwurf]. Ob die Bekanntmachung im Bundesanzeiger erfolgt ist, wurde nicht geprüft (siehe Abschnitt 4).
- **EfA-Mindestanforderungen:** Das FIT-AB schreibt sie fort, beschließen muss die AL-Runde (EfA Z. 15; AE Z. 131). Die geltende Fassung ist v2.0 vom 09.11.2022 (EfA Z. 25). Nach dem Plan zur Fortschreibung sollen sie in die Richtlinie v2.0 aufgehen und dann außer Kraft gesetzt werden (ST-RL S. 2; ISS Z. 234ff.).
- **Leitlinien v1.0:** Sie sind „bei der Fortschreibung föderaler Architekturvorgaben sowie zukünftiger Architekturvorhaben zu berücksichtigen“ (FIT-AB 2024/09, FAB Z. 56). Das bindet die Architekturarbeit, nicht unmittelbar Betreiber.
- **Ergebnis:** Für die d-box gilt die Föderale IT-Architekturrichtlinie als einzige rechtlich verankerte FIT-AB-Vorgabe, wenn die d-box als System für den übergreifenden Zugang eingeordnet wird (OZSV § 1). Die ZaPuK-Beschlüsse des FIT-AB (2026/11, 2026/12) sind Empfehlungen an IT-PLR und Bund. **[Indiz]** (rechtliche Einordnung der d-box unter § 1 OZSV ist Rückschluss)

## 2. Vorgaben je Veröffentlichung

### 2.1 Beschlüsse 2024–2026 mit Postfach-, Kommunikations- oder Architekturbezug (FAB)

- **Neue Einträge seit 19.11.2026:** keine in der Liste. Letzter Eintrag ist FIT-AB 2026/14 vom 15.09.2026 (FAB Z. 19). Neu ist nur ein Vermerk in Issue #25: ZaPuK Phase 2 (FIT-AG) „wurde mit Beschluss des Föderalen IT-Architekturboards vom 17.11.2026 abgeschlossen“ (ISS Z. 232). Den Wortlaut gibt es nicht; die 33. Sitzung (17./18.11.2026) hat noch keine Unterlagen (SIT Z. 36–44). **[Indiz]** für Inhalt und Nummer dieses Beschlusses.
- Die Liste ist lückenhaft: Es fehlen 2025/04–06 und 2026/02. Laut Seite werden Beschlüsse zu internen Prozess- und Organisationsthemen nicht veröffentlicht (FAB Z. 14).
- **FIT-AB 2026/12 (15.09.2026, einstimmig, FAB Z. 21):** empfiehlt eine föderal einheitliche Postfach- und Kommunikationsinfrastruktur als Funktionsbaustein „Postfach und Interaktion“ auf Basis der ZaPuK. Phase III soll „im Rahmen des D-Stacks unter Koordination des Bundes“ laufen. Vorgesehen sind ein zentrales Frontend in Bundesportal und Deutschland-App, Matrix-basierte Backends für Privatpersonen und Organisationen „in voneinander unabhängigen Betriebsorganisationen“, das FIT-Connect-SSP als Rollout- und Anbindungsinfrastruktur sowie die Anpassung von BundID/ZBP, MJP, MUK und ELSTER. Weiter enthält der Beschluss Ertüchtigung von V-PKI und eID, Zusammenarbeit mit Gesundheit, Soziales, E-Justice-Rat und EU sowie die Förderung des Matrix-Ökosystems und von Open Source.
- **Beschlussvorschlag gegenüber Beschluss 2026/12 (neu):** Der Vorschlag lautete in Ziff. 2.2 „Aufbau zentraler Backend-Komponenten … beim Bund (Postfach-Backend für Privatpersonen) und bei der FITKO (Postfach-Backends für Organisationen)“ (FS32 S. 25). Der Beschluss nennt keine Träger mehr, sondern „voneinander unabhängige[] Betriebsorganisationen“, und ergänzt „unter Koordination des Bundes“ (FAB Z. 21). Aus „Ertüchtigung“ wurde „bedarfsgerechte Weiterentwicklung“ der Identitätslösungen (FS32 S. 26; FAB Z. 21). Beide Fassungen sind Primärquelle. Die Deutung, dass die Trägerfrage bewusst offengelassen wurde, ist **[Indiz]**.
- **FIT-AB 2026/11 (23.06.2026, FAB Z. 22):** Neo-PoC belegt die „technische[] Realisierbarkeit eines sicheren und nutzenden-freundlichen Kommunikationskanals … unter Nutzung des Matrix-Standards“. Der Bund wird gebeten, die ZaPuK-konforme Nutzung im D-Stack zu prüfen.
- **FIT-AB 2026/10 (29.05.2026, FAB Z. 23):** Fortschreibung der Architekturrichtlinie mit reduziertem Umfang unter Federführung der FITKO (ST-RL S. 2: EfA-Mindestanforderungen, API First, Baukasten, Zero Trust, DVC; Ziel v2.0 zum Beschluss im IT-PLR).
- **FIT-AB 2026/06 (10.03.2026, FAB Z. 27):** Die OZG-Rahmenarchitektur geht in die Funktionsbausteine der Deutschland-Architektur ein; bei der Fortschreibung der Architekturrichtlinie werden die Deutschland-Architekturprinzipien berücksichtigt.
- **FIT-AB 2026/04 (FAB Z. 29):** KERN als UX-Standard, im Entwurf v2.0 als MUSS für übergreifende Angebote (RL20 Z. 1708) [Entwurf].
- **FIT-AB 2026/03 (FAB Z. 30):** Statusmonitor abgeschlossen. Statusnachrichten laufen über die ZBP-Schnittstelle, mit nachnutzbarem JSON-Schema. Schon 2023 galt für den PoC: „API-First Ansatz zu befolgen“, mit öffentlichem Review der API-Spezifikation vor der Implementierung (FAB Z. 79).
- **FIT-AB 2026/01 (27.01.2026, FAB Z. 31):** Zero Trust bei Registerzugriffen. NOOTS und ZaPuK sollen gemeinsam prüfen, wie zentrale Identitäts- und Authentifizierungslösungen weiterzuentwickeln sind. NOOTS-Komponenten sollen offen auf openCode entwickelt werden.
- **FIT-AB 2026/14 (FAB Z. 19):** Projektgruppe Föderale API-Autorisierungsinfrastruktur nach B-2026/16-IT.
- **FIT-AB 2025/13 (FAB Z. 37), 2025/01 (FAB Z. 46), 2024/08 (FAB Z. 57):** Gründung bzw. Begleitung der FIT-AGs ZaPuK Phase 1 und 2. Der Steckbrief Phase 2 nimmt ZaPuK v1.0 mit ADRs als „gefestigten Ausgangspunkt“ an und schließt politische und juristische Klärung in der FIT-AG aus (ST-Z2 S. 2).
- **FIT-AB 2024/20, 2024/21 (16.12.2024, FAB Z. 51–52):** Richtlinie v1.9 löst v1.0 „für neue Vorhaben“ ab; die EfA-Mindestanforderungen werden überarbeitet und in die föderalspezifischen Ergänzungen überführt.
- **FIT-AB 2024/09 (FAB Z. 56):** Leitlinien v1.0 abgenommen (siehe 2.3).
- **Frühere Postfach-Bezüge:** Steckbrief „Medienbruchfreie bilaterale Kommunikation“ beschlossen am 15.01.2024 (FAB Z. 65; ISS Z. 8ff.: Rückkanal über Onlinedienst oder direkt über Postkorb, fehlender Standard für die Antwort der antragstellenden Person, PostkorbID mal in Transportmetadaten, mal in Fachnachricht). Das Issue ist seit 05.05.2025 geschlossen; Aufgehen in ZaPuK ist **[Indiz]**. Steckbrief Messenger-Kommunikation/Neo beschlossen am 06.07.2023 (FAB Z. 76).

### 2.2 Föderale IT-Architekturrichtlinie v1.9.0 (RL19, geltend)

Allgemeine Vorgaben (AV) und Föderale Ergänzungen mit Bezug zur d-box:

- AV-02 Interoperabilität: offene Standards und Profile (XÖV u. a.), EIF-Dimensionen, Referenzarchitekturen; Föderale Ergänzung 6: „Bestehende Marktstandards sind zu verwenden.“ (RL19 S. 14)
- AV-03 Föderale Ergänzung 6: Wiederverwendung von Komponenten prüfen (RL19 S. 17).
- AV-04 Föderale Ergänzung 4–5: Once-Only, Nachweise schrittweise durch Registerabfragen ersetzen (RL19 S. 19).
- AV-07 Open Source: soll ausgebaut, auf openCode veröffentlicht werden; Föderale Ergänzung 4: Open-Source-Lösungen „sind … vorzuziehen, sofern geeignet und wirtschaftlich“ (RL19 S. 23).
- AV-08 Sicherheit: BSI-Grundschutz, DSGVO; Föderale Ergänzung: Landesdatenschutzgesetze (RL19 S. 25–26).
- AV-09 Souveränität: Kontrollierbarkeit, Austauschbarkeit und Wechselmöglichkeit (MUSS), Hersteller- und Anbieterunabhängigkeit (SOLL) (RL19 S. 27).
- AV-10 Skalierbarkeit: Modularität, Cloud (RL19 S. 29).
- GV-01: Migrationsstrategie; Lösungen gleicher Funktionalität sollen beim nächsten grundlegenden Versionswechsel abgelöst werden (RL19 S. 32). Das stützt eine Konsolidierung paralleler Postfächer. **[Indiz]** (Übertragung)
- FV-01: gemeinsam zu nutzende Basis-IT anhand der IT-Rahmenarchitektur (RL19 S. 39).
- FV-02: Dienste und Schnittstellen vollständig dokumentiert, „keine versteckten und undokumentierten“ (RL19 S. 40).
- FV-08: Schutz von Identitäts- und Berechtigungsinformationen, Mandantentrennung; Föderale Ergänzung 7: „Die TR Portalverbund des BSI ist einzuhalten.“ (RL19 S. 44)
- FV-09 Entkopplung: offene Standards, serverbasierte Bereitstellung und Zugriff über den Webbrowser, clientseitige Integration „nur im Einzelfall“ (RL19 S. 47).
- TV-02 Schnittstellen: reduzieren, offene Standards, Dokumentationspflicht (RL19 S. 51).
- TV-08 Protektion: Kryptografie nach BSI TR-02102/TR-03116, Protokollierung, Schadprogrammabwehr (MUSS) (RL19 S. 54).
- TV-09 Kommunikation: zentral bereitgestellte gesicherte Netze (NdB/IVÖV), IPv6 (RL19 S. 56).
- TV-10 Betrieb: standardisierte Cloud-Betriebsumgebungen (DVS, DVC, SCS), EVB-IT Cloud (RL19 S. 58).
- Verbindlichkeitsgrade MUSS, SOLL, KANN und DARF NICHT nach RFC 2119 (RL19 S. 64).

### 2.3 Leitlinien v1.0 (LL)

- 2.2 Effizienz: „Lösungen werden wiederverwendet“, „gemeinsam entwickelt“, „zentral bereitgestellt“ (durch IT-PLR, Bund oder ausgewählte Länder), Vereinheitlichung von IT-Komponenten „mit standardisierten Schnittstellen“ (LL S. 4). Die Länder dürfen weiter eigene Lösungen entwickeln (LL S. 4).
- 2.4 Resilienz: Basiskomponenten und Plattformen der Verwaltung sind „offen für die Entwicklung darauf aufbauender (konkurrenzfähiger) Dienste“ durch öffentliche, private und zivilgesellschaftliche Akteure (LL S. 5); offene Standards, Vermeidung proprietärer Lösungen eines einzigen Dienstleisters (LL S. 6).
- 2.5 Digitale Souveränität: keine Bindung an Austauschformate einzelner Hersteller, Open Source stärken, mittelfristige Wechselfähigkeit (LL S. 6).
- 2.6 Nachhaltigkeit: Gesetze sollen technikneutral bleiben und „nicht versehentlich architektonische Vorfestlegungen“ enthalten; alle Interoperabilitätsebenen (rechtlich, organisatorisch, semantisch, technisch) (LL S. 7).

### 2.4 Entwurf v2.0 der Architekturrichtlinie (RL20) [Entwurf]

Branch `next`, Stand 20.11.2026, MR „Version 2.0.0“ offen. Weder vom FIT-AB noch vom IT-PLR beschlossen.

- TV-02 Föderale Ergänzung 4–6: IT-Systeme in Eigen- und Auftragsentwicklung „MÜSSEN nach dem API-First-Prinzip gestaltet werden“. Benutzeroberflächen müssen auf den maschinenlesbaren Schnittstellen aufsetzen. API-First wird Wertungskriterium bei der Beschaffung (RL20 Z. 2061–2063). Ergänzung 7–8: OpenAPI ≥ 3.1 (SOLL), Veröffentlichung im API-Katalog nach § 6 Abs. 4 OZG (MUSS) (RL20 Z. 2064–2065). Ergänzung 11: Länderübergreifende Onlinedienste mit mehr als 16 Fachbehörden übermitteln Antragsdaten über FIT-Connect; Abweichung nur „nach Freigabe durch das … FIT-AB“ (RL20 Z. 2068).
- TV-08 Föderale Ergänzung 4–6 (aus EfA RT5): Neben TLS „MÜSSEN“ Online-Dienste eine inhaltsverschlüsselte Übermittlung zwischen Endgerät, Online-Dienst oder Portal und Fachverfahren sicherstellen, mindestens bis zu einem von der Behörde definierten Endpunkt, mit Zertifikaten aus der V-PKI (RL20 Z. 2244–2246).
- AV-08 Föderale Ergänzung 6–8: Kein Zugriff allein aufgrund von Quell-IP („Never Trust, Always Verify“), Defense-in-Depth. Systeme mit personenbezogenen Daten mit hohem Schutzbedarf oder Daten über „eine große Zahl an Individuen“ „MÜSSEN so ausgestaltet sein, dass staatliche Eingriffe zum Nachteil der betroffenen Personen nicht möglich sind“ (RL20 Z. 757–759).
- FV-01 Föderale Ergänzung 3–4 (aus EfA NK1/NK2): Für natürliche Personen sind mindestens BundID, eID-Karte oder EUDI-Wallet einzubinden, für juristische Personen mindestens das einheitliche Organisationskonto (MUK) (RL20 Z. 1421–1422). Eine Postfachpflicht wie in EfA NK1 („Authentifizierung und Postfach“) enthält der Entwurf nicht mehr. **[Indiz]** (Abgleich EfA Z. 66 mit RL20 Z. 1421)
- AV-02 Föderale Ergänzung 7: Standards und Standardisierungsprozesse „MÜSSEN den Kriterien der Free Software Foundation Europe entsprechen“ (RL20 Z. 124).
- AV-07 Föderale Ergänzung 5: Open Source bei neuen Online-Diensten vorrangig (§ 16a EGovG) (RL20 Z. 669).
- AV-10 Föderale Ergänzung 4–6: Komponenten der Deutschland-Architektur müssen eigenständig nutzbar und unabhängig betreibbar sein; Cloud-Services nach DVC-Reifegradmodell (RL20 Z. 959–961).
- FV-07: KERN-Designsystem und Digitale Dachmarke für übergreifende Angebote verpflichtend (RL20 Z. 1708–1709).

### 2.5 EfA-Mindestanforderungen v2.0 (EfA, geltend für EfA-Onlinedienste)

- NK1: An EfA-Onlinedienste für Bürgerinnen und Bürger „MUSS mindestens ein interoperables Nutzerkonto (Authentifizierung und Postfach) angebunden sein“, ersatzweise die BundID (EfA Z. 66). NK2: Für Organisationen ist das einheitliche Organisationskonto anzubinden (EfA Z. 67).
- RT4: Antragsdaten verschlüsselt über OSCI (ggf. XTA) oder FIT-Connect; etablierte Fachstandards (z. B. ELSTER) sind zulässig (EfA Z. 90).
- RT5: zertifikatsbasierte Übermittlung mit Ende-zu-Ende-Verschlüsselung bis zu einem von der Behörde definierten Endpunkt, Zertifikate aus der V-PKI (EfA Z. 91).

### 2.6 Foliensatz 32. Sitzung (FS32), Steckbrief ZaPuK Phase 2 (ST-Z2)

Nur ergänzend zu ZaPuK; ADRs nicht erneut ausgewertet.

- Ziele der ZaPuK: Anschlusshürden abbauen, wirtschaftlicher Betrieb durch Konsolidierung, Förderung von Ende-zu-Ende-Verschlüsselung, Nutzendenerfahrung, Stand der Technik (FS32 S. 5; ST-Z2 S. 2–3).
- Zuständigkeiten nach FS32 S. 11:
  - Frontend und Privatpersonen-Backend: BMDS (ggf. delegiert);
  - Backends für private Organisationen und öffentliche Stellen sowie SSP/SDK: FITKO-Produktmanagement (FIT-Connect);
  - Justiz-Adressregister: SAFE/BLK.
  - Der Beschluss 2026/12 übernimmt diese Zuordnung nicht (siehe 2.1).
- Transitionsstrategie (FS32 S. 17):
  - Authentifizierung und Postfach werden entkoppelt, BundID und MUK bleiben für die Authentifizierung.
  - Zentrales Routing, SAFE-Register, SSP und FIT-Connect-SDK sind die zentralen Bausteine.
  - Bridges und Protokollkonverter gibt es nur übergangsweise.
  - Langfristig soll „jegliche[] anlassbezogene[] Kommunikation mit dem Staat“ in der ZaPuK-Infrastruktur zusammengeführt werden.
- Gemeinsames Zielbild (FS32 S. 19): EGVP bleibt, angebunden über einen OSCI-Matrix-Konverter; E2EE mit V-PKI und öffentlicher PKI; föderale API-Autorisierungsinfrastruktur; PQC; Ergänzung um EUDI-Wallet und European Business Wallet.

### 2.7 Föderale API-Autorisierungsinfrastruktur (API-K, API-S; vom FIT-AB begleitetes IT-PLR-Projekt)

- Postfächer sind ausdrücklich als Basisdienste genannt, deren APIs Onlinedienste, Fachverfahren und Unternehmensanwendungen einheitlich autorisiert nutzen sollen (API-K S. 5).
- Die Prinzipien sind als „verbindlicher Handlungsrahmen“ des Projekts formuliert (API-K S. 10–12):
  - P-001/P-002: offene Industriestandards statt Individualentwicklung;
  - P-005: „Never trust, always verify“;
  - P-008: Dezentralität der Sicherheitsmechanismen;
  - P-009: Open-Source-Priorisierung;
  - P-012: automatisierte Anbindung;
  - P-014: Wiederverwendung vor Neuentwicklung;
  - P-016: Datenminimierung.
- Sicherheitsprofil ist FAPI 2.0 mit DPoP (API-K S. 19–20). Das FIT-Connect-SSP ist präferierter Nachnutzungskandidat für das Föderale Plattform Directory (API-K S. 44).
- Die Sicherheitsvorgaben gelten nach eigenem Anspruch für alle APIs der Verwaltung mit OAuth/OIDC (API-S S. 3), sind aber noch nicht verbindlich: „Das Projekt arbeitet aktuell daran die Sicherheitsvorgaben verbindlich festzulegen“ (API-S S. 4).

### 2.8 Weitere Veröffentlichungen

- **NEOSiP (OSIP):** G2G-Zielarchitektur mit zentral betriebener, „blinder“ Transportinfrastruktur, Ende-zu-Ende-verschlüsselt zwischen den Fachverfahren. Routing und Schema-Validierung wandern ins Fachverfahren, SDKs sind Teil des Produkts, Adapter nur befristet. Geprüft wird FIT-Connect als Transport (OSIP S. 3–4, S. 6). Das ist ein FIT-AB-nahes Referenzmuster für Transport ohne Inhaltseinsicht, keine Vorgabe.
- **FIT-AB-Stellungnahme 2022 (STN22):** Das OZG koppelte das Postfach rechtlich an das Nutzerkonto (STN22 S. 1). Keine der drei damaligen Postfachlösungen erfüllte die Kriterien SR5 API-First, SR7 Herstellerunabhängigkeit und SR8 Open Source (STN22 S. 2–3). Empfohlen wurden einheitliche Vorgaben für Postfachkomponenten (STN22 S. 4).
- **Neo-Steckbrief (NEO-ST):**
  - Begründet das Vorhaben damit, dass bisherige Lösungen „keine Ende-zu-Ende-Verschlüsselung“ hätten und die Architekturrichtlinien nicht vollständig erfüllten (NEO-ST S. 2).
  - Organisationen wünschen sich laut Steckbrief eher „API-basierte Zugänge“ (NEO-ST S. 1).
  - Das Matrix-Protokoll soll als Basis einer Kommunikationsinfrastruktur erprobt werden (NEO-ST S. 4).
  - ZBP und das ELSTER-Postfach könnten „langfristig ersetzt werden“ (NEO-ST S. 5).
- **IT-Landschaft 2021 (ITL):** historischer Stand, nach dem das Nutzerkonto die Authentifizierungs- und die Postfachfunktion „umfasst“ und Postfächer interoperabel sein sollen (ITL S. 29–31). Durch ZaPuK (Entkopplung) überholt. **[Indiz]**

## 3. Relevanz je d-box-Dimension

- **B1 Anbindung von Fachverfahren:**
  - API-First ist als MUSS geplant (RL20 Z. 2061) [Entwurf].
  - Geltend sind offene, dokumentierte Schnittstellen (RL19 S. 40, S. 51).
  - FIT-AB 2026/12 begünstigt FIT-Connect-SSP/SDK als Anbindungsweg (FAB Z. 21; FS32 S. 11). Für Antragsdaten ist FIT-Connect oder OSCI vorgeschrieben (EfA Z. 90; RL20 Z. 2068).
  - Ausgeschlossen werden proprietäre, undokumentierte Anbindungen.
- **B2 Zugang ohne Fachverfahren:** keine FIT-AB-Vorgabe gefunden. **[Indiz]** (Fehlanzeige)
- **B3 Adressierung:**
  - Begünstigt: zentrales Routing und Nutzung vorhandener Register (SAFE) (FS32 S. 17).
  - Der Rückkanal-Steckbrief benennt fehlende einheitliche Postkorb-Referenzen als Problem (ISS Z. 8ff.).
  - Keine verbindliche Vorgabe.
- **B4/B5 Inhalt, Formate, Nachweise:**
  - Interoperabilität über offene Standards und Profile wie XÖV (RL19 S. 14), Once-Only und Ersatz von Nachweisen durch Register (RL19 S. 19).
  - Maschinenlesbare Statusnachrichten mit JSON-Schema (FAB Z. 30).
  - Begünstigt strukturierte, standardisierte Inhalte. **[Indiz]** (Übertragung)
- **P2 Authentifizierung:**
  - Geltend: EfA NK1/NK2 (interoperables Nutzerkonto bzw. BundID, Organisationskonto) (EfA Z. 66–67).
  - Geplant: Mindestens BundID, eID oder EUDI-Wallet bzw. MUK (RL20 Z. 1421–1422) [Entwurf].
  - FIT-AB 2026/12 verlangt die Ertüchtigung von eID und V-PKI (FAB Z. 21).
  - Damit wird die Nutzung der staatlichen Identitätslösungen erzwungen und eigene Identitätslösungen der d-box werden ausgeschlossen. **[Indiz]** (Übertragung von Onlinediensten auf ein Postfach)
- **P3/P4/P10 Organisationszugang und Vertretung:** keine eigene Vorgabe. NK2 (Organisationskonto) ist geltend (EfA Z. 67); ZaPuK-Transition: MUK bleibt Authentifizierung (FS32 S. 17).
- **P5 Clients:**
  - Geltend: serverbasierte Bereitstellung, Zugriff über den Webbrowser, Client-Integration nur im Einzelfall (SOLL) (RL19 S. 47). Das begünstigt Web-Clients gegenüber Pflicht-Apps.
  - Die Leitlinien verlangen Offenheit für konkurrierende Dienste Dritter auf Basiskomponenten (LL S. 5). Das begünstigt offene Client-Ökosysteme, z. B. Matrix-Clients.
  - FIT-AB 2026/12 legt das zentrale Frontend in Bundesportal und Deutschland-App fest (FAB Z. 21). KERN wird geplant (RL20 Z. 1708) [Entwurf].
- **P6 Anbindung eigener Systeme:**
  - API-First mit UI auf denselben Schnittstellen (RL20 Z. 2061–2062) [Entwurf] spricht für gleichwertigen API-Zugang von Organisationen.
  - Der Neo-Steckbrief nennt den API-Bedarf von Unternehmen (NEO-ST S. 1).
  - Für die Absicherung sind die API-Autorisierungsinfrastruktur und FAPI 2.0 vorgesehen (API-K S. 19–20). Diese sind noch nicht verbindlich (API-S S. 4).
- **P9 Postfach und Nutzerkonto:**
  - Historisch gekoppelt (STN22 S. 1; ITL S. 29).
  - ZaPuK und FIT-AB entkoppeln: Authentifizierung bleibt bei BundID/MUK, das Postfach wird eigene Infrastruktur (FS32 S. 17).
  - EfA NK1 nennt das Postfach weiterhin als Teil des Nutzerkontos (EfA Z. 66); der Entwurf v2.0 nicht mehr (RL20 Z. 1421) [Entwurf].
- **Ü2 Vertraulichkeit:**
  - Geltend: EfA RT5 mit E2EE bis zur Behörde und V-PKI (EfA Z. 91); Kryptografie nach BSI TR (RL19 S. 54).
  - Geplant: TV-08 macht Inhaltsverschlüsselung bis zum Fachverfahren zur allgemeinen MUSS-Regel für Online-Dienste (RL20 Z. 2244–2246). AV-08 Regel 8 verlangt bei hohem Schutzbedarf eine Gestaltung, die staatliche Eingriffe ausschließt (RL20 Z. 759) [Entwurf].
  - FIT-AB 2026/12, die ZaPuK-Ziele und die FITKO-Seite begünstigen E2EE (FS32 S. 5, S. 19).
  - Ausgeschlossen wird damit eine reine Transportverschlüsselung mit Klartext im Backend. Eine Ausprägung mit Ver-/Entschlüsselung in der Infrastruktur (Proxy) ist nach EfA RT5 („bis zu einem von der … Behörde zu definierenden Endpunkt“) zulässig. **[Indiz]** (Auslegung)
- **Ü3 Echtheit:** V-PKI-Zertifikate (EfA Z. 91; RL20 Z. 2246); FIT-AB 2026/12 zur V-PKI (FAB Z. 21).
- **Ü4 Ereignisse und Bestätigungen:** Statusmonitor als Vorbild für maschinenlesbare Statusmeldungen (FAB Z. 30; AE Statusmonitor). Keine allgemeine Vorgabe.
- **Ü5 Interoperabilität mit Systemen außerhalb:**
  - Interoperabilität in allen EIF-Dimensionen (RL19 S. 14).
  - FIT-AB 2026/12 verlangt EU-Interoperabilität und Zusammenarbeit mit Gesundheit, Soziales und Justiz (FAB Z. 21).
  - Übergangsweise Bridges und Konverter (OSCI–Matrix) (FS32 S. 17, S. 19).
- **Ü6 Malware-Prüfung:** Schadprogrammabwehr ist MUSS (RL19 S. 54). Wie sie sich mit E2EE verträgt, regelt das FIT-AB nicht. **[Indiz]** (Fehlanzeige)
- **Ü7 Austauschstandard:**
  - Geltend: Marktstandards verwenden (Föderale Ergänzung, RL19 S. 14); offene Standards, keine herstellerspezifischen Austauschformate (LL S. 6).
  - FIT-AB 2026/11 und 2026/12 begünstigen klar Matrix (FAB Z. 21–22). Proprietäre Eigenprotokolle sind nach P-002/P-004 und LL nur als Übergang denkbar (API-K S. 10–11).
  - Für Standards ist FSFE-Offenheit geplant (RL20 Z. 124) [Entwurf].
  - OSCI/XTA bleibt für Antragsdaten und Justiz zulässig (EfA Z. 90; FS32 S. 19).
- **I1 Betrieb und Governance:**
  - FIT-AB 2026/12: Koordination durch den Bund im D-Stack, Backends „in voneinander unabhängigen Betriebsorganisationen“ für Privatpersonen und Organisationen (FAB Z. 21). Das begünstigt eine Trennung der Betreiber und lässt die Zuordnung zu Bund und FITKO offen (FS32 S. 25 gegenüber FAB Z. 21).
  - Open Source (RL19 S. 23), Herstellerunabhängigkeit (RL19 S. 27), Veröffentlichung auf openCode (RL19 S. 23).
  - Die Leitlinien begünstigen zentrale Bereitstellung durch IT-PLR, Bund oder ausgewählte Länder (LL S. 4).
  - Konsolidierung paralleler Lösungen (RL19 S. 32).
- **I2 Datenhaltung und Versand:** Ein Matrix-Backend für Privatpersonen und eines für Organisationen mit getrennter Datenhaltung (FS32 S. 9; FAB Z. 21). Datenminimierung (API-K S. 12, P-016).
- **I3 Betriebsmodell für Organisationen:**
  - Begünstigt: zentrale Organisations-Backends mit SSP/SDK (FAB Z. 21; FS32 S. 11).
  - Geplant: Cloud nach DVC (RL20 Z. 961) [Entwurf]. Geltend: DVS/DVC und SCS als Betriebsumgebungen (RL19 S. 58).
- **I4 Funktionspostfächer und interne Bearbeitung:** außerhalb der FIT-AB-Zuständigkeit (interne Architekturen, RM Z. 68). **[Indiz]**
- **I5 Aufnahme in den Verbund:**
  - FIT-Connect-SSP als „föderale Rollout- und Anbindungsinfrastruktur“ (FAB Z. 21).
  - Automatisierte Anbindung und Registrierung (API-K S. 12, P-012). Einheitliche Anschlussbedingungen nach NEOSiP-Muster (OSIP S. 5).
  - Architekturrelevante Entscheidungen erfordern die Einbindung des FIT-AB (RM Z. 128).
- **R1–R4 Recht:**
  - Das FIT-AB setzt kein materielles Recht.
  - Die Leitlinien verlangen technikneutrale Gesetze ohne architektonische Vorfestlegung (LL S. 7).
  - Die OZSV macht die Architekturrichtlinie für Systeme des übergreifenden Zugangs rechtsverbindlich (OZSV Z. 28–32). Das betrifft R4 (Teilnahme der Behörden) nur mittelbar. **[Indiz]**
  - Zu Schriftformersatz, Teilnahmepflicht und Bekanntgabe gibt es keine FIT-AB-Vorgabe. **[Indiz]** (Fehlanzeige)

## 4. Offene Punkte

- **Beschluss vom 17.11.2026 (33. Sitzung):** Wortlaut, Nummer (vermutlich 2026/15 ff.) und weitere Beschlüsse der Sitzung sind unbekannt (ISS Z. 232; SIT Z. 36–44). Die Beschlussliste sollte nach Veröffentlichung erneut geprüft werden. **[Annahme]** (Nummerierung)
- **Bekanntmachung der Architekturrichtlinie im Bundesanzeiger nach § 1 Abs. 2 OZSV:** nicht geprüft. Ohne sie fehlt die Bezugsfassung für § 1 Abs. 1 OZSV.
- **Einordnung der d-box unter § 1 OZSV:** Ob ein zentrales Postfach ein System „für den übergreifenden informationstechnischen Zugang zu den Verwaltungsleistungen“ ist, wurde nicht geprüft. Plausibel, weil Bekanntgabe und Rückkanal zum Verwaltungsverfahren gehören. **[Indiz]**
- **Entwurf v2.0:** Beschlusszeitpunkt (FIT-AB, dann IT-PLR) offen. Endgültig sind weder die Fassung von TV-08 (E2EE für alle Online-Dienste), AV-08 Regel 8 und TV-02 (API-First) noch der Wegfall der Postfachkomponente in FV-01.
- **Trägerfrage der Backends:** Der Beschlussvorschlag nannte Bund und FITKO, der Beschluss nennt keinen Träger (FS32 S. 25; FAB Z. 21). Wer sich in der FIT-AB-Sitzung wie positioniert hat, ist nicht dokumentiert (Protokolle nicht öffentlich).
- **Verbindlichkeit der API-Sicherheitsvorgaben (FAPI 2.0):** noch in Arbeit (API-S S. 4).
- **Verhältnis E2EE zu Malware-Prüfung (TV-08 Regel 3 gegenüber RT5):** vom FIT-AB nicht aufgelöst.
- **Nicht auswertbar:** Status-Updates ZaPuK vom 23.06. und 06.10.2026 (Bild- bzw. Schriftkodierung), Issue-Kommentare (Anmeldung nötig), interne Nextcloud-Ablagen, Geschäftsordnung des FIT-AB.
