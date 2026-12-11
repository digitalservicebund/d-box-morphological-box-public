Quelle: https://gitlab.opencode.de/it-planungsrat/fit-ab/vorhaben/-/issues (Issues #3, #13, #17, #25; via GitLab-API /projects/it-planungsrat%2Ffit-ab%2Fvorhaben/issues)
Abgerufen: 2026-12-11
Beschreibungstexte (Steckbriefe) der Vorhaben-Issues des FIT-AB, unverändert; Kommentare sind ohne Anmeldung nicht abrufbar. Je Issue: Titel, Status, Daten, URL, dann Beschreibung.

---


# Issue #3: Medienbruchfreie bilaterale Kommunikation zwischen Antragsteller:in und Behörde

Status: closed; angelegt 2023-10-16; aktualisiert 2025-05-05; geschlossen 2025-05-05; Labels: -; URL: https://gitlab.opencode.de/it-planungsrat/fit-ab/vorhaben/-/work_items/3

## Ersteller
Florian Niermann, Tim Bahnes, Christian Neumann,

## Erstellungsdatum
04.10.2023

## Welcher IST-Zustand stellt aktuell welche/s Problem/e dar (siehe Steckbriefvorlage)?

Ziel der Fortentwicklung des OZG ist, stärker als zuvor, die medienbruchfreie fallabschließende elektronische Bearbeitung von Antragsprozessen. Diese umfasst, neben der Antragstellung und der Bescheidzustellung (i.S.v. § 9 OZG) auch zahlreiche Prozessschritte, die eine direkte bilaterale Kommunikation erfordern. Dies sind z.B. Nachfordern von Dokumenten, Nachfordern fehlender Daten zum Antrag (Rückfragen), Widerspruch auf den Ablehnungsbescheid, etc. 
Heute existieren unterschiedliche Standards für Teile dieser Kommunikationsstrecke, jedoch fehlen wichtige Komponenten. 
Für die Initiierung einer bidirektionalen Kommunikation muss die PostkorbID an das Fachverfahren übermittelt werden. Hierfür existieren unterschiedliche Ansätze, bei denen die PostkorbID entweder in den Metadaten des Transportprotokolls (bspw. FIT-Connect) oder in der Fachnachricht übermittelt wird. Bei den Fachnachrichten ist die PostkorbID in einigen XÖV Standards vorgesehen (bspw. XSozial, XeWaffe), ein einheitlicher Standard existiert aber weder für Transportprotokolle noch Fachnachrichten.
Es existieren Standards für den Versand einer Nachricht vom Fachverfahren an den Postkorb des Antragstellers.
Was fehlt ist ein Standard, wie der Antragsteller auf solch eine Nachricht im Fachverfahren antworten kann. Auf den ersten Blick bieten sich zwei Varianten an:
![image](/uploads/192e06b1184b55a173b6049dcf831417/image.png)

Variante 1: Rückantwort erfolgt über den Onlinedienst

- pro: Als Schnittstelle kann der XÖV Standard des Antrags verwendet werden, keine neue Eingangsschnittstelle beim Fachverfahren (Nr. 2,5)
- Standardisierungsbedarf: Für einheitliche Implementierung der Antwort der Behörde soll PostkorbID und Postfach an standardisierter Stelle zu finden sein (Nr. 2,5; Nr. 3a)
- offen: Wie erfolgt die Übergabe einer Referenz (Nr. 3b) auf den Antrag, so dass der Bürger die Rückantwort ohne erneute Datenerfassung an die richtige Behörde adressieren und das Fachverfahren die Rückantwort dem ursprünglichen Antrag zuordnen kann? (Müssen dazu im Gegensatz zu heute Antragsdaten auf der Plattform langfristig gespeichert werden oder kann alle benötigte Info in der Postkorbnachricht enthalten sein?)
- offen: Der Online Dienst muss die Nachricht aus dem Postkorb des Antragstellenden auslesen können (Nr. 4b, heute nicht möglich)


![image](/uploads/6a156c30edfc4dd9cfd3f2d6ba77c4fa/image.png)

Variante 2: Rückantwort erfolgt direkt über den Postkorb

