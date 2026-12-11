Quelle: https://docs.fitko.de/fit/fit-ab/arbeitsergebnisse
Abgerufen: 2026-12-11
Markdown-Quelltext aus openCode (https://gitlab.opencode.de/fitko/docs/arc/-/raw/main/docs/fit-ab/arbeitsergebnisse.md), unverändert.

---

---
titel: "Arbeitsergebnisse des FIT-AB"
---
import useBaseUrl from '@docusaurus/useBaseUrl';

# Arbeitsergebnisse des FIT-AB

Auf dieser Seite werden Arbeitsergebnisse des FIT-AB veröffentlicht.
Die regelmäßig veröffentlichten Arbeitsergebnisse umfassen sowohl Liefergegenstände aus den vom FIT-AB formell beschlossenen [Vorhaben, die in Form von Arbeitsgruppen des Föderalen IT-Architekturmanagements (FIT-AGs) bearbeitet werden](./undertakings.md), sowie sonstige Arbeitsergebnisse des FIT-AB mit Ausnahme von Artefakten, die der unmittelbaren Entscheidungsvorbereitung in einem dem FIT-AB übergeordneten Gremium dienen.

**Übersicht**

- [Arbeitsergebnisse aus den Vorhaben des FIT-AB](#vorhaben)
  - [Persistente Identifikatoren (PIDs) für die deutsche Verwaltung](#pid)
  - [Entwicklung und Verprobung der föderalen Referenzarchitektur am Beispiel des Antragsmanagements](#referenzarchitektur)
  - [Adressvalidierung](#adressvalidierung)
  - [Einheitliche Verwendung von Geodaten für Zuständigkeiten im Portalverbund](#geodaten)
  - [Föderale IT-Architekturrichtlinie](#architekturrichtlinie)
  - [Leitlinien für die Gestaltung einer föderalen IT-Architekturrichtlinie](#leitlinie)
  - [Zielarchitektur Postfach- und Kommunikationslösungen](#zapuk)
  - [Pilotierung Messenger-Kommunikationskanal für die G2C-Kommunikation (Neo)](#g2ckommunikation)
  - [EfA-Mindestanforderungen](#efa-mindestanforderungen)
  - [Dokumentation der föderalen IT-Landschaft](#föderale-it-landschaft)
  - [Orientierung für die Parametrisierung](#efa-parametrisierung)
  - [Fähigkeitenlandkarte](#fähigkeitenlandkarte)
  - [Statusmonitor](#statusmonitor)
  - [Glossar](#glossar)
- [Projekte, die durch das föderale Architekturboard begleitet werden](#projekte)
  - [OZG-Hub](#ozg-hub)
  - [Bezahldienstschnittstelle](#bezahldienstschnittstelle)
  - [Deutsche Verwaltungscloud Strategie (DVS)](#dvs)
  - [FIT-Connect](#fit-connect)
  - [Föderale API-Autorisierungsinfrastruktur](#API-Autorisierungsinfrastruktur)
  - [Neukonzeption OSiP](#OSiP)


## Arbeitsergebnisse aus den Vorhaben des FIT-AB {#vorhaben}

### Persistente Identifikatoren (PIDs) für die deutsche Verwaltung {#pid} 
Persistente Identifikatoren (PIDs) 

"Persistente Identifikatoren (PIDs) sind weltweit eindeutige Kennungen (z. B. DOI, ORCID), die digitale Ressourcen dauerhaft identifizieren. Im Gegensatz zu Standard-URIs bleiben sie auch bei Serverumzügen oder Infrastrukturwechseln unverändert gültig. Sie sichern die langfristige Zitierfähigkeit, ermöglichen automatisierte Metadaten-Abrufe und verknüpfen Daten systemübergreifend (Linked Data), was die Nachverfolgbarkeit von Lizenzen und Herkunft optimiert. Während PIDs in der Forschung etabliert sind, fehlen sie in der öffentlichen Verwaltung bisher. 

Das Vorhaben verfolgte drei Kernziele:
1. IST-Analyse: Erfassung existierender PIDs, deren Nutzung, technischer Aufbereitung und benötigter Infrastrukturen.
2. SOLL-Bild: Definition der strategischen Zielzustände in 1, 5 und 10 Jahren.
3. Maßnahmenplan: Roadmap zur flächendeckenden Einführung von PIDs in der föderalen IT-Landschaft.

Das Vorhaben ist abgeschlossen. Alle Ergebnisse aus dem Vorhaben können im öffentlich zugänglichen [openCode-Repository hier](https://gitlab.opencode.de/it-planungsrat/fit-ab/vorhaben/-/boards/667?show=eyJpaWQiOiIyNCIsImZ1bGxfcGF0aCI6Iml0LXBsYW51bmdzcmF0L2ZpdC1hYi92b3JoYWJlbiIsImlkIjo0MDgxOH0%3D#/) einsehen .

### Vorprojekt zur Pilotierung von georeferenzierten Zuständigkeiten
Im Vorprojekt zur Pilotierung georeferenzierter Zuständigkeiten wurde die Grundlage geschaffen, um die Zuständigkeitsfindung im Portalverbund durch den gezielten Einsatz von Geodaten deutlich präziser und effizienter zu gestalten. 
Dazu wurden gemeinsam mit zentralen Akteuren praxisnahe Anwendungsfälle identifiziert, bestehende Lösungen analysiert und ein konsistentes Zielbild für die föderale IT-Architektur entwickelt. 
Ein besonderer Mehrwert liegt in der entwickelten Lösungsarchitektur, die bestehende Komponenten integriert und eine einheitliche, interoperable Nutzung von Geodaten ermöglicht. 
Darüber hinaus konnten wesentliche fachliche, technische und organisatorische Rahmenbedingungen sowie Standardisierungsbedarfe klar definiert werden. 
Mit dem erfolgreichen Abschluss liefert das Projekt eine entscheidungsreife Basis und empfiehlt die nächste Phase: die Pilotierung zur praktischen Erprobung und Skalierung der entwickelten Lösung.
 
Das "Vorprojekt zur Pilotierung von georeferenzierten Zuständigkeiten" diente der Fortführung der Arbeiten aus dem Vorgängervorhaben [Einheitliche Verwendung von Geodaten für Zuständigkeiten im Portalverbund](#geodaten).
 
- <a href={useBaseUrl("/assets/pdf/fit-ab_dokumente/260506_Geodaten_ZuFi_Ergebnispräsentation_S1.pdf")} target="_blank" rel="noopener noreferrer">Ergebnispräsentation: Vorprojekt zur Pilotierung von georeferenzierten Zuständigkeiten (pdf)</a>
- <a href={useBaseUrl("/assets/pdf/fit-ab_dokumente/260506_Geodaten_ZuFi_Architektur.pdf")} target="_blank" rel="noopener noreferrer">Vorprojekt zur Pilotierung von georeferenzierten Zuständigkeiten: Zielbild-Diagramm (pdf)</a>
- <a href={useBaseUrl("/assets/pdf/fit-ab_dokumente/260506_Geodaten_ZuFi_Zeitplan_Pilotierung.pdf")} target="_blank" rel="noopener noreferrer">Vorprojekt zur Pilotierung von georeferenzierten Zuständigkeiten: Zeitplan Pilotierung (pdf)</a>


### Entwicklung und Verprobung der föderalen Referenzarchitektur am Beispiel des Antragsmanagements {#referenzarchitektur}

Eine Referenzarchitektur ist eine standardisierte, wiederverwendbare Architekturvorlage, die als Orientierungshilfe für die Gestaltung und Entwicklung von IT-Systemen dient. Sie definiert grundlegende Strukturen, Komponenten, Schnittstellen und Prinzipien, die eine effiziente, skalierbare und interoperable IT-Landschaft fördern.
Im Rahmen des Vorhabens "Entwicklung und Verprobung der föderalen Referenzarchitektur am Beispiel des Antragsmanagements" hat das Föderale IT-Architekturboard den IST-Zustand für den Wertstrom "Inanspruchnahme einer digitalen Verwaltungsleistung" modelliert und die Anwendung der Methodik evaluiert. Die entstandenen Modellierungen können zur Analyse und Bewertung der IT-Infrastruktur genutzt werden und sind Grundlage für die weitere Bebauungsplanung.

- Die Ergebnisse des Vorhabens sind [hier](https://docs.fitko.de/fit/referenzarchitekturen/) veröffentlicht.
- Den Foliensatz der Abschlusssitzung finden Sie <a href={useBaseUrl("/assets/pdf/fit-ab_dokumente/2025-09-30_Anlage-Umlaufverfahren_Abschluss_AG-Referenzarchitektur.pdf")} target="_blank" rel="noopener noreferrer"> hier (pdf)</a>


### Adressvalidierung {#adressvalidierung}
Im Rahmen der Digitalisierung von Antrags- und Fachverfahren erfolgt bei der Adresserfassung, Adressbearbeitung und Bekanntgabe bislang keine einheitliche Prüfung auf postalische Richtigkeit der Adressen. Bei Bund, Ländern und Kommunen sind für diese Aufgabe unterschiedliche Services im Einsatz, teils aber auch gar keine. Beim Einsatz unterschiedlicher Adress-Services ist nicht sichergestellt, dass diese zu den gleichen Ergebnissen führen. Es gab bislang weder einheitlich beschriebene Anforderungen an eine Lösung für Adressvalidierungen bei der Digitalisierung von Verwaltungsleistungen, noch Standards für Schnittstellen zu Adressprüfungsdiensten. 
Das Vorhaben "Adressvalidierung" des Föderalen IT-Architekturboards hat für dieses bestehende Problem Lösungsvarianten erarbeitet.

- <a href={useBaseUrl("/assets/pdf/fit-ab_dokumente/Dokumentation_Vorhaben_Adressvalidierung_FIT-AB.pdf")} target="_blank" rel="noopener noreferrer">Dokumentation Vorhaben Adressvalidierung (pdf)</a>

- <a href={useBaseUrl("/assets/pdf/fit-ab_dokumente/FA_Adressvalidierung_FIT-AB.pdf")} target="_blank" rel="noopener noreferrer">Vorhaben Adressvalidierung: Funktionale Anforderungen (pdf)</a>

- <a href={useBaseUrl("/assets/pdf/fit-ab_dokumente/NFA_Adressvalidierung_FIT-AB.pdf")} target="_blank" rel="noopener noreferrer">Vorhaben Adressvalidierung: Nicht-funktionale Anforderungen (pdf)</a>

- <a href={useBaseUrl("/assets/pdf/fit-ab_dokumente/Adressdatenstandards_FIT-AB.pdf")} target="_blank" rel="noopener noreferrer">Adressdatenstandards (pdf)</a>

- <a href={useBaseUrl("/assets/pdf/fit-ab_dokumente/Vorhaben_Adressvalidierung_Adressdaten_FIT-AB.pdf")} target="_blank" rel="noopener noreferrer">Vorhaben Adressvalidierung: Adressdaten (pdf)</a>

- <a href={useBaseUrl("/assets/pdf/fit-ab_dokumente/Vorhaben_Adressvalidierung_Lösungsvarianten_FIT-AB.pdf")} target="_blank" rel="noopener noreferrer">Vorhaben Adressvalidierung: Lösungsvarianten (pdf)</a>

### Einheitliche Verwendung von Geodaten für Zuständigkeiten im Portalverbund {#geodaten}
In der föderal organisierten deutschen Verwaltung ist das Suchen und Finden von Zuständigkeiten für Verwaltungsleistungen eine wichtige Aufgabe. Derzeit basiert die Zuständigkeitsfindung (ZuFi) im Portalverbund ausschließlich auf verwaltungspolitischen Gebieten. In einigen Fällen gibt es Zuordnungen, welche auf Geodaten basieren (z.B. Schulbezirke, Kehrbezirke, Finanzamtsbezirke, Polizeireviere). Das Vorhaben hat für die Verwendung von Geodaten für die Zuständigkeitsfindung  verschiedene Anwendungsfälle untersucht, ein einheitliches Zieldesign entworfen und damit ein Orientierungsdokument erstellt, welches die untersuchten Anwendungsfälle, notwendige Komponenten, Standardisierungsbedarfe und Änderungsbedarfe der föderalen IT-Landschaft beschreibt.


- <a href={useBaseUrl("/assets/pdf/fit-ab_dokumente/orientierung_geodaten_v1.00.pdf")} target="_blank" rel="noopener noreferrer">Orientierungsdokument zur einheitlichen Verwendung von Geodaten für Zuständigkeiten im Portalverbund (pdf)</a>

### Föderale IT-Architekturrichtlinie {#architekturrichtlinie}
Das Architekturboard definiert die föderale IT-Architekturrichtlinie und entwickelt diese weiter. Die Richtlinie gilt für alle laufenden und neuen Projekte und Vorhaben, die Einfluss auf die föderale IT-Landschaft haben.

Darüber hinaus richtet sie sich an private und öffentliche IT-Dienstleister sowie Verantwortliche in Bund und Ländern. Ferner soll die Richtlinie den IT-Planungsrat dabei unterstützen, die IT-Architektur von Bund und Ländern aktiv zu steuern. Sie dient als Basis für weitere, domänenspezifische Richtlinien, die sukzessive erarbeitet werden.

- [Zur föderalen IT-Architekturrichtlinie](https://foederale-it-architekturrichtlinie.gov.de/)


### Leitlinien für die Gestaltung einer föderalen IT-Architekturrichtlinie {#leitlinie}
Leitlinien bilden den Rahmen für die strategische Ausrichtung und den Aufbau einer föderalen IT-Architektur. Die Leitlinien richten sich in erster Linie an die verantwortlichen Akteure, welche die föderale IT-Architektur ausarbeiten und umsetzen. Dazu zählen insbesondere die Mitglieder des föderalen IT-Architekturboards, Vertreter von Bund, Ländern, Kommunen sowie IT-Dienstleister. Zudem geben die Leitlinien politischen Entscheidungsträgern eine Entscheidungsunterstützung, um eine nachhaltige und zukunftsorientierte föderale IT-Architektur zu gewährleisten. Die vom föderalen IT-Architekturboard erarbeiteten Leitlinien basieren auf den föderalen und europäischen IT-Architekturvorgaben. Diese Vorgaben wurden auf strategischer Ebene sinnvoll zusammengeführt, um sechs zentrale Leitlinien zu entwickeln. Die daraus abgeleiteten Leitlinien bilden zudem die zukünftige strategische Grundlage für die weitere Ausgestaltung föderaler IT-Architekturvorgaben.

Das vorliegende Dokument definiert in der Version 1.0 sechs Leitlinien für die Gestaltung der föderalen IT-Architektur. Eine Fortschreibung erfolgt durch das föderale IT-Architekturboard.

- <a href={useBaseUrl("/assets/pdf/fit-ab_dokumente/FIT-AB_Leitlinien_für_die_Gestaltung_einer_föderalen_IT-Architektur.V1.0.pdf")} target="_blank" rel="noopener noreferrer">Zu den „Leitlinien für die Gestaltung einer föderalen IT-Architektur“ (pdf)</a>


### Zielarchitektur Postfach- und Kommunikationslösungen {#zapuk}
Alle Arbeits- und Zwischenergebnisse aus dem Vorhaben werden fortlaufend über ein [öffentlich zugängliches openCode-Repository](https://gitlab.opencode.de/it-planungsrat/fit-ab/zapuk) veröffentlicht.


- [Zielarchitektur Postfach- und Kommunikationslösungen auf openCode](https://gitlab.opencode.de/it-planungsrat/fit-ab/zapuk)

### Pilotierung Matrix-basierter Kommunikationskanal für die G2C-Kommunikation (Neo) {#g2ckommunikation}
Das Vorhaben ist abgeschlossen. Alle Ergebnisse aus dem Vorhaben können im nachfolgenden [öffentlich zugänglichen openCode-Repository](https://gitlab.opencode.de/fitko/g2x-matrix-pilot) eingesehen werden.


### EfA-Mindestanforderungen {#efa-mindestanforderungen}
Die EfA-Mindestanforderungen definieren Vorgaben zur Umsetzung von Online-Services nach dem „Einer für Alle“-Prinzip. Die EfA-Mindestanforderungen sind ein Nachnutzungsstandard im Sinne des [§ 6 Nr. 3d des Verwaltungsabkommen zur Umsetzung des Onlinezugangsgesetzes](https://docs.fitko.de/fit/policies/verwaltungsabkommen-ozg/#p6).

Gemäß Beschluss der Abteilungsleiterrunde vom 8.12.2020 [leider nicht-öffentlich] werden die EfA-Mindestanforderungen durch das Architekturboard des IT-Planungsrats fortgeschrieben. Die Beschlussfassung über Fortschreibungen erfolgt durch die Abteilungsleiterrunde.

- [Zu den EfA-Mindestanforderungen](https://docs.fitko.de/fit/policies/efa-mindestanforderungen/)

### Dokumentation der föderalen IT-Landschaft {#föderale-it-landschaft}
Aufbauend auf den föderalen IT-Architekturrichtlinien hat das föderale IT-Architekturboard die aktuelle IT-Landschaft auf der föderalen Ebene beschrieben.
Die IT-Landschaft wurde zum einen als Poster aufbereitet, zum anderen in einem umfangreichen Begleitdokument beschrieben.

Die Dokumentation der IT-Landschaft ist, neben den Architekturrichtlinien, ein weiterer wichtiger Baustein auf dem Weg zur Etablierung eines föderalen IT-Architekturmanagements.

- <a href={useBaseUrl("/assets/pdf/fit-ab_dokumente/Dokumentation_IT-Landschaft_1.0.pdf")} target="_blank" rel="noopener noreferrer">Dokumentation der föderalen IT-Landschaft herunterladen (Version 1.0) (2 MB, pdf)</a>
- <a href={useBaseUrl("/assets/pdf/fit-ab_dokumente/20220610_Foederale_IT-Landschaft_Poster_v1.01.pdf")} target="_blank" rel="noopener noreferrer">Poster der föderalen IT-Landschaft herunterladen (Version 1.01) (1 MB, pdf)</a>
- [Poster der föderalen IT-Landschaft als ArchiMate-File auf openCode](https://gitlab.opencode.de/fitko/foederale-it-landschaft)

### Orientierung für die Parametrisierung {#efa-parametrisierung}
Um die bundesweite Nachnutzung von Online-Diensten zu ermöglichen, die nach dem "Einer für Alle"-Prinzip (EfA) erstellt wurden, gibt das Architekturboard eine Orientierung für deren Parametrisierung.
Durch die Verwendung von Variablen (Parametern) soll die Flexibilität der EfA-Online-Dienste sichergestellt werden.

Dies soll standardisiert und gleichartig für möglichst viele Dienste der öffentlichen Verwaltung erfolgen.
Die Orientierung gibt Hinweise, wie die Parametrisierung von Diensten erfolgen soll, wie die Parameter definiert, gepflegt und abgerufen werden und welche Parameter verwendet werden sollen.
Sie richtet sich an alle an der OZG-Umsetzung beteiligte Personen und Institutionen.

Die Orientierung für die Parametrisierung wurde als Dokument in der Version 0.80 bereitgestellt.
Die Veröffentlichung in diesem frühen Stadium erfolgt, um Anmerkungen und Anregungen der interessierten Fachöffentlichkeit zu diskutieren.

- <a href={useBaseUrl("/assets/pdf/fit-ab_dokumente/20230227_FITKO-Orientierung_Parametrisierung_v0.80.pdf")} target="_blank" rel="noopener noreferrer">Orientierung Parametrisierung (Version0.80) (Version 1.01) (1 MB, pdf)</a>
- [Dokumentation zur EfA-Parametrisierung auf dem Föderalen Entwicklungsportal](https://docs.fitko.de/efa-parametrisierung/)

### Fähigkeitenlandkarte {#fähigkeitenlandkarte}
Die föderale IT-Fähigkeitenlandkarte ist eine strukturierte Zusammenstellung von Fähig­keiten, die vom föderalen IT-Architekturboard als notwendig für die Erarbeitung und Umsetzung einer föderalen IT-Strategie – und damit für die Weiterentwicklung der föde­ralen IT-Landschaft – erachtet werden. Die Fähigkeiten sind hierbei als grundsätzlich er­forderliche Vermögen der Gesamtheit der daran beteiligten Akteure zu verstehen, losge­löst von ihrer konkreten Implementierung. Die Beschreibung der einzelnen Fähigkeiten er­folgte im Hinblick auf die besonderen Herausforderungen des föderalen Kontextes. Anhand der gegebenen Beschreibungen kann eine Analyse vorgenommen werden, inwie­fern die genannten Fähigkeiten bereits in der Gruppe der beteiligten Organisationen (fö­derale IT-Gruppe) vorhanden sind und für welche Fähigkeiten ein Entwicklungsbedarf be­steht. Hierfür und für ein entsprechendes weiteres Vorgehen wird im Dokument ein grundsätzlicher Verfahrensvorschlag aufgeführt.

- <a href={useBaseUrl("/assets/pdf/fit-ab_dokumente/Fähigkeitenlandkarte_v1.0.pdf")} target="_blank" rel="noopener noreferrer">Fähigkeitenlandkarte zur Entwicklung und planvollen Umsetzung einer föderalen IT-Strategie Deutschlands (Version 1.0) (1 MB, pdf)</a>

### Statusmonitor {#statusmonitor}
Das FIT-AB Vorhaben "Statusmonitor" wurde vollständig umgesetzt und produktiv in die BundID integriert. Die Funktionalität steht als Liefergegenstand im Postfach des Zentralen Bürgerpostfachs (ZBP) zur Verfügung und ist als zusätzlicher Reiter "Anträge" in der BundID-Oberfläche implementiert.

Zu den weiteren Arbeitsergebnissen zählen die fachliche und technische Ausgestaltung, die Bereitstellung der Schnittstellenbeschreibung zur Anbindung über das ZBP sowie die Vorstellung und fachliche Einordnung im Rahmen der BundID-Insights-Veranstaltung. Erste Fachverfahren haben die Funktionalität bereits angebunden. Damit liegt eine einsatzfähige Lösung vor, die in den Regelbetrieb überführt und schrittweise weiter verbreitet wird.
Die aktuellen Informationen zum Vorhaben finden Sie [hier](https://gitlab.opencode.de/it-planungsrat/fit-ab/vorhaben/-/issues/6).


Ergebnisse/Liefergegenstände im Einzelnen:

•	Fachliche Definition der Inhalte der Statusnachrichten: Siehe ZBP Schnittstellenbeschreibung, zu finden im BundID SSP Download Bereich [**hier**](https://ssp.id.bund.de/ip?id=kb_home) (*Abschnitt 4.2.2*)

•	Nachnutzbare technische Definition der Statusnachrichten finden Sie [**hier**](http://schema.fitko.de/statusmonitor/status-schema/0.9.0/status-update.schema.json)

•	<a href={useBaseUrl("/assets/pdf/fit-ab_dokumente/FIT-AB-Statusmonitor.pdf")} target="_blank" rel="noopener noreferrer">Oberflächen Mock Ups für die Darstellung des Statusmonitors im Frontend zum Benutzerkonto</a> 

•	Testbarer PoC in einer geeigneten Testumgebung: Der Statusmonitor steht auf der Integrationstestumgebung der BundID für Tests durch interessierte Anwendungen zur Verfügung, Informationen zur Anmeldung und weitere Hinweise sind auf dem BundID SSP zu finden [hier](https://ssp.id.bund.de/ip?id=ip_public)

### Glossar {#glossar}
Im Rahmen der Ausarbeitung unterschiedlicher Vorhaben wurde deutlich, dass (Fach-)Begriffe bislang nicht eindeutig definiert sind und Raum für verschiedene Interpretationen zulassen. Das Föderale IT-Architekturboard hat aufgrund dieser Erkenntnis das Vorhaben "Glossar" ins Leben gerufen.   
Den aktuellen Stand des Glossars finden Sie auf der Seite [Terminologie des Föderalen IT-Architekturmanagements](../dam-terminologie.md) und auf [openCode](https://gitlab.opencode.de/it-planungsrat/fit-ab/terminology/).  


## Projekte, die durch das föderale Architekturboard begleitet werden {#projekte}

### OZG-Hub {#ozg-hub}
Der OZG-Hub ist ein integratives System, das ermöglichen soll, Online-Dienste (Antragsverfahren) schnell und standardisiert zu erstellen und online verfügbar zu machen. Der OZG-Hub bietet dafür alle erforderlichen Werkzeuge in einer Umgebung.
Die Anbindung an alle relevanten Schnittstellen ist möglich und erfolgt über eine zentrale Komponente.

### Bezahldienstschnittstelle {#bezahldienstschnittstelle}
Wenn Bürger:innen online einen Antrag an die Verwaltung stellen, können Gebühren anfallen. Diese Gebühren könnten idealerweise direkt online bezahlt werden, wie es im Internet üblich ist. Damit sich nicht jeder Online-Dienst um Schnittstellen zu Bezahldiensten (z. B. Paypal) kümmern muss, soll eine zentrale Schnittstelle entwickelt werden, die von allen anderen nachgenutzt werden kann.

- [Standard XBezahldienste auf der Informationsplattform für Föderale IT-Standards](https://docs.fitko.de/fit-standards/xbezahldienste/)

### Deutsche Verwaltungscloud Strategie (DVS) {#dvs}
Der IT-Planungsrat hat in seiner 32. Sitzung die Arbeitsgruppe „Cloud Computing und Digitale Souveränität“ beschlossen.
In seiner 33. Sitzung hat er mit [Beschluss 2020/54](https://www.it-planungsrat.de/beschluss/beschluss-2020-54) das Konzept der „Deutschen Verwaltungscloud Strategie (DVS)“ verabschiedet.
Das Vorhaben erarbeitet u. a. offene Standards und Schnittstellen, um kritische Abhängigkeiten aufzulösen als Beitrag zur Stärkung der digitalen Souveränität.

### Projekt FIT-Connect {#fit-connect}
Ein zentraler Baustein der föderalen IT-Architektur ist FIT-Connect.
Im Auftrag des IT-Planungsrats erarbeitete die FITKO mit diesem Projekt eine Plattform zur Vernetzung der an der OZG-Leistungserbringung beteiligten Akteur:innen.
Das umfasst den Aufbau einer einheitlichen Infrastruktur, Möglichkeiten für unkomplizierten Datenaustausch und die Bereitstellung einer Entwicklungsumgebung.
Aus dem Projekt FIT-Connect gingen mit [Beschluss 2022/32](https://www.it-planungsrat.de/beschluss/beschluss-2022-32) zwei Produkte des IT-Planungsrates hervor:

- [Produkt FIT-Connect](https://www.fitko.de/produktmanagement/fit-connect)
- [Produkt Föderales Entwicklungsportal](https://www.fitko.de/produktmanagement/foederales-entwicklungsportal)

### Projekt Föderale API-Autorisierungsinfrastruktur{#API-Autorisierungsinfrastruktur}

Die föderale API‑Autorisierungsinfrastruktur schafft ein einheitliches, standardbasiertes Fundament zur sicheren und wirtschaftlichen Autorisierung von APIs in der öffentlichen Verwaltung und reduziert so Komplexität, Kosten und Sicherheitsrisiken.
Als zentrale Arbeitsergebnisse wurden föderale Sicherheitsvorgaben auf Basis etablierter Standards (u. a. OAuth, OpenID Connect, FAPI 2.0) sowie eine Zielarchitektur für die standardisierte Integration und Nutzung von APIs föderaler Basisdienste entwickelt.
Die Zielarchitektur strukturiert die Nutzung über drei Wertströme (Bereitstellung, Integration und Nutzung von APIs) und ermöglicht skalierbare, sichere und wirtschaftliche Interaktionen zwischen Basisdiensten und Fachverfahren.
Mit dem Föderalen Plattform Directory (FöPD) wurde zudem ein zentrales Self‑Service‑Portal konzipiert, das Registrierung, Berechtigungsmanagement und Anbindung von API‑Clients standardisiert und automatisiert unterstützt.
Ergänzend wurden unterstützende Artefakte wie Glossar, Anforderungen und Architekturprinzipien bereitgestellt, um ein konsistentes Begriffsverständnis und eine einheitliche Umsetzung im föderalen Kontext sicherzustellen.

- <a href={useBaseUrl("/assets/pdf/fit-ab_dokumente/Arbeitsergebnisse/API_Autorisierungsinfrastruktur/01_API_Präsentation_API_AI_s.pdf")} target="_blank" rel="noopener noreferrer"> Präsentation der Ergebnisse im FIT-AB (pdf)</a>

- <a href={useBaseUrl("/assets/pdf/fit-ab_dokumente/Arbeitsergebnisse/API_Autorisierungsinfrastruktur/02_Zielarchitektur_Föderale-API-Autorisierungsinfrastruktur_Kurzfassung_v1.0.pdf")} target="_blank" rel="noopener noreferrer"> Zielarchitektur Föderale API-Autorisierungsinfrastruktur v1.0 (Kurzfassung) (pdf)</a>

- <a href={useBaseUrl("/assets/pdf/fit-ab_dokumente/Arbeitsergebnisse/API_Autorisierungsinfrastruktur/03_Zielarchitektur_Föderale-API-Autorisierungsinfrastruktur_Langfassung_v1.0.pdf")} target="_blank" rel="noopener noreferrer"> Zielarchitektur Föderale API-Autorisierungsinfrastruktur v1.0 (Langfassung) (pdf)</a>

- <a href={useBaseUrl("/assets/pdf/fit-ab_dokumente/Arbeitsergebnisse/API_Autorisierungsinfrastruktur/04_API-Sicherheitsvorgaben-Rahmendokument_v1.0.pdf")} target="_blank" rel="noopener noreferrer"> Sicherheitsvorgaben (Rahmendokument) v1.0 (pdf)</a>

- <a href={useBaseUrl("/assets/pdf/fit-ab_dokumente/Arbeitsergebnisse/API_Autorisierungsinfrastruktur/05_Sicherheitsvorgaben-Schutzbedarf-normal_v1.0.pdf")} target="_blank" rel="noopener noreferrer"> Sicherheitsvorgaben: Schutzbedarf "normal" v1.0 (pdf)</a>

- <a href={useBaseUrl("/assets/pdf/fit-ab_dokumente/Arbeitsergebnisse/API_Autorisierungsinfrastruktur/06_Sicherheitsvorgaben-Schutzbedarf-hoch-und-sehr-hoch_v1.0.pdf")} target="_blank" rel="noopener noreferrer"> Sicherheitsvorgaben: Schutzbedarf "hoch" und "sehr hoch" v1.0 (pdf)</a>

- <a href={useBaseUrl("/assets/pdf/fit-ab_dokumente/Arbeitsergebnisse/API_Autorisierungsinfrastruktur/07_Sicherheitsvorgaben-BCP-Attacker-Model_v1.0.pdf")} target="_blank" rel="noopener noreferrer"> Sicherheitsvorgaben: BCP-Attacker-Model v1.0 (pdf)</a>

- <a href={useBaseUrl("/assets/pdf/fit-ab_dokumente/Arbeitsergebnisse/API_Autorisierungsinfrastruktur/08_Sicherheitsvorgaben-FAPI-Attacker-Model_v1.0.pdf")} target="_blank" rel="noopener noreferrer"> Sicherheitsvorgaben: FAPI-Attacker-Model v1.0 (pdf)</a>

- <a href={useBaseUrl("/assets/pdf/fit-ab_dokumente/Arbeitsergebnisse/API_Autorisierungsinfrastruktur/09_Glossar_Föderale-API-Autorisierungsinfrastruktur_v1.0.pdf")} target="_blank" rel="noopener noreferrer"> Glossar Föderale API Autorisierungsinfrastruktur v1.0 (pdf)</a>

- <a href={useBaseUrl("/assets/pdf/fit-ab_dokumente/Arbeitsergebnisse/API_Autorisierungsinfrastruktur/10_Föderales-Plattform-Directory_Mockups_v1.0.pdf")} target="_blank" rel="noopener noreferrer"> Föderales Plattform Directory der föderalen API-Autorisierungsinfrastruktur (pdf)</a>

### Neukonzeptions OSiP {#OSiP}

Im Vorhaben „Neukonzeption und Neuentwicklung OSiP (NEOSiP)“ wurde auf Basis einer umfassenden Bestandsanalyse und multi‑methodischen Anforderungserhebung ein fachlich‑technisches Zielbild inklusive konsolidierter Anforderungen, Architekturkonzept und dokumentierter Architekturentscheidungen entwickelt.
Kernarbeitsergebnis ist eine Zielarchitektur mit zentraler, asynchroner Transportinfrastruktur für den Ende‑zu‑Ende‑verschlüsselten Nachrichtenaustausch sowie klarer Trennung von Transportfunktionalität und Fachlogik zur Steigerung von Sicherheit und Reduktion der Komplexität.
Ergänzend wurden standardisierte Grundlagen geschaffen, darunter eine konsolidierte Anforderungsliste, ein Glossar sowie Architekturartefakte und ‑entscheidungen (ADRs) zur transparenten und nachvollziehbaren Ausgestaltung der Lösung.
Im Rahmen der Umsetzungsplanung wurden zudem strukturierte Arbeitspakete zur Architekturabstimmung und Erprobung definiert, inklusive Datenstandard, Fachverfahrenskataster, Proof of Concept und Migrationskonzept für den Übergang vom Bestandssystem.
Flankierend wurden rechtliche und organisatorische Rahmenbedingungen – insbesondere zu Datenschutz, zentralem Betrieb und Verantwortlichkeitsmodellen – durch ein Rechtsgutachten analysiert und in die Zielarchitektur integriert.

- <a href={useBaseUrl("/assets/pdf/fit-ab_dokumente/Arbeitsergebnisse/OSiP/2026-05-19-FIT-AB-TOP_05-OSiP-V2_s.pdf")} target="_blank" rel="noopener noreferrer"> Präsentation FIT-AB: Neukonzeption OSiP (pdf)</a>

- <a href={useBaseUrl("/assets/pdf/fit-ab_dokumente/Arbeitsergebnisse/OSiP/Anlage_02_OSiP-Gesamtdokumentation_Zielarchitektur.pdf")} target="_blank" rel="noopener noreferrer"> OSiP Gesamtdokumentation: Zielarchitektur (pdf)</a>

- <a href={useBaseUrl("/assets/pdf/fit-ab_dokumente/Arbeitsergebnisse/OSiP/Anlage_03_Begleitdokument_Zielarchitektur_Executive_Summary.pdf")} target="_blank" rel="noopener noreferrer"> Begleitdokumentation Zielarchitektur: Executive Summary (pdf)</a>

- <a href={useBaseUrl("/assets/pdf/fit-ab_dokumente/Arbeitsergebnisse/OSiP/Anlage_04_Begleitdokument_Zielarchitektur_Anforderungsliste.xlsx")} target="_blank" rel="noopener noreferrer"> Begleitdokumentation Zielarchitektur: Anforderungsliste (xlsx)</a>

- <a href={useBaseUrl("/assets/pdf/fit-ab_dokumente/Arbeitsergebnisse/OSiP/Anlage_05_Begleitdokument_Zielarchitektur_Architekturentscheidungen.pdf")} target="_blank" rel="noopener noreferrer"> Begleitdokumentation Zielarchitektur: Architekturentscheidungen (pdf)</a>

- <a href={useBaseUrl("/assets/pdf/fit-ab_dokumente/Arbeitsergebnisse/OSiP/Anlage_06_Begleitdokument_Zielarchitektur_Glossar.xlsx")} target="_blank" rel="noopener noreferrer"> Begleitdokumentation Zielarchitektur: Glossar (xlsx)</a>

- <a href={useBaseUrl("/assets/pdf/fit-ab_dokumente/Arbeitsergebnisse/OSiP/Anlage_07_Begleitdokument_Rechtsgutachten_Datenschutz.pdf")} target="_blank" rel="noopener noreferrer"> Begleitdokumentation Zielarchitektur: Rechtsgutachten Datenschutz (pdf)</a>



