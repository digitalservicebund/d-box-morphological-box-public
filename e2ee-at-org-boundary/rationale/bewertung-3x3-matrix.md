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

Übrig bleiben **V2-B1** (Variante 1) und **V2-B2** (Variante 2), siehe [README.md](../README.md). Die Gründe für die Ausschlüsse stehen in den folgenden Abschnitten, für B3 sind sie noch zu sammeln.

| | **V1** Transport/Speicher | **V2** Organisationsgrenze | **V3** Endgerät |
|---|---|---|---|
| **B1** Ein Betreiber | ~~V1-B1~~ | **V2-B1** | ~~V3-B1~~ |
| **B2** Verbund | ~~V1-B2~~ | **V2-B2** | ~~V3-B2~~ |
| **B3** Markt | ~~V1-B3~~ | ~~V2-B3~~ | ~~V3-B3~~ |

## Gründe

### Gegen V1 (Nur Transport- und Speicherverschlüsselung)

1. **Betreiber und Subunternehmer haben vollen Zugriff auf alle Inhalte.** Der Betreiber des Postfach-Backends hat Zugriff auf Inhalt und Anhänge, Absender:in und Empfänger:in, Zeitpunkte und IP-Adressen, „alles, jederzeit“ ([Kurzfassung](../../vertraulichkeit/vertraulichkeit_kurzfassung.csv)). Speicher- und Transportverschlüsselung nutzen Schlüssel des Betreibers und schützen nicht vor ihm ([Stufen](../../vertraulichkeit/vertraulichkeit_stufen.csv)). Das gilt auch für potenzielle Subunternehmer des Betreibers, die im Betrieb Zugriff auf Systeme oder Schlüssel haben (Zeile „Dritte“ in der Kurzfassung).
2. **Ein Leak betrifft alle Behörden, alle Bürger:innen.** Ein Leak (auch ein internes) enthielte potenziell die gesamte Behördenkommunikation mit allen Nutzenden der d-box. Je mehr Stellen mit Betriebszugriff, desto mehr Angriffs- und Leckpunkte.
3. **Schutzbedarf Vertraulichkeit „sehr hoch“.** Die angenommene Einstufung nennt Steuer-, Sozial-, Gesundheits- und Justizdaten und einen Kumulationseffekt durch die Bündelung aller Personen an einer Stelle ([Pflichten](../pflichten.md), Entwurf, nicht förmlich festgestellt). Mit V1 liegt dieser Bestand für den Betreiber im Klartext vor.
6. **Härtung.** Ein Server mit Klartext der gesamten Kommunikation wird zum sicherheitskritischen System und müsste entsprechend aufwendig gehärtet werden ([ZaPuK ADR-1100](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1100-Bilaterale-Kommunikation-Festlegung-E2EE-Endpunkte.md)).
4. **Nachrüsten nicht vorgesehen.** Die Pflichten sehen Ende-zu-Ende-Verschlüsselung von Beginn an vor, weil sie sich nicht nachrüsten lässt ([Pflichten](../pflichten.md)). V1 würde diese Vorgabe verfehlen.
5. **Erwartung der Nutzenden.** Privatpersonen erwarten, dass ihre Daten nur von der zuständigen Person gelesen werden ([ZaPuK ADR-1100](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1100-Bilaterale-Kommunikation-Festlegung-E2EE-Endpunkte.md)).
7. **Vorbilder sind keine Begründung.** BundID, Unternehmenskonto im Postfach 2.0, ELSTER und GOV.UK Notify arbeiten mit V1, Dänemark und Norwegen vermutlich auch (jeweils nur Indiz). Das zeigt, dass V1 technisch einfach ist (Aufwand „gering“), nicht dass es für den Schutzbedarf der d-box genügt.

**Der Ausschluss von V1 folgt diesen Empfehlungen und Vorgaben:**

- **OZG:** Die Gesetzesbegründung zu § 2 Abs. 7 OZG (OZGÄndG, Juli 2024) sieht für das Nutzerkontopostfach den Umstieg auf Ende-zu-Ende-Verschlüsselung vor ([Neo, Treiber BD8](../../sources/neo-solution-architecture-develop/01_introduction_and_goals.md)).
- **IT-Planungsrat:** Beschluss 2024/28 nennt die Förderung Ende-zu-Ende-verschlüsselter Lösungskonzepte als Projektziel ([ZaPuK ADR-0012](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-0012-Ende-zu-Ende-Verschlüsselungsschicht.md)).
- **ZaPuK-Anforderung SIC_VER_ÜBE_032:** Die Verschlüsselung darf weder vom Betreiber noch von Dritten gebrochen, umgangen oder entschlüsselt werden können (ADR-0012, ADR-1100).
- **ZaPuK ADR-1100:** Zero Trust ([ADR-1100](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1100-Bilaterale-Kommunikation-Festlegung-E2EE-Endpunkte.md)).

**Für V1 spräche:** geringster technischer Aufwand. Der Funktionsumfang ist wie in V2 voll (Funktionspostfächer mit Vertretung).

**Zusammenfassung:** Wir empfehlen V1 in keiner Betriebsvariante, da der Vorteil die Gefahren bei weitem nicht aufwiegt.

### Gegen V3 (Ende-zu-Ende bis Endgerät)

