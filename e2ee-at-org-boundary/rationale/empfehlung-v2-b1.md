# Empfehlung: V2-B1 (Ein staatlicher Betreiber)

Nach dem Ausschluss von sieben der neun Varianten ([bewertung-3x3-matrix.md](bewertung-3x3-matrix.md)) bleiben zwei Varianten übrig. Sie unterscheiden sich nur im Betriebsmodell ([README.md](../README.md)). In beiden endet die Ende-zu-Ende-Verschlüsselung an der Organisationsgrenze bzw. auf dem Endgerät der Bürger:in, und der Betreiber sieht keine Inhalte.

| | Betriebsmodell | Kern |
|---|---|---|
| **V2-B1** (Variante 1) | Ein staatlicher Betreiber | ein zentrales staatliches Backend für alle |
| **V2-B2** (Variante 2) | Staatlich-föderierter Verbund (Hybrid) | föderierte Backends mehrerer staatlicher Betreiber nach einem Standard |

## Bewertung der beiden Varianten

Grundlage sind die Betriebsvergleiche ([kompakt](../../vergleich_betrieb/kompakt.csv), [detailliert](../../vergleich_betrieb/detailliert.csv)) und die Matrix ([kompakt](../../matrix_betrieb_vertraulichkeit/kompakt.csv)).

| Kriterium | V2-B1 Ein Betreiber | V2-B2 Verbund |
|---|---|---|
| Betrieb und Aufwand für Behörden | eine Schnittstelle, ein Onboarding, kein Eigenbetrieb von Postfach-Infrastruktur | einheitliche Schnittstelle, aber Abstimmung zwischen Betreibern nötig; große Behörden können eigene Backends betreiben und tragen dann Betrieb und Absicherung selbst |
| Komplexität | niedrig, keine Föderationsschicht | hoch: Föderation, Verzeichnis, Anschlussbedingungen, E2EE über Betreibergrenzen hinweg |
| Weiterentwicklung | schnellste Entscheidungs- und Produktzyklen, eine Produktverantwortung | langsamer, weil Protokoll- und Standardänderungen abgestimmt werden müssen |
| Funktionsumfang und Kompatibilität | ein Stand für alle | Gefahr von Abweichungen zwischen Backends und Versionen |
| Anpassbarkeit (für Fachdomänen sowie des Fachverfahrens / der Fachanwendung) | im Backend gering (ein Stand für alle, wenig Spielraum für Sonderwünsche); Anpassung von Fachverfahren / Fachanwendung über offene Client-APIs möglich (alternative Frontends, Anbindung eigener Fachsoftware) | höher: Fachdomänen können eigene Backends betreiben und an ihr Fachverfahren / ihre Fachanwendung anpassen, auf Kosten von Drift und eigenem Betriebsaufwand |
| Kosten und Tempo | niedrigste Gesamtkosten, schnellster Start (MVP) | moderate Mehrkosten, mittlere Vorlaufzeit |
| Sicherheit | einheitliche Standards zentral am leichtesten durchsetzbar; Betreiber sieht nur Chiffrat | heterogene Betriebs- und Sicherheitsqualität bei Dritt-Backends, größere Angriffsfläche an den Föderationsschnittstellen |
| Ausfallwirkung (Blast Radius) | Fehler oder Ausfall betrifft strukturell alle Nutzenden, ist aber durch den Betrieb beherrschbar (Geo-Redundanz, gestufte Releases, 24/7-SOC) | geteilt; das zentrale Bürger-Backend und das Verzeichnis bleiben aber kritische Engpässe |
| Metadaten | zentral an einer Stelle | verteilt (außer im Routing und Verzeichnis) |
| Interesse von weiteren Betreibern | nicht erforderlich | unklar, ob Länder oder Fachdomänen eigene Backends betreiben wollen |
| Passung zum Deutschland-Stack | ein einheitlicher Basisdienst Postfach | Basisdienst mit mehreren Betreibern |

## Gründe für V2-B1

