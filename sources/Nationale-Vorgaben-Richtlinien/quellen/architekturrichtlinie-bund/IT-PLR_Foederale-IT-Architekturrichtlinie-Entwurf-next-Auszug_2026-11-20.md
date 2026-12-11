Quelle: https://gitlab.opencode.de/it-architekturrichtlinien/foederale-it-architekturrichtlinie/-/tree/next/dokument/2_Architekturvorgaben (Branch `next`, Commit c9338614 vom 2026-11-20) und https://gitlab.opencode.de/it-architekturrichtlinien/foederale-it-architekturrichtlinie/-/tree/1.9.0/dokument/2_Architekturvorgaben (Tag 1.9.0)
Abgerufen: 2026-12-11

---

# Föderale IT-Architekturrichtlinie: Auszug aus dem Entwurf der Fortschreibung (Branch `next`) im Vergleich zu Version 1.9.0

Herausgeber der beschlossenen Fassung: IT-Planungsrat (B-2025/17-IT, 26.03.2025), gepflegt vom FIT-AB auf openCode. Der Branch `next` ist ein **nicht beschlossener Arbeitsstand**. Wiedergegeben ist jeweils nur der Vorgabentext bis zur Markierung `DirectiveTextEnd` (ohne Fußnoten und Self-Assessment-Fragen), unverändert aus den Markdown-Quelldateien.

## FV-01_Nutzungs-_und_Leistungsverpflichtung – Entwurf `next` (2026-11-20)

```markdown
##### ID: V-9019-R04
#### FV-01 Nutzungs- und Leistungsverpflichtung

###### Die allgemeine Nutzungs- und Leistungsverpflichtung **soll** *eingehalten* werden.

**Regeln der Nationalen Architekturrichtlinie**

 1. Die gemeinsam zu nutzende Basis-, Querschnitts- und Infrastruktur-IT **soll** anhand der *IT-Rahmenarchitektur* festgelegt werden.
 2. Die Verpflichtung zur Nutzung und Leistung **soll** durch *Wirtschaftlichkeit* nachgewiesen werden (u.a. WiBe[^ITRAT-WiBe]).

**Föderale Ergänzung**

3. Online-Dienste MÜSSEN für die Identifizierung und Authentifizierung von natürlichen Personen mindestens das vom Bund bereitgestellte Nutzerkonto (BundID), die eID-Funktion einer eID-Karte (Personalausweis, elektronischer Aufenthaltstitel, Unionsbürgerkarte) oder die EUDI-Wallet einbinden, sofern eine Authentifizierung auf Vertrauensniveau „substantiell“ oder „hoch“ erforderlich ist.
4. Online-Dienste MÜSSEN für die Identifizierung und Authentifizierung von juristischen Personen mindestens das einheitliche Organisationskonto (Mein Unternehmenskonto) einbinden, sofern eine Authentifizierung auf Vertrauensniveau „substantiell“ erforderlich ist.
5. EfA-Online-Dienste MÜSSEN, sofern die fachliche Anforderung einer Vorabzahlung gegeben ist und die Berechnung einer Gebühr im Online-Dienst möglich ist, über den Standard XBezahldienste[^XBezahldienste] die Bezahlkomponenten der empfangenden Behörden parametrisiert aufrufen können.
6. Antragsbearbeitenden Behörden MÜSSEN, sofern die fachliche Anforderung einer Vorabzahlung gegeben ist und die Berechnung einer Gebühr im Online-Dienst möglich ist, eine Bezahlkomponente sowie die Parameter für deren Aufruf bereitstellen.

**Begründung**

 - Die Nutzung gemeinsamer Basis-, Querschnitts- und Infrastrukturdienste dient der Harmonisierung und Konsolidierung der IT.

**Abhängigkeiten**

 - Keine

**Implikationen**

 1. Für alle Funktionen und Anwendungsbereiche, für die Basis-, Querschnitts- und Infrastrukturdienste bereitgestellt werden, werden die evtl. vorhandenen eigenen Lösungen zukünftig abgelöst.
 2. Anwendungen und Dienste, die die entsprechenden Funktionen nutzen, werden entsprechend umgestellt.
 3. Mit der Eintragung eines Dienstes im Produktkatalog als angekündigter Dienst führt die nutzende Behörde notwendige Vorbereitungsmaßnahmen mit Prüfung der späteren Nutzung anhand der eigenen Anforderungen und Bedarfe durch.
 4. Nutzende Behörden und IT-Dienstleister stimmen sich im Rahmen von Projekten und Aufträgen über die gegenseitige Nutzungs- und Leistungsverpflichtung ab.
 5. Für Behörden mit Bedarf zur Nutzung von geplanten oder angekündigten Diensten vor der Produktivsetzung werden durch die Maßnahmen entsprechende Transitionspapiere (Zwischen-/ Übergangslösung) bereitgestellt.


```

