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

Übrig bleiben **V2-B1** (Variante 1) und **V2-B2** (Variante 2), siehe [README.md](../README.md). Die Gründe für die Ausschlüsse stehen in den folgenden Abschnitten, für V3 und B3 sind sie noch zu sammeln.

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

### Gegen V3

_Noch zu sammeln._

### Gegen B3

_Noch zu sammeln._
