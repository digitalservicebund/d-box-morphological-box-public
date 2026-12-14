# Bewertung: 3×3-Matrix der Varianten

Die neun Varianten ergeben sich aus dem Kreuzprodukt von drei Vertraulichkeitsstufen ([vertraulichkeit/vertraulichkeit_kurzfassung.csv](../../vertraulichkeit/vertraulichkeit_kurzfassung.csv)) und drei Betriebsmodellen ([vergleich_betrieb/kompakt.csv](../../vergleich_betrieb/kompakt.csv)). Die Stufe „Ende-zu-Ende mit technischem Nutzer mit Schlüsseln“ ist nicht Teil der Matrix.

## Achsen

| Kürzel | Vertraulichkeitsstufe | Kern |
|---|---|---|
| **V1** | Transport- und Speicherverschlüsselung | keine Ende-zu-Ende-Verschlüsselung, Betreiber des Postfach-Backends kann Inhalte lesen |
| **V2** | Ende-zu-Ende bis Organisationsgrenze | Betreiber sieht keine Inhalte, Organisation sieht alle Vorgänge an zentraler Stelle, interne Verteilung über eigenes Protokoll |
| **V3** | Ende-zu-Ende bis Endgerät | Klartext nur auf dem Endgerät |

| Kürzel | Betriebsmodell | Kern |
|---|---|---|
| **B1** | Ein staatlicher Betreiber | ein zentrales staatliches Backend für alle |
| **B2** | Staatlich-föderierter Verbund (Hybrid) | föderierte Backends nach einem Standard |
| **B3** | Markt / Offener Betreiberverbund | private oder dezentrale Backends nach gemeinsamem Standard |

## Nicht empfohlene Varianten

Wir schließen sieben der neun Varianten aus:

- V1 in jeder Betriebsvariante
- V3 in jeder Betriebsvariante
- B3 in jeder Vertraulichkeitsstufe

Übrig bleiben **V2-B1** (Variante 1) und **V2-B2** (Variante 2), siehe [README.md](../README.md). Die Gründe für die Ausschlüsse stehen in den folgenden Abschnitten.

| | **V1** Transport/Speicher | **V2** Organisationsgrenze | **V3** Endgerät |
|---|---|---|---|
| **B1** Ein Betreiber | ~~V1-B1~~ | **V2-B1** | ~~V3-B1~~ |
| **B2** Verbund | ~~V1-B2~~ | **V2-B2** | ~~V3-B2~~ |
| **B3** Markt | ~~V1-B3~~ | ~~V2-B3~~ | ~~V3-B3~~ |

## Gründe

### Gegen V1 (Nur Transport- und Speicherverschlüsselung)