## FV-01_Nutzungs-_und_Leistungsverpflichtung – Version 1.9.0 (beschlossen)

```markdown
##### ID: V-9019-R04
#### FV-01 Nutzungs- und Leistungsverpflichtung

###### Die allgemeine Nutzungs- und Leistungsverpflichtung **soll** *eingehalten* werden.

**Regeln der Nationalen Architekturrichtlinie**

 1. Die gemeinsam zu nutzende Basis-, Querschnitts- und Infrastruktur-IT **soll** anhand der *IT-Rahmenarchitektur* festgelegt werden.
 2. Die Verpflichtung zur Nutzung und Leistung **soll** durch *Wirtschaftlichkeit* nachgewiesen werden (u.a. WiBe[^ITRAT-WiBe]).

**Begründung**

 - Die Nutzung gemeinsamer Basis-, Querschnitts- und Infrastrukturdienste dient der Harmonisierung und Konsolidierung der IT.

**Abhängigkeiten**

 - Keine

**Implikationen**

 1. Für alle Funktionen und Anwendungsbereiche, für die Basis-, Querschnitts- und Infrastrukturdienste bereitgestellt werden, werden die evtl. vorhandenen eigenen Lösungen zukünftig abgelöst.
 2. Anwendungen und Dienste, die die entsprechenden Funktionen nutzen, werden entsprechend umgestellt.
 3. Mit der Eintragung eines Dienstes im Produktkatalog als angekündigter Dienst führt die nutzende Behörde notwendige Vorbereitungsmaßnahmen mit Prüfung der späteren Nutzung anhand der eigenen Anforderungen und Bedarfe durch.
 4. Nutzende Behörden und IT-Dienstleister stimmen sich im Rahmen von Projekten und Aufträgen über die gegenseitige Nutzungs- und Leistungsverpflichtung ab.
 5. Für Behörden mit Bedarf zur Nutzung von geplanten oder angekündigten Diensten vor der Produktivsetzung werden durch die Maßnahmen entsprechende Transitionspapiere (Zwischen-/ Übergangslösung) bereitgestellt.


```

## TV-02_Schnittstellen – Entwurf `next` (2026-11-20)