- contra: Neue Eingangsschnittstelle beim Fachverfahren inkl. Herausforderung der Referenzübergabe (Nr. 5a, 5b)
- contra: Antragsteller kann beim Prozess nicht optimal (z.B. durch fachlichen Online-Dienst) unterstützt werden, sondern muss, z.B. den Widerspruch, manuell formulieren (Antwort des Antragsstellers).

## Wer ist von dem Problem betroffen (siehe Steckbriefvorlage)?
Antragstellende, antragsbearbeitende Behörden und Fachverfahrenshersteller 

## Warum tritt das Problem auf (siehe Steckbriefvorlage)?
Weil es (noch) keine OZG-Referenzarchitektur für die medienbruchfreie fallabschließende elektronische Bearbeitung von Antragsprozessen gibt. 
## Welches Ergebnis soll im Vorhaben erarbeitet werden? (siehe Steckbriefvorlage)?
Erarbeitung eines Standards zu medienbruchfreien fallabschließenden elektronischen Bearbeitung von Antragsprozessen, eingebettet in eine OZG-Gesamtreferenzarchitektur.
Schnelle Richtungsvorgaben für die aktuell in Entwicklung befindlichen Workarounds.
Durchführung eines PoC.

## Welche Bestandteile muss das Ergebnis umfassen (siehe Steckbriefvorlage)?
- Architekturmodell
- Ableitung von Anforderungen an bestehende oder neue Standardkomponenten
- Umsetzung eines PoC

## Relevante Links und Bemerkungen
Link zm Steckbrief: : https://nextcloud.fitko.de/f/1917454

## Meilensteine

# Issue #17: Ausarbeitung einer Zielarchitektur für Postfach- und Kommunikationslösungen

Status: closed; angelegt 2024-09-09; aktualisiert 2025-11-19; geschlossen 2025-07-02; Labels: -; URL: https://gitlab.opencode.de/it-planungsrat/fit-ab/vorhaben/-/work_items/17

## Ersteller

Dominik Braun (FITKO) für FITKO, ST und HH (Einreicher Steckbrief zu Beschluss 2024/28 IT-PLR)

## Erstellungsdatum

09.09.2024

## Welcher IST-Zustand stellt aktuell welche/s Problem/e dar (siehe Steckbriefvorlage)?

- Vgl. Beschluss 2024/28 des IT-PLR inkl. Anlage: https://www.it-planungsrat.de/beschluss/beschluss-2024-28
- Vgl. TOP 3 auf der 19. Sitzung des FIT-AB: https://nextcloud.fitko.de/f/1917216

## Wer ist von dem Problem betroffen (siehe Steckbriefvorlage)?

_Siehe oben_

## Warum tritt das Problem auf (siehe Steckbriefvorlage)?

_Siehe oben_

## Welches Ergebnis soll im Vorhaben erarbeitet werden? (siehe Steckbriefvorlage)?

Es soll eine "Zielarchitektur zur Konsolidierung von Postfach- und assoziierten Kommunikationslösungen zu Bürgern, Unternehmen und Organisationen in der föderalen IT-Landschaft" (2024/28, Pkt. 1) ausgearbeitet werden. "Ziele sind unter anderem die Reduktion der Komplexität in der föderalen IT-Landschaft, die Homogenisierung von Schnittstellen für die Anbindung, Authentifizierung und Adressierung von Postfächern sowie die gezielte Förderung von Ende-zu-Ende-verschlüsselten Lösungskonzepten" (2024/28, Pkt. 2).

## Welche Bestandteile muss das Ergebnis umfassen (siehe Steckbriefvorlage)?

Entsprechend Beschluss 2024/28 (Pkt.5) des IT-PLR:

- Abgestimmte Anforderungen
- Zielarchitektur
- Einschätzung zu finanziellen Auswirkungen insbesondere bei betroffenen öffentlichen Stellen und weiteres Vorgehen

## Relevante Links und Bemerkungen