1. **Der Betrieb eigener d-boxen verursacht Aufwand und Kosten in den Ministerien.** Wer ein Postfach-Backend betreibt, trägt Verantwortung (Verantwortlicher nach DSGVO, Haftung), muss das System absichern, konfigurieren und aktuell halten (Updates, Patching, Monitoring, Schlüsselverwaltung) und ein Sicherheitskonzept pflegen. In B1 entfällt dieser Aufwand für alle Behörden außer dem einen Betreiber, sie brauchen „kein eigener Betriebsaufwand für Postfach-Infrastruktur“ ([Betriebsvergleich detailliert](../../vergleich_betrieb/detailliert.csv)). In B2 können Ministerien und große Fachdomänen eigene Backends betreiben und tragen die Kosten dezentral selbst ([Betriebsvergleich detailliert](../../vergleich_betrieb/detailliert.csv)). Betreiber im Verbund müssen zudem Anschlussbedingungen erfüllen und geprüft werden ([ZaPuK ADR-1145](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1145-Anschlussbedingungen-und-Foederationskontrolle.md)). Das bindet Personal in jedem Haus, das sich beteiligt.
2. **B1 ist weniger komplex, und Komplexität schadet der Sicherheit.** B2 braucht Föderation, ein Föderationsverzeichnis, Anschlussverträge und Ende-zu-Ende-Verschlüsselung über Betreibergrenzen hinweg, dazu die Anbindung an externe Systeme. Der Betriebsvergleich nennt dafür „mittleres Risiko & längere Vorlaufzeit durch Protokolldesign, E2EE in föderierten Systemen und Koordination der Akteure“ und eine größere Angriffsfläche an den Föderationsschnittstellen ([Betriebsvergleich detailliert](../../vergleich_betrieb/detailliert.csv)). Die Föderale IT-Architekturrichtlinie (Entwurf v2.0) begründet die Komplexitätsreduktion damit, dass Komplexität und Managementaufwand mit der Anzahl der Lösungen und Verbindungen steigen, und nennt Komplexität als Herausforderung für die Sicherheit (dort bezogen auf Cloud-Infrastrukturen) ([Architekturrichtlinie, Entwurf](../../sources/Nationale-Vorgaben-Richtlinien/quellen/foederales-it-architekturboard/FIT-AB_Foed-IT-Architekturrichtlinie-v2-0-Entwurf-next_2026-11-20.md)). Dass weniger Komplexität die Sicherheit erleichtert, ist eine eigene Einschätzung. Bei einem System, das für Inhalte mit Schutzbedarf „sehr hoch“ ausgelegt ist ([Pflichten](../pflichten.md#einstufung), Abschnitt „Einstufung“; Entwurf), zählt das schwer. Auch der Bayern-Protokollhinweis zu 2024/28 warnt vor der „hohen Komplexität in technischer, rechtlicher und organisatorischer Hinsicht“ ([Befunde IT-Planungsrat-Beschlüsse](../../sources/Nationale-Vorgaben-Richtlinien/quellen/it-planungsrat-beschluesse/_befunde.md)).
3. **Funktionale Drift lässt sich vermeiden.** Bei mehreren Betreibern und Backends können Funktionsumfang, Protokollversionen und Verschlüsselungsverfahren auseinanderlaufen. Das gefährdet die Kompatibilität, insbesondere bei E2EE, Schlüsselverwaltung und Funktionspostfächern, die in allen Backends und Clients gleich umgesetzt sein müssen. Ein Betreiber mit einer Produktverantwortung hält einen Stand für alle und kann Änderungen (etwa die Post-Quanten-Umstellung, [Pflichten](../pflichten.md), Abschnitt „IT-Sicherheit“) in einem Zug ausrollen. Der Betriebsvergleich nennt für B1 die schnellsten Entscheidungs- und Produktzyklen und für B2 eine langsamere Weiterentwicklung mit Abstimmungsbedarf, und der NKR warnt, dass reine Koordination Fragmentierung selten ausgleicht ([Betriebsvergleich detailliert](../../vergleich_betrieb/detailliert.csv)). Die Pflichten verlangen bei mehreren Betreibern ein gleiches Sicherheitsniveau ([Pflichten](../pflichten.md), Abschnitt „IT-Sicherheit“). Das ist mit einem Betreiber ohne Durchsetzung gegenüber Dritten erfüllt.
4. **Die d-box ist als Basisdienst des Deutschland-Stacks vorgesehen.** Der Deutschland-Stack soll einen einheitlichen, verbindlichen Plattformkern aus Basisdiensten bilden, darunter das Postfach, und Bund, Länder und Kommunen streben an, diese Lösungen bei Neu- und Weiterentwicklungen zu nutzen ([IT-Planungsrat B-2026/03-IT](../../sources/BundID-ZBP/quellen/recht-governance/IT-PLR_B-2026-03-IT_Deutschland-Stack.md)). Ein Basisdienst aus einer Hand passt dazu am besten. Ein Verbund mit eigenen Backends verschiedener Betreiber bildet eher ein Nebeneinander als einen einheitlichen Dienst (eigene Einschätzung).
5. **Niedrigste Kosten und schnellster Start.** B1 hat nach dem Betriebsvergleich die geringsten Gesamtkosten im Regelbetrieb (keine Doppelstrukturen) und den schnellsten Start, weil keine Föderationsschicht vorab entwickelt werden muss ([Betriebsvergleich kompakt](../../vergleich_betrieb/kompakt.csv), [detailliert](../../vergleich_betrieb/detailliert.csv)).
6. **Der Verbund bringt keinen Gewinn an Vertraulichkeit.** In beiden Varianten sieht der Betreiber keine Inhalte. Die Matrix hält für B2 mit V2 fest: „höchster Aufwand“ bei gleichem Funktionsumfang ([Matrix kompakt](../../matrix_betrieb_vertraulichkeit/kompakt.csv)).

## Anforderungen V2-B1

Diese Punkte müssen bei V2-B1 gezielt adressiert werden:

- **Politische Anschlussfähigkeit: offene Schnittstellen und Standards.** Zentralisierung ist im deutschen Föderalismus schwer durchzusetzen (Befürchtung von Machtkonzentration beim Bund, Ablösung bestehender Länder- und Fachpostfächer). Auch ein Angebot nach Art. 91c Abs. 5 GG sieht keinen Nutzungszwang für die Länder vor ([Betriebsvergleich detailliert](../../vergleich_betrieb/detailliert.csv)). Offene Schnittstellen und Standards helfen, das abzufedern.
- **Blast Radius: Betrieb (Geo-Redundanz, gestufte Releases, 24/7-SOC).** Fehlerhafte Releases, kompromittierte zentrale Admin-Rechte oder der Ausfall des Dienstleisters betreffen strukturell alle Nutzenden. Das lässt sich durch den Betrieb lösen: Geo-Redundanz, gestufte Releases, 24/7-SOC und Ende-zu-Ende-Verschlüsselung (Betreiber sieht keine Inhalte). Die Hochverfügbarkeit hängt nach dem Betriebsvergleich primär von Betriebsarchitektur und SLAs ab, nicht von der Zahl der Betreiber ([Betriebsvergleich detailliert](../../vergleich_betrieb/detailliert.csv)). Der Punkt wird daher als betrieblich lösbar und nicht als struktureller Nachteil gewertet.
- **Metadaten zentral: strenge Zugriffsregeln und Protokollierung.** Auch mit V2 bleiben Metadaten beim Betreiber sichtbar ([Matrix kompakt](../../matrix_betrieb_vertraulichkeit/kompakt.csv)). Zugriff und Protokollierung beim Betreiber sind entsprechend streng zu regeln.
- **Abhängigkeit von einem Dienstleister: offene Protokolle und Open Source.** Das Lock-in-Risiko steigt, wenn ein Dienstleister oder Cloud-Anbieter den Betrieb dominiert ([Betriebsvergleich detailliert](../../vergleich_betrieb/detailliert.csv)). Offene Protokolle und Open Source mindern es.
- **Anpassbarkeit für Fachdomänen und Fachverfahren: offene Client-APIs.** Justiz oder Steuer haben bei einem Betreiber wenig Spielraum für Sonderwünsche ([Betriebsvergleich detailliert](../../vergleich_betrieb/detailliert.csv)). Durch die Entkopplung von Backend und Frontend über offene Client-APIs sind alternative Frontends und die Anbindung eigener Fachsoftware dennoch möglich (ebd.). Damit lassen sich Fachverfahren bzw. Fachanwendungen auf Client-Ebene anpassen, ohne den einheitlichen Stand des Backends zu verlassen.

## Für V2-B2 spräche

Der Verbund spiegelt die föderale Realität wider, Fachdomänen können eigene Backends betreiben und diese an ihr Fachverfahren bzw. ihre Fachanwendung anpassen. Beides kann sich auch nachteilig auswirken (Betriebsaufwand und Drift, siehe Gründe 1 und 3). Zudem ist bei V2-B2 das Interesse unklar: Ob Länder oder Fachdomänen tatsächlich eigene Backends betreiben wollen, ist offen.

## Zusammenfassung

Wir empfehlen **V2-B1**. Die d-box als Basisdienst des Deutschland-Stacks aus einer Hand vermeidet Betriebsaufwand und Kosten in den Ministerien, hält die Komplexität und damit die Angriffsfläche klein, verhindert Drift im Funktionsumfang und ist am schnellsten startklar.Die Risiken von V2-B1 sind mit offenen Schnittstellen und Standards zu adressieren.

## Weiterführende Informationen

Details zur Ausgestaltung von V2-B1 finden sich in anderen Dokumenten (Kontextdiagramm, Systemdiagramm etc.)