```markdown
##### ID: V-9071-R04
#### TV-02 Schnittstellen

###### Die Schnittstellen **sollen** *standardisiert* implementiert undgenutzt werden.

**Regeln der Nationalen Architekturrichtlinie**

 1. Die Schnittstellen **sollen** *reduziert* und auf Basis offener *Standards* implementiert und genutzt werden.
 2. Die Schnittstellen **müssen** *dokumentiert* werden.
 3. Die Schnittstellen **müssen** hinsichtlich der *Protokolldaten* zugänglich sein.

**Föderale Ergänzung**

4. IT-Systeme in Eigen- und Auftragsentwicklung MÜSSEN nach dem API-First-Prinzip gestaltet werden, d.h. ihre Funktionalität ist vorrangig über maschinenlesbare Schnittstellen bereitzustellen.
5. Sofern IT-Systeme Benutzeroberflächen bereitstellen, MÜSSEN diese auf den vom IT-System bereitgestellten maschinenlesbaren Schnittstellen aufsetzen, sodass deren Funktionalität auch automatisiert über Schnittstellen genutzt werden kann.
6. Bei der Beschaffung von Standardsoftware (auch SaaS) MUSS das API-First-Prinzip im Sinne von (4) und (5) als Wertungskriterium berücksichtigt werden.
7. Schnittstellenspezifikationen SOLLEN im Format OpenAPI[^OpenAPI] in Version 3.1.0 oder höher dokumentiert und gemäß Semantic-Versioning-Spezifikation[^SemVer] versioniert sein.
8. Schnittstellenspezifikationen MÜSSEN im Sinne von [OZG § 6 Abs. 4](https://docs.gov.de/resources/?filter=type%3Aapi) im API-Katalog des Föderalen Entwicklungsportals[^APIKatalog] veröffentlicht werden.
9. Länderübergreifende Onlinedienste mit mehr als 16 angebundenen Fachbehörden **müssen** die für den Empfang des Antrags zuständigen Behörden und deren technische Routinginformationen aus dem Portalverbund (z.B. über die FIT-Connect Routing API) automatisch ermitteln.
10. Onlinedienste **können** die für den Empfang eines Antrags zuständigen Fachbehörden sowie deren technische Routinginformationen bei maximal 16 angebundenen Fachbehörden direkt im Onlinedienst hinterlegen und pflegen.
11. Länderübergreifende Onlinedienste mit mehr als 16 angebundenen Fachbehörden **müssen** die Übermittlung von Antragsdaten an Fachverfahren gemäß dem API-First-Ansatz maschinenlesbar über die FIT-Connect-Infrastruktur ermöglichen. Sofern es in einzelnen Fachdomänen bereits bundesweit etablierte Übertragungsstandards gibt, **kann** nach Freigabe durch das Föderale IT-Architekturboard (FIT-AB) von dieser Regelung im jeweiligen spezifischen Geltungsbereich abgewichen werden.

**Begründung**

 - Die Komplexität der IT-Landschaft und der Aufwand für das Management steigen mit der Anzahl an IT-Lösungen und Verbindungen zwischen diesen.
 - Zur Minimierung soll die Standardisierung gestärkt werden und die Komplexität kontrolliert gemanagt werden.
 - Für die Ausgestaltung sind die Festlegungen in den Architekturen und für die Standardisierung die verfügbaren Standards in den technischen Vorgaben und technischen Spezifikationen zu verwenden.
 - Die Stärkung der Entkopplung und Informationssicherheit wird durch eine überschaubare Anzahl an standardisierten Schnittstellen befördert.

**Abhängigkeiten**

 - [AV-02 Interoperabilität](../2_1_Allgemeine_Vorgaben/AV-02_Interoperabilitaet.md)
 - [AV-08 Sicherheit und Schutz](../2_1_Allgemeine_Vorgaben/AV-08_Sicherheit_und_Schutz.md)
 - [AV-09 Souveränität](../2_1_Allgemeine_Vorgaben/AV-09_Souveraenitaet.md)
 - [AV-10 Skalierbarkeit](../2_1_Allgemeine_Vorgaben/AV-10_Skalierbarkeit.md)

**Implikationen**

 1. Die Behörden verbinden die in ihrer Hoheit liegenden Dienste oder IT-Lösungen über die wenigen Standardschnittstellen und -APIs.
 2. Individualanbindungen müssen begründet, im Architekturmanagement begleitet und gepflegt sowie gesondert beauftragt und finanziert werden.
 3. Die Anzahl der bilateralen und individuellen Schnittstellen wird sinken.
 4. Die Integrationstiefe wird auf ein in Architekturen definiertes Standardniveau festgelegt.
 5. Schnittstellenspezifikation sollen frühzeitig mit allen Beteiligten abgestimmt und im Rahmen der (Weiter-)Entwicklung eines IT-Systems iterativ weiterentwickelt werden.
 6. Das FIT-AB führt und veröffentlicht eine Liste der freigegebenen fachdomänenspezifischen Übertragungsstandards als **Anlage X** zu dieser Architekturrichtlinie.

```

## TV-02_Schnittstellen – Version 1.9.0 (beschlossen)