1. **Betreiber und Subunternehmer haben vollen Zugriff auf alle Inhalte.** Der Betreiber des Postfach-Backends hat Zugriff auf Inhalt und Anhänge, Absender:in und Empfänger:in, Zeitpunkte und IP-Adressen, „alles, jederzeit“ ([Kurzfassung](../../vertraulichkeit/vertraulichkeit_kurzfassung.csv)). Speicher- und Transportverschlüsselung nutzen Schlüssel des Betreibers und schützen nicht vor ihm ([Stufen](../../vertraulichkeit/vertraulichkeit_stufen.csv)). Das gilt auch für potenzielle Subunternehmer des Betreibers, die im Betrieb Zugriff auf Systeme oder Schlüssel haben (Zeile „Dritte“ in der Kurzfassung).
2. **Ein Leak betrifft alle Behörden und alle Bürger:innen.** Ein Leak (auch ein internes) enthielte potenziell die gesamte Behördenkommunikation mit allen Nutzenden der d-box. Je mehr Stellen mit Betriebszugriff, desto mehr Angriffs- und Leckpunkte.
3. **Schutzbedarf Vertraulichkeit „sehr hoch“.** Die angenommene Einstufung nennt Steuer-, Sozial-, Gesundheits- und Justizdaten und einen Kumulationseffekt durch die Bündelung aller Personen an einer Stelle ([Pflichten](../pflichten.md#einstufung), Abschnitt „Einstufung“; Entwurf, nicht förmlich festgestellt). Mit V1 liegt dieser Bestand für den Betreiber im Klartext vor.
4. **Härtung.** Ein Server mit Klartext der gesamten Kommunikation wird zum sicherheitskritischen System und müsste entsprechend aufwendig gehärtet werden ([ZaPuK ADR-1100](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1100-Bilaterale-Kommunikation-Festlegung-E2EE-Endpunkte.md)).
5. **Nachrüsten nicht vorgesehen.** Die Pflichten sehen Ende-zu-Ende-Verschlüsselung von Beginn an vor, weil sie sich nicht nachrüsten lässt ([Pflichten](../pflichten.md), Abschnitt „Qualität und Architektur“). V1 würde diese Vorgabe verfehlen.
6. **Erwartung der Nutzenden.** Privatpersonen erwarten, dass ihre Daten nur von der zuständigen Person gelesen werden können ([ZaPuK ADR-1100](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1100-Bilaterale-Kommunikation-Festlegung-E2EE-Endpunkte.md)).
7. **Vorbilder sind keine Begründung.** BundID, Unternehmenskonto im Postfach 2.0, ELSTER und GOV.UK Notify arbeiten mit V1, Dänemark und Norwegen vermutlich auch (jeweils nur Indiz). Das zeigt, dass V1 technisch einfach ist (Aufwand „gering“), nicht dass es für den Schutzbedarf der d-box genügt.

**Der Ausschluss von V1 folgt diesen Empfehlungen und Vorgaben:**

- **OZG:** Die Gesetzesbegründung zu § 2 Abs. 7 OZG (OZGÄndG, Juli 2024) sieht für das Nutzerkontopostfach den Umstieg auf Ende-zu-Ende-Verschlüsselung vor ([Beschlussempfehlung des Innenausschusses, BT-Drs. 20/10417, S. 24](../../sources/BundID-ZBP/quellen/recht-governance/BT-Drs_20-10417_Beschlussempfehlung_Ausschuss_OZGAendG.pdf); eingeordnet in den [Nationalen Vorgaben](../../sources/Nationale-Vorgaben-Richtlinien/Nationale-Vorgaben-Richtlinien-Zusammenfassung.md), Ergebnis 5; Treiber BD8 in [Neo](../../sources/neo-solution-architecture-develop/01_introduction_and_goals.md)).
- **IT-Planungsrat:** Beschluss 2024/28 nennt die Förderung Ende-zu-Ende-verschlüsselter Lösungskonzepte als Projektziel ([ZaPuK ADR-0012](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-0012-Ende-zu-Ende-Verschlüsselungsschicht.md)).
- **ZaPuK-Anforderung SIC_VER_ÜBE_032:** Die Verschlüsselung darf weder vom Betreiber noch von Dritten gebrochen, umgangen oder entschlüsselt werden können (ADR-0012, ADR-1100).
- **ZaPuK ADR-1100:** Zero Trust ([ADR-1100](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1100-Bilaterale-Kommunikation-Festlegung-E2EE-Endpunkte.md)).

**Für V1 spräche:** geringster technischer Aufwand. Der Funktionsumfang ist wie in V2 voll (Funktionspostfächer mit Vertretung).

**Zusammenfassung:** Wir empfehlen V1 in keiner Betriebsvariante, da der Vorteil die Gefahren bei weitem nicht aufwiegt.

### Gegen V3 (Ende-zu-Ende bis Endgerät)

1. **Keine automatische Übernahme in Fachverfahren und E-Akte.** Die Organisation hat keinen Zugriff auf den Klartext. Die Übernahme in Fachverfahren und E-Akte ist nur von Hand durch Sachbearbeitende möglich ([Kurzfassung](../../vertraulichkeit/vertraulichkeit_kurzfassung.csv)). Der Export ist nur über die E2EE-Endpunkte möglich. Am Endgerät müssen die Teilnehmenden „komplexe Prozesse“ selbst umsetzen und tragen Mehraufwand ([ZaPuK ADR-1135](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1135-Veraktung-und-Aufbewahrung.md), Option C). Die Pflichten verlangen aber, Nachrichten und Quittungen in die E-Akte zu übernehmen ([Pflichten](../pflichten.md), Abschnitt „Aufbewahrung und Beweiswerterhaltung“).
2. **Keine verlässlichen Funktionspostfächer, Vertretung und Weiterarbeit.** Funktionspostfächer mit automatischer Vertretung gibt es nur mit einem technischen Nutzer ohne Schlüssel, sonst ist Vertretung nur von Hand durch Moderation möglich. Frühere Nachrichten sehen neue Mitglieder nur, wenn jemand die Schlüssel weitergibt. Fallen alle Teilnehmenden aus, gibt es keinen Zugriff mehr ([Kurzfassung](../../vertraulichkeit/vertraulichkeit_kurzfassung.csv)). ZaPuK bewertet das genauso: Bearbeitungsvertretung sei ohne technischen Nutzer „nicht möglich“, adressierbare Funktionspostfächer mit automatisierter Vertretung „nicht umsetzbar“ ([ZaPuK ADR-1101](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1101-Mehrbenutzer-Kommunikation-Festlegung-E2EE-Endpunkte.md), Option A; ebenso [ADR-1102](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1102-Umsetzung-von-Funktionspostfächern-und-Vorgangsräumen.md) und [ADR-1109](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1109-Raumtopologie-Funktionspostfaecher.md)). Die Pflichten sehen Regeln zu Vertretung und Übergabe an Berechtigte vor, weil sonst Bescheide in verwaisten Postfächern landen und Fristen laufen ([Pflichten](../pflichten.md), Abschnitt „Lebenszyklus des Postfachs“).
3. **Schlüsselverlust bedeutet Datenverlust.** Bei Verlust des Endgeräts sind die Nachrichten ohne Backup des Schlüssels verloren ([ZaPuK ADR-1100](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1100-Bilaterale-Kommunikation-Festlegung-E2EE-Endpunkte.md)). Das Verlustrisiko ist besonders bei Privatpersonen hoch, die meist ein einziges Gerät nutzen und lange Wiederherstellungsschlüssel ablehnen ([ZaPuK ADR-1147](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1147-Schluesselwiederherstellung.md)). Die Pflichten verlangen aber, dass Quittungen und Ausfallzeiten beweissicher aufbewahrt werden ([Pflichten](../pflichten.md), Abschnitt „Betrieb“), und einen Export mit Quittungen und Signaturen samt langfristiger Beweiswerterhaltung ([Pflichten](../pflichten.md), Abschnitt „Aufbewahrung und Beweiswerterhaltung“).
4. **Serverseitige Dienste entfallen.** Suche ist nur im Client möglich, serverseitige Archivierung nicht ([ZaPuK ADR-1100](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1100-Bilaterale-Kommunikation-Festlegung-E2EE-Endpunkte.md)). Auch die Malware-Prüfung kann nur auf dem Endgerät stattfinden, nicht zentral oder im Server der Organisation ([Querschnittsthemen](../../vertraulichkeit/vertraulichkeit_querschnittsthemen.csv)). Ob und wie gut geprüft wird, hängt vom Endgerät ab. Privatpersonen ohne Schutzsoftware bleiben ungeschützt ([ZaPuK ADR-1130](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1130-Malware-Prüfung.md), Option B; serverseitige Dienste „nicht umsetzbar“ nach [ADR-1101](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1101-Mehrbenutzer-Kommunikation-Festlegung-E2EE-Endpunkte.md), Option A).
5. **Hoher technischer Aufwand.** Alle Beteiligten brauchen Ende-zu-Ende-fähige Clients ([Kurzfassung](../../vertraulichkeit/vertraulichkeit_kurzfassung.csv)).

**Der Ausschluss von V3 folgt diesen Empfehlungen und Vorgaben:**

- **ADR-1101, Option A (E2EE ohne Automatisierung):** entspricht V3. Nachteile laut ZaPuK: Bearbeitungsvertretung nur manuell, keine serverseitigen Dienste, keine automatisierten Funktionspostfächer, kein Zugriff bei Ausfall aller Teilnehmenden ([ADR-1101](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1101-Mehrbenutzer-Kommunikation-Festlegung-E2EE-Endpunkte.md))
- **ADR-1135 (Veraktung):** Archivierung nur an E2EE-Endpunkten, am Endgerät mit komplexen Prozessen und Mehraufwand ([ADR-1135](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1135-Veraktung-und-Aufbewahrung.md))
- **ADR-1130 (Malware-Prüfung):** am Endgerät hängt die Prüfqualität vom Gerät ab ([ADR-1130](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1130-Malware-Prüfung.md))

**Für V3 spräche:** höchster Schutz, „die sicherste Option“ ([ADR-1101](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1101-Mehrbenutzer-Kommunikation-Festlegung-E2EE-Endpunkte.md)). Klartext liegt nur auf dem Endgerät, weder der Betreiber noch die Organisation können Inhalte lesen, und ein Leak auf Serverseite enthielte keine Inhalte.

**Zusammenfassung:** Wir empfehlen V3 in keiner Betriebsvariante, weil Verwaltung und Organisationen ihre Vorgänge damit nicht verlässlich bearbeiten können (Funktionspostfächer, Vertretung, Fachverfahren, Schlüsselverlust).

### Gegen B3 (Markt / Offener Betreiberverbund)

1. **Kein tragfähiger Markt, längste Vorlaufzeit.** Das Hauptrisiko ist, dass ohne Nutzende keine Anbieter einsteigen und ohne Anbieter keine Nutzenden ([Betriebsvergleich kompakt](../../vergleich_betrieb/kompakt.csv)). Hinzu kommen Rechtsgrundlage, Zulassung und das Gewinnen von Marktteilnehmern, daher die längste Vorlaufzeit und das höchste Umsetzungsrisiko ([Betriebsvergleich detailliert](../../vergleich_betrieb/detailliert.csv)). Wegen der geringen Marktakzeptanz und des Rückzugs privater Anbieter bei De-Mail ist das Modell in Deutschland vorbelastet.
2. **Ungleiches Sicherheitsniveau: Das schwächste Glied bestimmt.** Das Gesamtniveau hängt an der Durchsetzung der Zulassungskriterien ([Betriebsvergleich detailliert](../../vergleich_betrieb/detailliert.csv)). Die Pflichten verlangen bei mehreren Betreibern ein gleiches Sicherheitsniveau, weil die schwächste Instanz die Sicherheit bestimmt und Vorfälle alle Instanzen betreffen können ([Pflichten](../pflichten.md), Abschnitt „IT-Sicherheit“). Je mehr und je unterschiedlicher die Betreiber sind, desto aufwendiger ist die Durchsetzung.
3. **Metadaten liegen bei vielen Betreibern.** Auch mit Ende-zu-Ende-Verschlüsselung bleiben Metadaten sichtbar, und schon sie verraten viel ([Pflichten](../pflichten.md#einstufung), Abschnitte „Einstufung“ und „Steuergeheimnis und andere besondere Geheimnisse“). Verbindungsdaten von Privatpersonen lassen Rückschlüsse auf Lebenslagen zu und sollen vor dem Zugriff des Staates und vor Cyberangriffen geschützt werden ([ZaPuK ADR-1114](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1114-Getrennter-Betrieb-der-zentralen-Postfach-Backends-nach-Teilnehmendengruppen.md)). Im Marktmodell sind dafür Aufsicht und vertragliche Absicherung gegen kommerzielle Zweitverwertung nötig ([Betriebsvergleich kompakt](../../vergleich_betrieb/kompakt.csv), [detailliert](../../vergleich_betrieb/detailliert.csv)). Der Schutz der Metadaten ist nach ZaPuK von außen schwer prüfbar und auf juristische Durchsetzung angewiesen ([ZaPuK ADR-1145](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1145-Anschlussbedingungen-und-Foederationskontrolle.md)).
4. **Hoher Aufwand für Zulassung und Aufsicht.** Zertifizierung und laufende Prüfung binden beträchtliche Ressourcen und verlangsamen den Anschluss ([ZaPuK ADR-0004](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-0004-Bereitstellung-von-Postfach-Backends.md), Option 3; [ADR-1145](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1145-Anschlussbedingungen-und-Foederationskontrolle.md), Option A). Ohne Prüfung hängt die Sicherheit am Engagement der Betreiber (ADR-1145, Option B). Die Pflichten sehen bei mehreren Betreibern Zulassung und Audits vor ([Pflichten](../pflichten.md), Abschnitt „Betrieb“). Dazu kommt dauerhafter Aufwand für Akkreditierung, SLA-Kontrolle und Streitbeilegung ([Betriebsvergleich detailliert](../../vergleich_betrieb/detailliert.csv)).
5. **Hohe Regulierungs- und Transaktionskosten.** Nötig sind ein Zulassungsregime, Ausschreibungen oder Entgeltregulierung (Schweden, Norwegen) sowie Regeln für Insolvenz und Ausstieg privater Betreiber. Die Gesamtkosten können steigen ([Betriebsvergleich detailliert](../../vergleich_betrieb/detailliert.csv)). Fällt die d-box unter einen qualifizierten Zustelldienst (QERDS), müsste jeder Betreiber selbst qualifizierter Vertrauensdiensteanbieter sein ([Pflichten](../pflichten.md), Abschnitt „Vertrauensdienste (eIDAS)“).
6. **Marktbetreiber sind in der Praxis nicht Ende-zu-Ende.** In Norwegen verschlüsseln Behörden nur bis zum Postfachanbieter. Der Schlüssel gehört nach den Quellen dem Postfachanbieter, der Anbieter kann den Inhalt daher vermutlich entschlüsseln, Ende-zu-Ende bis zur Person ist nicht belegt (Indiz, [Referenzen Norwegen](../../sources/Referenzen-Digital-Postkasse-Norwegen.md)). Ein Marktmodell mit V2 oder V3 hätte kein Vorbild.
7. **Schwache Steuerung der Weiterentwicklung.** Änderungen am Gesamtstandard sind sehr träge, weil Marktteilnehmer abwärtskompatibel bleiben müssen. Der NKR warnt, dass reine Koordination Fragmentierung selten ausgleicht ([Betriebsvergleich detailliert](../../vergleich_betrieb/detailliert.csv)). Ende-zu-Ende-Verschlüsselung und Post-Quanten-Umstellung müssten dann über viele Betreiber koordiniert werden ([Pflichten](../pflichten.md), Abschnitte „Qualität und Architektur“ und „IT-Sicherheit“).
8. **Inkompatibilität zwischen Anbietern.** Jeder Anbieter bringt eigene Apps und Clients mit ([Betriebsvergleich kompakt](../../vergleich_betrieb/kompakt.csv)). Ohne Zwang sinkt dadurch die Nutzung ([Betriebsvergleich detailliert](../../vergleich_betrieb/detailliert.csv)). Ende-zu-Ende-Verschlüsselung, Schlüsselverwaltung und Funktionspostfächer müssten in allen Backends und Clients kompatibel umgesetzt sein, denn Interoperabilität aller Postfach-Backends ist erforderlich ([ZaPuK ADR-0004](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-0004-Bereitstellung-von-Postfach-Backends.md), Option 1). Je mehr unabhängige Implementierungen, desto höher das Risiko von Abweichungen und Inkompatibilitäten (eigene Einschätzung).
9. **Widerspricht dem Wesen des Deutschland-Stacks.** Der Deutschland-Stack wird federführend durch den Bund aufgebaut und soll einen einheitlichen, verbindlichen Plattformkern aus Basisdiensten bilden, darunter das Postfach. Bund, Länder und Kommunen streben an, diese Lösungen bei Neu- und Weiterentwicklungen zu nutzen ([IT-Planungsrat B-2026/03-IT](../../sources/BundID-ZBP/quellen/recht-governance/IT-PLR_B-2026-03-IT_Deutschland-Stack.md)). Ein Markt konkurrierender Anbieter mit eigenen Frontends ist kein einheitlicher Basisdienst, sondern ein Nebeneinander verschiedener Lösungen, und die Standardsetzung läge bei den Marktteilnehmern statt beim Bund (eigene Einschätzung).
10. **Geringer Mehrwert gegenüber B2.** Offene Anbindung weiterer Betreiber ist auch im Verbund möglich: ZaPuK lässt Backends Dritter nach Anschlussvertrag und Aufnahme in die Föderationsliste zu ([ADR-1145](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1145-Anschlussbedingungen-und-Foederationskontrolle.md)). Dort bleiben Betreiber bekannte und haftbare Organisationen, Privatpersonen nutzen das zentrale Backend. B2 bietet damit die verteilte Betriebsverantwortung, ohne einen Markt aufbauen zu müssen (eigene Einschätzung).

**Der Ausschluss von B3 folgt diesen Empfehlungen und Vorgaben:**

- **Pflichten:** gleiches Sicherheitsniveau aller Betreiber über verbindliche Anschlussbedingungen und übergreifende Steuerung ([Pflichten](../pflichten.md), Abschnitte „IT-Sicherheit“ und „Betrieb“)
- **IT-Planungsrat B-2026/03-IT:** einheitlicher Plattformkern mit dem Basisdienst Postfach, federführend durch den Bund ([Beschluss](../../sources/BundID-ZBP/quellen/recht-governance/IT-PLR_B-2026-03-IT_Deutschland-Stack.md))
- **ZaPuK ADR-1145:** Betreiber sind bekannte und haftbare Organisationen, Aufnahme und Ausschluss über die Föderationsliste ([ADR-1145](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1145-Anschlussbedingungen-und-Foederationskontrolle.md))
- **ZaPuK ADR-1114:** Privatpersonen nutzen das zentrale Backend, damit Verbindungsdaten besonders geschützt sind ([ADR-1114](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1114-Getrennter-Betrieb-der-zentralen-Postfach-Backends-nach-Teilnehmendengruppen.md))

**Für B3 spräche:** Wahlfreiheit für Nutzende und geringere staatliche Direktinvestitionen in den Betrieb ([Betriebsvergleich detailliert](../../vergleich_betrieb/detailliert.csv)).

**Zusammenfassung:** Wir empfehlen B3 in keiner Vertraulichkeitsstufe, da denkbare Vorteile die Aufwände und Risiken bei weitem nicht aufwiegen.