1. **Keine automatische Übernahme in Fachverfahren und E-Akte.** Die Organisation hat keinen Zugriff auf den Klartext, die Übernahme in Fachverfahren und E-Akte ist nur von Hand durch Sachbearbeitende möglich ([Kurzfassung](../../vertraulichkeit/vertraulichkeit_kurzfassung.csv)). Der Export ist nur über die E2EE-Endpunkte möglich, am Endgerät müssen die Teilnehmenden „komplexe Prozesse“ selbst umsetzen und tragen Mehraufwand ([ZaPuK ADR-1135](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1135-Veraktung-und-Aufbewahrung.md), Option C). Die Pflichten verlangen aber, Nachrichten und Quittungen in die E-Akte zu übernehmen ([Pflichten](../pflichten.md), Aufbewahrung).
2. **Keine verlässlichen Funktionspostfächer, Vertretung und Weiterarbeit.** Funktionspostfächer mit automatischer Vertretung gibt es nur mit einem technischen Nutzer ohne Schlüssel, sonst ist Vertretung nur von Hand durch Moderation möglich, frühere Nachrichten sehen neue Mitglieder nur, wenn jemand die Schlüssel weitergibt, und fallen alle Teilnehmenden aus, gibt es keinen Zugriff mehr ([Kurzfassung](../../vertraulichkeit/vertraulichkeit_kurzfassung.csv)). ZaPuK bewertet das genauso: Bearbeitungsvertretung sei ohne technischen Nutzer „nicht möglich“, adressierbare Funktionspostfächer mit automatisierter Vertretung „nicht umsetzbar“ ([ZaPuK ADR-1101](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1101-Mehrbenutzer-Kommunikation-Festlegung-E2EE-Endpunkte.md), Option A; ebenso [ADR-1102](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1102-Umsetzung-von-Funktionspostfächern-und-Vorgangsräumen.md) und [ADR-1109](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1109-Raumtopologie-Funktionspostfaecher.md)). Die Pflichten sehen Regeln zu Vertretung und Übergabe an Berechtigte vor, weil sonst Bescheide in verwaisten Postfächern landen und Fristen laufen ([Pflichten](../pflichten.md), Lebenszyklus).
3. **Schlüsselverlust bedeutet Datenverlust.** Bei Verlust des Endgeräts sind die Nachrichten ohne Backup des Schlüssels verloren ([ZaPuK ADR-1100](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1100-Bilaterale-Kommunikation-Festlegung-E2EE-Endpunkte.md)). Das Verlustrisiko ist besonders bei Privatpersonen hoch, die meist ein einziges Gerät nutzen und lange Wiederherstellungsschlüssel ablehnen ([ZaPuK ADR-1147](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1147-Schluesselwiederherstellung.md)). Die Pflichten verlangen aber, dass Quittungen und Nachrichten beweissicher aufbewahrt werden.
4. **Serverseitige Dienste entfallen.** Suche ist nur im Client möglich, serverseitige Archivierung nicht ([ZaPuK ADR-1100](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1100-Bilaterale-Kommunikation-Festlegung-E2EE-Endpunkte.md)). Auch die Malware-Prüfung kann nur auf dem Endgerät stattfinden, nicht zentral oder im Server der Organisation ([Querschnittsthemen](../../vertraulichkeit/vertraulichkeit_querschnittsthemen.csv)). Ob und wie gut geprüft wird, hängt vom Endgerät ab, Privatpersonen ohne Schutz sind ungeschützt ([ZaPuK ADR-1130](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1130-Malware-Prüfung.md), Option B; serverseitige Dienste „nicht umsetzbar“ nach [ADR-1101](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1101-Mehrbenutzer-Kommunikation-Festlegung-E2EE-Endpunkte.md), Option A).
5. **Hoher technischer Aufwand.** Alle Beteiligten brauchen Ende-zu-Ende-fähige Clients ([Kurzfassung](../../vertraulichkeit/vertraulichkeit_kurzfassung.csv)).

**Der Ausschluss von V3 folgt diesen Empfehlungen und Vorgaben:**

- **ADR-1101, Option A (E2EE ohne Automatisierung):** entspricht V3. Nachteile laut ZaPuK: Bearbeitungsvertretung nur manuell, keine serverseitigen Dienste, keine automatisierten Funktionspostfächer, kein Zugriff bei Ausfall aller Teilnehmenden ([ADR-1101](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1101-Mehrbenutzer-Kommunikation-Festlegung-E2EE-Endpunkte.md))
- **ADR-1135 (Veraktung):** Archivierung nur an E2EE-Endpunkten, am Endgerät mit komplexen Prozessen und Mehraufwand ([ADR-1135](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1135-Veraktung-und-Aufbewahrung.md))
- **ADR-1130 (Malware-Prüfung):** am Endgerät hängt die Prüfqualität vom Gerät ab ([ADR-1130](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1130-Malware-Prüfung.md))

**Für V3 spräche:** höchster Schutz, „die sicherste Option“ ([ADR-1101](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1101-Mehrbenutzer-Kommunikation-Festlegung-E2EE-Endpunkte.md)). Klartext liegt nur auf dem Endgerät, weder der Betreiber noch die Organisation können Inhalte lesen, und ein Leak auf Serverseite enthielte keine Inhalte.

**Zusammenfassung:** Wir empfehlen V3 in keiner Betriebsvariante, weil die Verwaltung ihre Vorgänge damit nicht verlässlich bearbeiten kann (Funktionspostfächer, Vertretung, Fachverfahren, Schlüsselverlust).

### Gegen B3

_Noch zu sammeln._