```markdown
##### ID: V-9071-R04
#### TV-02 Schnittstellen

###### Die Schnittstellen **sollen** *standardisiert* implementiert undgenutzt werden.

**Regeln der Nationalen Architekturrichtlinie**

 1. Die Schnittstellen **sollen** *reduziert* und auf Basis offener *Standards* implementiert und genutzt werden.
 2. Die Schnittstellen **müssen** *dokumentiert* werden.
 3. Die Schnittstellen **müssen** hinsichtlich der *Protokolldaten* zugänglich sein.

**Begründung**

 - Die Komplexität der IT-Landschaft und der Aufwand für das Management steigen mit der Anzahl an IT-Lösungen und Verbindungen zwischen diesen. 
 - Zur Minimierung soll die Standardisierung gestärkt werden und die Komplexität kontrolliert gemanagt werden. 
 - Für die Ausgestaltung sind die Festlegungen in den Architekturen und für die Standardisierung die verfügbaren Standards in den technischen Vorgaben und technischen Spezifikationen zu verwenden. 
 - Die Stärkung der Entkopplung und Informationssicherheit wird durch eine überschaubare Anzahl an standardisierten Schnittstellen befördert.
 
**Abhängigkeiten**

 - [AV-02 Interoperabilität](../2_1_Allgemeine_Vorgaben/AV-02_Interoperabilitaet.md)
 - [AV-08 Sicherheit und Schutz](../2_1_Allgemeine_Vorgaben/AV-08_Sicherheit_und_Schutz.md)
 - [AV-09 Souveränität](../2_1_Allgemeine_Vorgaben/AV-09_Souveraenitaet.md)
 - [AV-10 Skalierbarkeit](../2_1_Allgemeine_Vorgaben/AV-10_Skalierbarkeit.md)

**Implikationen**

 1. Die Behörden verbinden die in ihrer Hoheit liegenden Dienste oder IT-Lösungen über die wenigen Standardschnittstellen und -APIs.
 2. Individualanbindungen müssen begründet, im Architekturmanagement begleitet und gepflegt sowie gesondert beauftragt und finanziert werden.
 3. Die Anzahl der bilateralen und individuellen Schnittstellen wird sinken.
 4. Die Integrationstiefe wird auf ein in Architekturen definiertes Standardniveau festgelegt.


```

## TV-08_Protektion – Entwurf `next` (2026-11-20)

```markdown
##### ID: V-9047-R04
#### TV-08 Protektion

###### Die Protektion **muss** durch technische *Sicherheitssysteme* sichergestellt werden.

**Regeln der Nationalen Architekturrichtlinie**

 1. Die Protektion **muss** durch *kryptografische Verfahren* nach dem Stand der Technik sichergestellt werden (BSI TR-02102 Empfehlungen und Schlüssellängen inklusive TLS, IPSec und SSH[^BSI-TR02102], BSI TR-03116 Vorgaben[^BSI-TR03116]).
 2. Die Protektion **muss** durch *Protokollierung* von Ereignissen und *Detektion* von Cyberangriffen sichergestellt werden (u.a. BSI Mindeststandard Protokollierung und Detektion[^BSI-PDCA], BSI OPS.1.1.5 Protokollierung[^BSI-OPS115], BSI DER.1 Detektion[^BSI-DER1]).
 3. Die Protektion **muss** durch *Virenschutz* und *Schadprogrammabwehr* nach aktuellem Stand der Technik sichergestellt werden (u.a. OPS.1.1.4 Schadprogramme[^BSI-OPS114]).

**Föderale Ergänzung**

4. Zusätzlich zum Einsatz einer Transportverschlüsselung (TLS) MÜSSEN Online-Dienste eine inhaltsdatenverschlüsselte Übermittlung der Daten zwischen a) dem Endgerät der antragstellenden Person (Ende-zu-Ende-Verschlüsselung) bzw. b) dem Online-Dienst bzw. c) dem Portal, auf dem der Dienst betrieben wird, und der zuständigen Behörde (Fachverfahren) sicherstellen.
5. Die Verschlüsselung MUSS mindestens bis zu einem von der nachnutzenden Behörde zu definierenden Endpunkt reichen.
6. Die verwendeten Zertifikate müssen der Verwaltungs-PKI entstammen.

**Begründung**

 - Kryptografische Verfahren sind ein zentrales Instrument, um die Schutzziele „Vertraulichkeit“ und „Integrität“ der verarbeiteten Informationen angemessen und wirksam sicherzustellen.
 - Zielgerichtete Handlungen gegen die Informationssicherheit lassen sich nur durch die detaillierte Analyse von Protokollierungsdaten erkennen.
 - Die Sicherstellung der Schadprogrammabwehr ist ein integraler Bestandteil der Sicherheitskonzeption im Sinne des ISM.

**Abhängigkeiten**

 - [AV-08 Sicherheit und Schutz](../2_1_Allgemeine_Vorgaben/AV-08_Sicherheit_und_Schutz.md)

**Implikationen**

 1. Die für IT-Verfahren umgesetzten kryptographischen Verfahren sind stets unter Beachtung der Technischen Richtlinien des BSI auf dem aktuellen Stand der Technik zu halten.
 2. Die Konzeption muss turnusmäßig überprüft werden.
 3. Bereits bei der Konzeption von IT-Verfahren ist ein Protokollierungskonzept zu erstellen und im Weiteren zu berücksichtigen.
 4. Die Meldepflichten gemäß § 4 Abs. 6 BSIG i. V. m. der AVV zum BSIG sind zu beachten.
 5. Um dem nachzukommen, ist ein Prozess für ein Sicherheitsvorfallmanagement zu etablieren.
 6. Umfang und Leistung der o. g. Schutzsysteme sind an die aktuellen Bedrohungsszenarien anzupassen. Weiterhin ist dies auch in Bezug auf Clients zu berücksichtigen.


```

