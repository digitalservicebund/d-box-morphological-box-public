# Nachweis: Digital Post (Dänemark) ohne Ende-zu-Ende-Verschlüsselung

Stand: 2026-12-15. Maßstab ist die d-box-Vorgabe: Der Betreiber des Postfachs kann Inhalte nicht lesen, nur Absender:in und Empfänger:in (bei Organisationen: deren eigene Systeme).

## Ergebnis

**Die dänische Plattform verarbeitet die Inhalte im Klartext und erfüllt die Vorgabe damit nicht.** Sie prüft den Inhalt der Nachrichten und scannt sie auf Viren, bevor sie sie speichert und verteilt. Das ist nur möglich, wenn sie die Inhalte lesen kann.

| Aussage | Stufe |
|---|---|
| Plattform prüft Inhalte und scannt sie auf Viren, also Klartext auf der Plattform | 3 |
| Plattform speichert die Nachrichten in den Postfächern und liefert sie an die Clients aus | 3 |
| Keine Ende-zu-Ende-Verschlüsselung | 3: folgt logisch zwingend aus den beiden Aussagen darüber (Regel in `AGENTS.md`), vom Betreiber aber nirgends ausdrücklich gesagt |

## Belege im Wortlaut

WP = Digitaliseringsstyrelsen, Whitepaper „Sikkerhed i Digital Post-løsningen“, März 2022, 17 Seiten: [lokale Kopie](quellen/anbindung-technik/digst_whitepaper-sikkerhed-digital-post_2022-03.pdf), <https://digst.dk/media/26670/whitepaper-sikkerhed-i-digital-post-loesningen.pdf>. TI = [Technical Integration v1.51](quellen/anbindung-technik/digst_digital-post_technical-integration_v1.51_2026-05.pdf), Mai 2026. Seiten = PDF-Seiten. Übersetzungen sind eigene.

| Nr. | Original | Übersetzung | Fundstelle |
|---|---|---|---|
| 1 | „For at sikre kvaliteten af alle meddelelser valideres og virusscannes meddelelserne“ | Um die Qualität aller Nachrichten zu sichern, werden die Nachrichten validiert und auf Viren gescannt. | WP 3.1.1, S. 6 |
| 2 | „Indholdet af meddelelserne valideres for at sikre, at der ikke anvendes uhensigtsmæssigt indhold – fx HTML med referencer til eksternt indhold“ | Der Inhalt der Nachrichten wird validiert, damit kein ungeeigneter Inhalt verwendet wird, z. B. HTML mit Verweisen auf externe Inhalte. | WP 3.1.1, S. 6 |
| 3 | „Ved at virusscanne indkommende filer sikres det […], at data, som modtages fra eksterne systemer, ikke indeholder malware […] inden det opbevares og distribueres.“ | Durch den Virenscan eingehender Dateien wird gesichert, dass Daten aus externen Systemen keine Malware enthalten, bevor sie gespeichert und verteilt werden. | WP 3.1.1, S. 6 |
| 4 | „Modtagelse og efterfølgende opbevaring af borgeres og virksomheders postmeddelelser vil ske i Opbevaringskomponenten, der udgør modtagernes postkasser. Meddelelserne bliver herfra vist via de kommercielle og offentlige visningsklienter“ | Empfang und Speicherung der Nachrichten erfolgen in der Speicherkomponente, die die Postfächer bildet. Von dort werden sie über die privaten und öffentlichen Clients angezeigt. | WP 2, S. 4 |
| 5 | „er den indgående og udgående kommunikation krypteret […] For at sikre en korrekt beskyttelse af informationer der opbevares i løsningen, anvendes stærk kryptering.“ | Ein- und ausgehende Kommunikation ist verschlüsselt. Gespeicherte Informationen werden mit starker Verschlüsselung geschützt. | WP 3.1.6, S. 8 |
| 6 | „The HTML of the message is validated to ensure that it can be rendered and does not contain any malicious content.“ | Das HTML der Nachricht wird vor der Zustellung auf Darstellbarkeit und schädliche Inhalte geprüft. | TI 10.14, S. 203 |
| 7 | „memo.infected=Virus detekteret i et bilag“ (unter „From distribution-validator“) | Virus in einem Anhang gefunden (Fehlercode der Verteilkomponente) | TI, S. 256 |

Beleg 5 beschreibt getrennte Abschnitte: Verschlüsselung auf dem Weg zur Plattform, Verschlüsselung im Speicher und Verschlüsselung auf dem Weg von der Plattform weg. Dazwischen liegt nach den Belegen 1 bis 3 Klartext vor.

## Gegenaussagen

- **borger.dk** schreibt, die Post könne „aldrig […] læses af andre end dig og den myndighed, du er i kontakt med“, also nie von anderen als der Person und der Behörde ([Kopie](quellen/betreiber/borger-dk_digital-post_hjaelp.md), „Hvordan sendes Digital Post?“). Das ist eine Zusage an die Nutzenden ohne technische Beschreibung. Mit Virenscan und Inhaltsprüfung ist sie technisch nicht als Ende-zu-Ende-Verschlüsselung zu verstehen.
- **WP S. 8 nennt „end-to-end kryptering“**, aber nur für den Versandweg per E-Mail (SMTP): S/MIME schützt dort zusätzlich zu TLS gegen Zwischenstationen. Das Ende dieser Strecke ist die Plattform, nicht die empfangende Person.

## Offen

- Wer die Schlüssel der Speicherverschlüsselung hält und wer beim Dienstleister Zugriff auf Inhalte hat, steht nicht im WP. Direkte Zugriffe des Dienstleisters auf Komponenten werden protokolliert (WP 3.1.3, S. 7).
- Das WP ist von März 2022. Die Virenprüfung und HTML-Validierung bestätigt die TI vom Mai 2026.
- Eine ausdrückliche Aussage der Digitaliseringsstyrelsen fehlt. Sie würde den Rückschluss bestätigen, ist für Stufe 3 aber nicht nötig.