- [Weitere Informationen im zugehörigen openCode-Repository](https://gitlab.opencode.de/it-planungsrat/fit-ab/zapuk)
- Link zum aktuellen Steckbrief: https://www.it-planungsrat.de/beschluss/beschluss-2024-28 (Anmerkung: Vorhaben ist über IT-PLR Beschluss definiert. Von der redundanten Übertragung in einem FIT-AM Steckbrief wurde abgesehen.)
- Link zur Umsetzungsplanung: (vgl. unten)
- Weitere Links und Bemerkungen:
  * Status-Updates:
    * [2025-03-24_Status-Update_ZA P&K.pdf](/uploads/0c13c03473a77cfed8e90326d73a03b0/2025-03-24_Status-Update_ZA_P_K.pdf)
    * [2025-01-20_Status-Update_ZA P&K.pdf](/uploads/1344b5c92d5acc7d893c6e58488f2bcb/2025-01-20_Status-Update_ZA_P_K.pdf)
    * [2024-11-19_Status-Update_ZA P&K.pdf](/uploads/6c748fc6893b26514fcb8645e3ee5b27/2024-11-19_Status-Update_ZA_P_K.pdf)
    * [2024-09-09_Status-Update_ZA P&K_v2.pdf](/uploads/4102db81225b551156322909745b3225/2024-09-09_Status-Update_ZA_P_K_v2.pdf)
    * [Status-Update-ZA_PuK.pdf](/uploads/82513701fd331cfb30183171e1266545/Status-Update-ZA_PuK.pdf)

## Eckdaten Umsetzungsplanung (siehe Vorlage Umsetzungsplanung)

- Federführung: FITKO
- Bearbeitung/ Umsetzung durch: FIT-AG + Operative Umsetzung durch externen Dienstleister ab Mitte Sep. 2024
- Aufwand/ Umsetzungsdauer: Ende März / Q1 2025 inkl. Einreichung zur Frühjahrssitzung 2025 des IT-PLR
- Start der Umsetzung: 26.08.2024 (FIT-AM interner Kick-off)

## Meilensteine

- ...

# Issue #25: Föderale Zielarchitektur Postfach- und Kommunikationslösungen (Phase 2)

Status: closed; angelegt 2025-12-08; aktualisiert 2026-11-30; geschlossen 2026-11-30; Labels: -; URL: https://gitlab.opencode.de/it-planungsrat/fit-ab/vorhaben/-/work_items/25

## Ersteller

FITKO-AM, ST, HH

## Erstellungsdatum

29.10.2025

## Ausgangslage & Problemstellung (siehe Steckbriefvorlage)

Die erster Version der föderalen Zielarchitektur für Postfach- und Kommunikationslösungen wurde dem IT-PLR im Sommer 2025 durch das FIT-AB vorgelegt ([B-2025/28-IT](https://www.it-planungsrat.de/beschluss/beschluss-2024-28 "https://www.it-planungsrat.de/beschluss/beschluss-2024-28")). Der IT-Planungsrat begrüßte daraufhin „die Etablierung einer einheitlichen föderalen Postfach- und Kommunikationsinfrastruktur auf Basis der Zielarchitektur Postfach- und Kommunikationslösungen“ ([B-2025/28-IT](https://www.it-planungsrat.de/beschluss/beschluss-2025-28 "https://www.it-planungsrat.de/beschluss/beschluss-2025-28"), Pkt. 1). Der vollständige Beschluss findet sich [hier](https://www.it-planungsrat.de/beschluss/beschluss-2025-28 "https://www.it-planungsrat.de/beschluss/beschluss-2025-28").

Zur weiteren Bearbeitung und Etablierung einer einheitlichen föderalen Postfach- und Kommunikationsinfrastruktur hat der IT-Planungsrat die FITKO mit der Initiierung eines Umsetzungsprogramms beauftragt (B-2025/28-IT, Pkt. 5). Zwischenzeitlich wurden bzw. werden durch die FITKO Kapazitäten bei externen Dienstleistern zur Unterstützung der Projektarbeiten beschafft. Eine Fortsetzung der operativen Arbeiten an der ZaPuK ist für November 2025 absehbar. Die Ergebnisse der Transitionsplanung und Validierung sollen nach aktueller Planung zur 50. Sitzung des IT-Planungsrates vorgelegt werden.

Die weitere architektonisch-konzeptionelle Arbeit an der ZaPuK ist entsprechend FIT-AM Rahmenkonzept ein in einer FIT-AG zu bearbeitender Sachverhalt (vgl. B-2024/26-IT, A-2-III: Entwicklung und Dokumentation von Soll-Zuständen der föd. IT-Architektur). Der IT-Planungsrat hat zudem aufgefordert, die Bestandslösungen in die weitere Planung und Umsetzung einzubeziehen ([B-2025/28-IT, Pkt. 2](https://www.it-planungsrat.de/beschluss/beschluss-2025-28 "https://www.it-planungsrat.de/beschluss/beschluss-2025-28")).

Das FIT-AB hat sich in seiner 26. Sitzung auf Grundlage positiver Erfahrungen aus Phase 1 (2024-2025) in einem informellen Stimmungsbild dafür ausgesprochen, die Architekturarbeiten anstehende Phase 2 erneut mit einer FIT-AG zu begleiten und diese als Forum für die Beteiligung der Bestandslösungen nach Pkt. 3 B-2025/28-IT zu nutzen.

## Ziele des Vorhabens (siehe Steckbriefvorlage)

Die Ziele der Arbeiten der FIT-AG sind eine Teilmenge der übergreifend in Phase 2 des ZaPuK Umsetzungsprogramms angestrebten Ziele.

Prozessuales Ziel des Vorhabens bzw. der FIT-AG ist es, die ansonsten projekthaft organisierte Architekturarbeit in Phase 2 des ZaPuK Umsetzungsprogramms aktiv zu begleiten, fortlaufend Bedarfe und Feedback von Bund, Ländern und Bestandslösungen zu kanalisieren, sowie kontroverse Architektursachverhalte unter Expert:innen zu diskutieren und aufzulösen. 

Übergreifend gilt es die ZaPuK in dem Zeitraum bis zur 50. Sitzung des IT-Planungsrates insb. unter Brownfield-Bedingungen zu konkretisieren, sie in Zusammenarbeit mit dem FIT-AB, den Bestandslösungen und der Fachöffentlichkeit zu validieren, und sie in die übergreifende Architekturplanung im Rahmen von Deutschland-Architektur und Deutschland-Stack zu integrieren.

## Nichtziele (Out-of-Scope) (siehe Steckbriefvorlage)

Die FIT-AG soll keine operative Rolle in der Transitions- und Migrationsplanung einzelner von der ZaPuK betroffener Bestandslösungen und sonstiger betroffener IT-Produkte spielen.

Die FIT-AG soll jenseits IT-architekturrelevanter Fragestellungen zu Betriebs- und Entwicklungsstrukturen keine zentrale Rolle in der Bearbeitung der APs 2.6 und 2.7 (organisatorischen Handlungsfeld) spielen. Die FIT-AG soll insbesondere nicht als Forum zur interföderalen Diskussion und Klärung von politischen und juristischen Sachverhalten dienen.

Es ist nicht Ziel des Vorhabens, den Auftrag des IT-Planungsrats nach B-2025/28-IT und Arbeitsergebnisse der Phase 1 grundlegend zu relativieren und deren wesentliche Festlegungen zu revidieren. Die ZaPuK in Version 1.0 inkl. insb. der ADRs auf openCode werden entsprechend B-2025/28-IT Pkt. 1 und Pkt 5 als gemeinsame Arbeitsgrundlage und gefestigter Ausgangspunkt angenommen.

## Mehrwerte des Vorhabens (für föd. IT-Architektur) (siehe Steckbriefvorlage)

Der strategische Mehrwert des Vorhabens ergibt sich aus den übergreifenden Wirkungszielen der ZaPuK bezüglich Postfach- und Kommunikationslösungen in der föderalen IT-Landschaft:

* Hürden für den Anschluss abbauen
* Wirtschaftlichen Betrieb durch Konsolidierung fördern
* Förderung von Ende-zu-Ende Verschlüsselung
* Nutzendenerfahrung verbessern
* Zukunftsfähige Weiterentwicklung auf dem Stand der Technik ermöglichen

Vgl. hierzu die Anlagen zu B-2025/28-IT

## (Teil)Produkte/ Liefergegenstände des Vorhabens (inkl. Definition-of-Done) (siehe Steckbriefvorlage)

[Eine Übersicht der Arbeitspakete und deren jeweiliger Definition of Done findet sich in der internen Ablage des FIT-AB.](https://nextcloud.fitko.de/f/2183504) _(Hinweis: APs im Umsetzungsprogramm sind breit geschnitten und haben die Natur von Workstreams bzw. Teilprojekten. Sie sind hier daher, abweichend von der Ausfüllhilfe, explizit aufgeführt.)_

Die FIT-AG würde eine zentrale und aktive Rolle in der Bearbeitung folgender APs einnehmen:

* \[AP 2.1\] Fortschreibung der Zielarchitektur, inkl. öffentliche Konsultation und Iteration unter Brownfield-Gesichtspunkten mit wesentlichen Bestandslösungen. Definition of Done:

Die Zielarchitektur wurde weiterentwickelt und validiert. Offene architektonische Fragen und und Unschärfen wurden inhaltlich geklärt, insb. hinsichtlich Datenformaten- und Modellen, Authentifizierung von Nutzenden, Identifikation und Governance von Nutzer-Accounts, Ausgestaltung des Zero-Trust-Ansatzes, und Betriebsmodellen. Die Bestandslösungen nach B-2025/28-IT Pkt. 3 wurden in diese Arbeiten aktiv eingebunden. Die Fachöffentlichkeit wurde in einem öffentlichen Prozess zur ZA konsultiert. Vor dem Hintergrund der Sondierungen aus der Transitionsplanung werden unter Brownfield-Bedingungen notwendige Anpassung zwecks realistischer Machbarkeit identifiziert und abgewogen. Die jeweiligen Ergebnisse wurden in die Konzeptdokumente der ZA eingearbeitet und eine paretooptimale Folgeversion der Zielarchitektur (z.B. v. 1.5, 2.0) wird zur 50. Sitzung des IT-Planungsrates vorgelegt. Designziele: Schärfung und Konkretisierung, Iteration, Umsetzbarkeit

Liefergegenstände (mindestens):

* Prozessual: Öffentliche Konsultation wurde durchgeführt und Ergebnisse eingearbeitet
* Prozessual: Bestandslösungen wurden eingebunden
* Version 1.5 der ZaPuK inkl. ggf. zusätzlicher und geschärfter ADRs
* Version 1.0 der konsolidierten Anforderungsliste
* \[AP 2.3\] Integration mit übergreifender Architekturplanung (Föd. Ref.-Arch., DE-Arch., DE-Stack) und Definition Soll-User-Experience für Bürger:innen und Organisationen. Definition of Done:

Die Zielarchitektur ist in übergreifende Architekturplanung (Föd. Ref.-Arch., Deutschland-Architektur, Deutschland-Stack) eingebettet: Die ZaPuK wurde zusammen mit den zuständigen Verantwortlichen in die Pläne der DE-Arch., des DE-Stack und einer etwaigen ‚Deutschland-App‘ integriert und die sich ergebenen strategischen Anforderungen, Fristen und Rahmenbedingungen wurden in die ZaPuK integriert.

Liefergegenstände (mindestens):

* Hinreichende und kongruente Darstellung der ZaPuK in den Architektursichten, Konzepten und anderen Liefergegenständen der Deutschland-Architektur und des Deutschland-Stacks

Soll-User-Journey und zentrale Interaktionsmuster von Bürger:innen und Organisationen ist beschrieben und abgestimmt: Die Nutzendenreise und Interaktionsmuster mit der Kommunikationsinfrastruktur sind insbesondere im Zusammenspiel mit Authentifizierungslösungen, Online-Diensten und zentralen Plattformen, sowie ggf. einer 'Deutschland-App' und der EUDI-Wallet nutzenden-orientiert konzipiert, dokumentiert und mit Stakeholdergruppen abgestimmt, sodass eine konzertierte Weiterentwicklung zwischen den verschiedenen Domänen möglich ist.

Liefergegenstände (mindestens):

* Einschlägige abgestimmte Beschreibung und Visualisierung in Form eines Konzeptpapiers, Präsentationsfolien, o.Ä. (Format TBD, ggf. Integration mit existierenden Artefakten)

Die FIT-AG würde zudem eine konsultative und passive Rolle in der Bearbeitung folgender APs einnehmen:

* \[AP 2.2\] Transitions- und Migrationsplanung für Bestandslösungen (Einschränkung: hier nur hinsichtlich der übergreifenden Transitionsitionsstrategie)
* \[AP 2.4\] Durchführung notwendiger Standardisierung und Spezifikation inklusive Definition der Anschlussbedingungen
* \[AP 2.5\] Technische Validierung im Umfeld der Zielarchitektur und Identifikation von Weiterentwicklungsbedarfen insb. am Matrix-Standard
* \[AP 2.6\] Föderale Abstimmung und Aufbau eines Soll-Governance-, Betriebs- und Finanzierungs-Modell (Einschränkung: hier nur hinsichtlich technischer Betriebs- und Entwicklungsstrukturen)

## Welche Aufgaben des Föderalen Architekturmanagements (FIT-AM) soll die zu gründende FIT-AG mit dem Vorhaben bearbeiten? (siehe Steckbriefvorlage)

* [ ] A-2-I: Initiale Aufnahme von Ist-Zuständen der föderalen IT-Architektur
* [x] A-2-III: Entwicklung und Dokumentation von Soll-Zuständen der föderalen IT-Architektur
* [x] A-3-III: Entwicklung und Definition von Architekturvorgaben
* [x] A-3-V: Entwicklung von Referenzarchitekturen und –modellen
* [ ] A-7-I: Entwicklung von methodischen Standards und Werkzeugen

## Relevante Links und Bemerkungen

* [Weitere Informationen zur Umsetzung sind im zugehörigen openCode-Repository](https://gitlab.opencode.de/it-planungsrat/fit-ab/zapuk) zu finden.
* [Interne Ablage des Föderalen IT-Architekturboards mit Steckbrief und Umsetzungsplanung](https://nextcloud.fitko.de/f/2183490)
* Download-Steckbrief: [2025-10-29_Vorhabenssteckbrief-FIT-AG_ZaPuK-Phase-2.pdf](/uploads/46a221ed286838aa6c36cbb9a9899c48/2025-10-29_Vorhabenssteckbrief-FIT-AG_ZaPuK-Phase-2.pdf)
* Status-Updates:
  * [2026-04-21-Fortschreibung Zielarchitektur Postfach- und Kommunikationslösungen .pdf](/uploads/24d2d2a118b3b8d6b2014b7e5da2bd11/2026-04-21-Fortschreibung_Zielarchitektur_Postfach-_und_Kommunikationsl%C3%B6sungen__.pdf)
  * [20260623_Präsentation Status-Update ZaPuK.pdf](/uploads/75b5a76dee2ce0f32e74e6d891306932/20260623_Pr%C3%A4sentation_Status-Update_ZaPuK.pdf)
  * [20261006_Status-Update_ZaPuK](/uploads/1612ddd13413feca92b0a0114497c545/2026-10-06_Status-Update_ZaPuK-Fortschreibung_final.ppt)

32. Regelsitzung:

* Präsentation: [20260915_Präsentation ZaPuK](https://nextcloud.fitko.de/apps/files/files/3321576?dir=/01_IT-PLR/01_Gremien/itPLR-21-017_FIT-AB/02_Sitzungen%20Architekturboard/06_Sitzungen%202026/2026-09-15_32.%20Sitzung%20des%20Architekturboards/02%20Sitzungsunterlagen/TOP%205%20-%20Umsetzung%20ZaPuK&editing=false&openfile=true)

Das Vorhaben wurde mit Beschluss des Föderalen IT-Architekturboards vom 17.11.2026 abgeschlossen.

# Issue #13: Fortschreibung der Föderalen IT-Architekturrichtlinie und Etablierung einer Richtlinien-Governance

Status: opened; angelegt 2024-02-05; aktualisiert 2026-09-23; geschlossen -; Labels: In Umsetzung; URL: https://gitlab.opencode.de/it-planungsrat/fit-ab/vorhaben/-/work_items/13

## Ersteller

FITKO-AM

## Erstellungsdatum

16.05.2025

## Ausgangslage & Problemstellung (siehe Steckbriefvorlage)

Die Föderale IT-Architekturrichtlinie liegt aktuell in Version 1.9.0 vor. Es bestehen jedoch dauerhaft weitere, teils bereits bekannte, Anpassungsbedarfe. Die Föderale IT-Architekturrichtlinie soll permanent fortgeschrieben, um die Vorgaben der EfA-Mindestanfoderungen ergänzt und fortlaufend dem aktuellen Stand der Technik angepasst werden. Bisher ist zudem keine Governance zur Durchsetzung der Architekturrichtlinien des IT-Planungsrates (Föderale IT-Architekturrichtlinie, Nationale Architekturrichtlinie) etabliert. In der Praxis sind Architekturvorgaben oft nicht bekannt. Es besteht kein Monitoring über den tatsächlichen Stand der Konformität bestehender Projekte, Produkte und Standards zu geltenden Vorgaben. Es wird ein geringer Umsetzungsgrad der Architekturvorgaben vermutet.

## Ziele des Vorhabens (siehe Steckbriefvorlage)

Ziel des Vorhabens ist die Überarbeitung der Föderalen IT-Architekturrichtlinie (inkl. Einarbeitung der Vorgaben aus den EfA-Mindestanforderungen und Meldung von identifizierten Anpassungsbedarfen an der Nationalen IT-Architekturrichtlinie) und Etablierung von Governance-Instrumenten zur verbesserten Qualität, Übersichtlichkeit, Messbarkeit und Verbindlichkeit bestehender Architekturvorgaben.

## Nichtziele (Out-of-Scope) (siehe Steckbriefvorlage)

* Verabscheidung einer neuen Version der Nationalen IT-Architekturrichtlinie
* Überarbeitung der IT-Architeturrichtlinie für die IT des Bundes
* Etablierung der erarbeiteten Governance-Instrumente (Die Operationalisierung der Architektur-Governance erfolgt gemäß Rahmenkonzept FIT-AM in Linientätigkeit des FITKO AM, vgl. https://docs.fitko.de/fit/fit-ab/rahmenbedingungen/aufgaben_und_arbeitsformate/arbeitsformate_fit-am/#regelzust%C3%A4ndigkeiten)

## Mehrwerte des Vorhabens (für föd. IT-Architektur) (siehe Steckbriefvorlage)

Umsetzungsverantwortliche in Bund, Ländern und Kommunen werden unterstützt, die bestehenden Architekturvorgaben möglich einfach zu verstehen und zu prüfen, ob sich die von ihnen verantwortete Lösung konform zu geltenden Architekturvorgaben verhält. Dies unterstützt einen hohen Interoperabilitätsgrad und hilft bei der Evaluierung der technischen Qualität der entwickelten Lösungen. IT-Architekt:innen im Föderalen Architekturmanagement sind künftig in der Lage, eine klare Auswertung über die Anwendung geltender Architekturvorgaben durchzuführen. Das Vorhaben zahlt primär auf folgende Ziele des FIT-AM (vgl. FIT-AM Rahmenkonzept 2.0, Kap. 2) ein:

* Kohärenz und Beherrschbarkeit der öffentlichen IT
* Föderale und Europäische Interoperabilität
* Gestärkte Zukunftsfähigkeit der föderalen IT
* Schaffung einheitlicher Architekturvorgaben und Rahmenbedingungen

## (Teil)Produkte/ Liefergegenstände des Vorhabens (inkl. Definition-of-Done) (siehe Steckbriefvorlage)

* **Überarbeitete Version(en) der Föderalen IT-Architekturrichtlinie**. Dazu:
  * **Abarbeiten des Backlogs der initialen Projektphase des Vorhabens „**[**Entwicklung einer Nationalen Architekturrichtlinie**](https://gitlab.opencode.de/it-planungsrat/fit-ab/vorhaben/-/issues/18)**“**: In der Erstellung der Föderalen IT-Architekturrichtlinie v1.9.0 konnten nicht alle Fragen und Änderungswünsche zu den Föderalen IT-Architekturrichtlinien bearbeitet werden. Die offenen Anmerkungen werden als einzelne Issues zum openCode-Repository der Föderalen IT-Architekturrichtlinie eingepflegt und anschließend in der neuen FIT-AG diskutiert und in eine neue Version der Föderalen IT-Architekturrichtlinie eingearbeitet.
  * **Integration der EfA-Mindestanforderungen**: Die bisher in einem separaten Dokument beschriebenen EfA-Mindestanforderungen sollen in die Föderale IT-Architekturrichtlinie integriert und um notwendige Anpassungen zur Umsetzung der EfA-Parametrisierung gemäß [ITPLR-Beschluss 2024/37](https://www.it-planungsrat.de/beschluss/beschluss-2024-37) ergänzt werden. Dies kann nach der Prüfung der einzelnen Mindestanforderungen durch eine einzelne Einordnung in verschiedenen Architekturvorgaben erfolgen. Alternativ können alle zukünftig noch notwendigen Mindestanforderungen als ein Block in die föderale Ergänzung einer Architekturvorgabe (z.B. AV-06 Kollaboration) erfolgen. Das genaue Vorgehen ist in der FIT-AB noch zu bestimmen.
  * **Abstimmung über allgemeingültige Vorgaben, welche in die Nationale Architekturrichtlinie aufgenommen werden sollten & Feedback an den Bund zu Verbesserungsvorschlägen der Nationalen IT-Architekturrichtlinie**
  * **Beschlussfassung zur Außerkraftsetzung der EfA-Mindestanforderung im IT-Planungsrat** (Ablösung durch neue Version der Föderalen IT-Architekturrichtlinie)
  * **Ausgearbeitete Maßnahmen zur Verbesserung der Governance mit dem Ziel der Beschlussfassung im IT-Planungsrat**

## Welche Aufgaben des Föderalen Architekturmanagements (FIT-AM) soll die zu gründende FIT-AG mit dem Vorhaben bearbeiten? (siehe Steckbriefvorlage)

* [ ] A-2-I: Initiale Aufnahme von Ist-Zuständen der föderalen IT-Architektur
* [ ] A-2-III: Entwicklung und Dokumentation von Soll-Zuständen der föderalen IT-Architektur
* [x] A-3-III: Entwicklung und Definition von Architekturvorgaben
* [ ] A-3-V: Entwicklung von Referenzarchitekturen und –modellen
* [ ] A-7-I: Entwicklung von methodischen Standards und Werkzeugen

## Relevante Links und Bemerkungen

* [Interne Ablage des Föderalen IT-Architekturboards mit Steckbrief und Umsetzungsplanung](https://nextcloud.fitko.de/f/1917435)
* Download Steckbrief:[2025-05-16-Vorhabenssteckbrief-Richtlinien-Governance.pdf](/uploads/3905baf5b53710465bb10d976f44ed02/2025-05-16-Vorhabenssteckbrief-Richtlinien-Governance.pdf)
* Download Steckbrief aktualisierte Version 28.04.2026: [TOP_7_-_Neuer_Steckbrief_Vorhaben_Fortschreibung_Föd_Arch_RL.pdf](/uploads/581778eaed081f2a6c5278516aff0fd3/TOP_7_-_Neuer_Steckbrief_Vorhaben_Fortschreibung_Föd_Arch_RL.pdf) 
* [2025-05-13-Fortschreibungsprozess-Föderale IT-Architekturrichtlinie.pdf](/uploads/637ce2a323d8ba23b46f10d63f514d8a/2025-05-13-Fortschreibungsprozess-F%C3%B6derale_IT-Architekturrichtlinie.pdf)
* Status-Updates:
  * [2026-04-21-Status-Update-Fortschreibung der Föderalen IT-Architekturrichtlinie und Etablierung einer Richtlinien-Governance-2.pdf](/uploads/a7598abac6e58a266686c7969b98f9c4/2026-04-21-Status-Update-Fortschreibung_der_F%C3%B6deralen_IT-Architekturrichtlinie_und_Etablierung_einer_Richtlinien-Governance-2.pdf)

## Eckdaten Umsetzungsplanung (siehe Vorlage Umsetzungsplanung)

* Geschätzte Bearbeitungsdauer: fortlaufend
* tbd