## TV-08_Protektion – Version 1.9.0 (beschlossen)

```markdown
##### ID: V-9047-R04
#### TV-08 Protektion

###### Die Protektion **muss** durch technische *Sicherheitssysteme* sichergestellt werden.

**Regeln der Nationalen Architekturrichtlinie**

 1. Die Protektion **muss** durch *kryptografische Verfahren* nach dem Stand der Technik sichergestellt werden (BSI TR-02102 Empfehlungen und Schlüssellängen inklusive TLS, IPSec und SSH[^BSI-TR02102], BSI TR-03116 Vorgaben[^BSI-TR03116]).
 2. Die Protektion **muss** durch *Protokollierung* von Ereignissen und *Detektion* von Cyberangriffen sichergestellt werden (u.a. BSI Mindeststandard Protokollierung und Detektion[^BSI-PDCA], BSI OPS.1.1.5 Protokollierung[^BSI-OPS115], BSI DER.1 Detektion[^BSI-DER1]).
 3. Die Protektion **muss** durch *Virenschutz* und *Schadprogrammabwehr* nach aktuellem Stand der Technik sichergestellt werden (u.a. OPS.1.1.4 Schadprogramme[^BSI-OPS114]).

**Begründung** 

 - Kryptografische Verfahren sind ein zentrales Instrument, um die Schutzziele „Vertraulichkeit“ und „Integrität“ der verarbeiteten Informationen angemessen und wirksam sicherzustellen.
 - Zielgerichtete Handlungen gegen die Informationssicherheit lassen sich nur durch die detaillierte Analyse von Protokollierungsdaten erkennen.
 - Die Sicherstellung der Schadprogrammabwehr ist ein integraler Bestandteil der Sicherheitskonzeption im Sinne des ISM.

**Abhängigkeiten**

 - [AV-08 Sicherheit und Schutz](../2_1_Allgemeine_Vorgaben/AV-08_Sicherheit_und_Schutz.md)

**Implikationen** 

 1. Die für IT-Verfahren umgesetzten kryptographischen Verfahren sind stets unter Beachtung der Technischen Richtlinien des BSI auf dem aktuellen Stand der Technik zu halten.
 2. Die Konzeption muss turnusmäßig überprüft werden.
 3. Bereits bei der Konzeption von IT-Verfahren ist ein Protokollierungskonzept zu erstellen und im Weiteren zu berücksichtigen.
 4. Die Meldepflichten gemäß § 4 Abs. 6 BSIG i. V. m. der AVV zum BSIG sind zu beachten.
 5. Um dem nachzukommen, ist ein Prozess für ein Sicherheitsvorfallmanagement zu etablieren.
 6. Umfang und Leistung der o. g. Schutzsysteme sind an die aktuellen Bedrohungsszenarien anzupassen. Weiterhin ist dies auch in Bezug auf Clients zu berücksichtigen.


```

## AV-07_Open_Source – Entwurf `next` (2026-11-20)

```markdown
##### ID: V-9075-R03
#### AV-07 Open Source

###### Open Source **soll** als Grundprinzip priorisiert werden.

**Regeln der Nationalen Architekturrichtlinie**

 1. Open Source **soll** kontinuierlich in ihrem Einsatz ausgebaut werden.
 2. Open Source und deren Weiterentwicklung **soll** durch eine aktive Beteiligung an der Open Source Community gefördert werden.
 3. Open Source Software, die durch oder für die öffentliche Verwaltung entwickelt wird, **soll**  auf der Open CoDE Plattform[^ZenDiS-OpenCode] veröffentlicht werden.

<!---Further rules: Bitte ergänzen Sie spezifizierende Regeln hier in dem folgenden Format.

**Weitere Regeln**

x. Regel...
y. Regel...

--->
**Föderale Ergänzung**

4. Open-Source-Lösungen SOLLEN gegenüber Nicht-Open-Source-Lösungen bevorzugt werden.
5. Bei neuen Online-Diensten SOLL Open-Source-Software vorrangig vor solcher Software beschafft bzw. entwicklet werden, deren Quellcode nicht öffentlich zugänglich ist oder deren Lizenz die Verwendung, Weitergabe und Veränderung einschränkt (vgl. § 16a EGovG).

**Begründung**

 - Open Source fördert eine transparente und offene Arbeitsweise sowie eine Kultur, die Effizienzsteigerungen bewirken und eine kontinuierliche Verbesserung unterstützen.
 - Die Nutzung von Open Source sowie die öffentliche Bereitstellung tragen durch die damit geschaffene Transparenz zur Stärkung des Vertrauens in öffentliche Institutionen bei und reduzieren Abhängigkeiten von einzelnen Herstellern. Ferner ermöglicht Open Source einfachere Anpassungsmöglichkeiten.
 - Durch die Erfüllung der Vorgabe wird die Umsetzung des Beschlusses 2020/39[^ITPLR-OZG] des IT-Planungsrates hinsichtlich der Empfehlung im Servicestandard für die OZG-Umsetzung zur Veröffentlichung des Quellcodes aus der Realisierung digitaler Angebote der Verwaltung (Eigenentwicklung) umgesetzt.

**Abhängigkeiten**

 - [FV-05 Information und Daten](../2_3_Funktionale_Vorgaben/FV-05_Information_und_Daten.md)

**Implikationen**

 1. Die Vorteile, die sich aus der Nutzung von Open Source Software ergeben, sollten beim Beschaffungsprozess besonders beachtet werden.
 2. Bei beschaffter Open Source Software ist das potenziell notwendige Angebot von Servicedienstleistungen zu beachten.
 3. Die zu erwartenden Aufwände für eine aktive Beteiligung an der Open Source Community sollten bei der Planung von Entwicklungsprojekten berücksichtigt werden.
 4. Bei der Veröffentlichung von Quellcodes sollte eine angemessene Lizenzierung beachtet werden.


```

## AV-07_Open_Source – Version 1.9.0 (beschlossen)

```markdown
##### ID: V-9075-R03
#### AV-07 Open Source

###### Open Source **soll** als Grundprinzip priorisiert werden.

**Regeln der Nationalen Architekturrichtlinie**

 1. Open Source **soll** kontinuierlich in ihrem Einsatz ausgebaut werden.
 2. Open Source und deren Weiterentwicklung **soll** durch eine aktive Beteiligung an der Open Source Community gefördert werden.
 3. Open Source Software, die durch oder für die öffentliche Verwaltung entwickelt wird, **soll**  auf der Open CoDE Plattform[^ZenDiS-OpenCode] veröffentlicht werden.

<!---Further rules: Bitte ergänzen Sie spezifizierende Regeln hier in dem folgenden Format.

**Weitere Regeln**

x. Regel...
y. Regel...

--->
**Föderale Ergänzung**

4. Open Source Lösungen sind Nicht-Open Source Lösungen vorzuziehen, sofern geeignet und wirtschaftlich.

**Begründung**

 - Open Source fördert eine transparente und offene Arbeitsweise sowie eine Kultur, die Effizienzsteigerungen bewirken und eine kontinuierliche Verbesserung unterstützen. 
 - Die Nutzung von Open Source sowie die öffentliche Bereitstellung tragen durch die damit geschaffene Transparenz zur Stärkung des Vertrauens in öffentliche Institutionen bei und reduzieren Abhängigkeiten von einzelnen Herstellern. Ferner ermöglicht Open Source einfachere Anpassungsmöglichkeiten. 
 - Durch die Erfüllung der Vorgabe wird die Umsetzung des Beschlusses 2020/39[^ITPLR-OZG] des IT-Planungsrates hinsichtlich der Empfehlung im Servicestandard für die OZG-Umsetzung zur Veröffentlichung des Quellcodes aus der Realisierung digitaler Angebote der Verwaltung (Eigenentwicklung) umgesetzt.

**Abhängigkeiten**

 - [FV-05 Information und Daten](../2_3_Funktionale_Vorgaben/FV-05_Information_und_Daten.md)

**Implikationen**

 1. Die Vorteile, die sich aus der Nutzung von Open Source Software ergeben, sollten beim Beschaffungsprozess besonders beachtet werden.
 2. Bei beschaffter Open Source Software ist das potenziell notwendige Angebot von Servicedienstleistungen zu beachten.
 3. Die zu erwartenden Aufwände für eine aktive Beteiligung an der Open Source Community sollten bei der Planung von Entwicklungsprojekten berücksichtigt werden.
 4. Bei der Veröffentlichung von Quellcodes sollte eine angemessene Lizenzierung beachtet werden.


```

## AV-08_Sicherheit_und_Schutz – Entwurf `next` (2026-11-20)

```markdown
##### ID: V-9004-R05
#### AV-08 Sicherheit und Schutz

###### Informationstechnik und Digitalisierung **müssen** *sicher* gestaltet und *geschützt* werden.


**Regeln der Nationalen Architekturrichtlinie**

 1. *Informationssicherheit* **muss** gemäß geltenden Vorgaben gewährleistet werden (insbesondere BSI 200-1 ISMS[^BSI-200-1], BSI 200-2 Grundschutz[^BSI-200-2], BSI 200-3 Risikoanalyse[^BSI-200-3], BSIG [^BGBl-BSIG], BSI Info[^BSI-INFO], NATO Cyber Defence[^NATO-Cyber]).
 2. Die Anforderungen des *Geheimschutzes* **müssen** erfüllt werden. (insbesondere Sicherheitsüberprüfung[^BGBl-SUEG], personeller Geheimschutz[^BMI-SUEG-AVV], materieller Geheimschutz/ Verschlusssachen [^BMI-VSA]).
 3. Die gesetzlichen Regelungen bezüglich *Datenschutz* **müssen** beachtet werden (insbesondere DSGVO[^EU-DSGVO], BDSG[^BGBl-BDSG], SDM[^ITPLR-SDM]).

<!---Further rules: Bitte ergänzen Sie spezifizierende Regeln hier in dem folgenden Format.

**Weitere Regeln**

x. Regel...
y. Regel...

--->
**Föderale Ergänzung**

4. Die jeweils gültigen Landesdatenschutzgesetze **müssen** betrachtet werden.
5. Ein interner Prozess zum Umgang mit Responsible-Disclosure-Meldungen MUSS etabliert sein.
6. Jegliche Zugriffe mit Authentifizierungsbedarf DÜRFEN NICHT allein aufgrund technischer Merkmale wie der Quell-IP oder dem Quell-Netzbereich gewährt werden sondern MÜSSEN immer mit Hilfe krytographischer Mittel autorisiert werden (Never Trust, Always Verify).
7. Der Schutz kritischer IT-Systeme darf nicht nur durch Sicherungsmaßnahmen an Netzübergängen oder Endgeräten erfolgen (Perimetersicherheit), sondern MUSS durch tiefgreifende Sicherheitskonzepte in der IT-Sicherheitsarchitektur verankert sein (Defense-in-Depth).
8. IT-Systeme, welche personenbezogene Daten mit hohem Schutzbedarf verarbeiten (z.B. Gesundheitsdaten, diskriminierungssensible Daten oder Daten über eine große Zahl an Individuen) MÜSSEN so ausgestaltet sein, dass staatliche Eingriffe zum Nachteil der betroffenen Personen nicht möglich sind.

**Begründung**

 - Einschränkungen in Grundwerten der Informationssicherheit (Vertraulichkeit, Verfügbarkeit und Integrität), dem Datenschutz und dem Geheimschutz können ernsthafte Folgen nach sich ziehen.
 - Zu diesen zählen u. a. Betriebsrisiken, rechtliche Folgen, Vertrauensverlust gegenüber den Behörden, Autoritätsverlust und Angreifbarkeit des Staates.
 - Durch die Einhaltung der Vorgabe kann hiergegen maßgeblich vorgebeugt werden.

**Abhängigkeiten**

 - [FV-08 Schutz](../2_3_Funktionale_Vorgaben/FV-08_Schutz.md)
 - [TV-02 Schnittstellen ](../2_4_Technische_Vorgaben/TV-02_Schnittstellen.md)
 - [TV-08 Protektion](../2_4_Technische_Vorgaben/TV-08_Protektion.md)
 - [TV-10 Betrieb](../2_4_Technische_Vorgaben/TV-10_Betrieb.md)

**Implikationen**

 1. Die Klassifikation des Schutzbedarfes von Daten, Informationen und Algorithmen ist zu beachten.
 2. Die Referenzmaßnahmen des Standard-Datenschutzmodells sind nach Möglichkeit umzusetzen.
 3. Neben anderen organisatorischen Maßnahmen müssen über HTTP erreichbare Dienste über eine security.txt gemäß RFC 9116 verfügen.
 4. Die Umsetzung der Maßnahmen 6, 7 und 8 sind Grundlagen zur Realisierung einer Zero-Trust-Architektur.


```

## AV-08_Sicherheit_und_Schutz – Version 1.9.0 (beschlossen)

```markdown
##### ID: V-9004-R05
#### AV-08 Sicherheit und Schutz

###### Informationstechnik und Digitalisierung **müssen** *sicher* gestaltet und *geschützt* werden.


**Regeln der Nationalen Architekturrichtlinie**

 1. *Informationssicherheit* **muss** gemäß geltenden Vorgaben gewährleistet werden (insbesondere BSI 200-1 ISMS[^BSI-200-1], BSI 200-2 Grundschutz[^BSI-200-2], BSI 200-3 Risikoanalyse[^BSI-200-3], BSIG [^BGBl-BSIG], BSI Info[^BSI-INFO], NATO Cyber Defence[^NATO-Cyber]). 
 2. Die Anforderungen des *Geheimschutzes* **müssen** erfüllt werden. (insbesondere Sicherheitsüberprüfung[^BGBl-SUEG], personeller Geheimschutz[^BMI-SUEG-AVV], materieller Geheimschutz/ Verschlusssachen [^BMI-VSA]).
 3. Die gesetzlichen Regelungen bezüglich *Datenschutz* **müssen** beachtet werden (insbesondere DSGVO[^EU-DSGVO], BDSG[^BGBl-BDSG], SDM[^ITPLR-SDM]).

<!---Further rules: Bitte ergänzen Sie spezifizierende Regeln hier in dem folgenden Format.

**Weitere Regeln**

x. Regel...
y. Regel...

--->
**Föderale Ergänzung**

4. Die jeweils gültigen Landesdatenschutzgesetze **müssen** betrachtet werden.
  
**Begründung**

 - Einschränkungen in Grundwerten der Informationssicherheit (Vertraulichkeit, Verfügbarkeit und Integrität), dem Datenschutz und dem Geheimschutz können ernsthafte Folgen nach sich ziehen. 
 - Zu diesen zählen u. a. Betriebsrisiken, rechtliche Folgen, Vertrauensverlust gegenüber den Behörden, Autoritätsverlust und Angreifbarkeit des Staates. 
 - Durch die Einhaltung der Vorgabe kann hiergegen maßgeblich vorgebeugt werden.

**Abhängigkeiten**

 - [FV-08 Schutz](../2_3_Funktionale_Vorgaben/FV-08_Schutz.md)
 - [TV-02 Schnittstellen ](../2_4_Technische_Vorgaben/TV-02_Schnittstellen.md)
 - [TV-08 Protektion](../2_4_Technische_Vorgaben/TV-08_Protektion.md)
 - [TV-10 Betrieb](../2_4_Technische_Vorgaben/TV-10_Betrieb.md)

**Implikationen**

 1. Die Klassifikation des Schutzbedarfes von Daten, Informationen und Algorithmen ist zu beachten.
 2. Die Referenzmaßnahmen des Standard-Datenschutzmodells sind nach Möglichkeit umzusetzen.


```
