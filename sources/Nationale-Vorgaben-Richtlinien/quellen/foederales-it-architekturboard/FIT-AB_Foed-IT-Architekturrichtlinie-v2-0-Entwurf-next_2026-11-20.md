Quelle: https://gitlab.opencode.de/it-architekturrichtlinien/foederale-it-architekturrichtlinie/-/tree/next/dokument (Branch `next`, Commit c9338614 vom 20.11.2026; Merge-Request !24 „Version 2.0.0 (`next`)“, offen)
Abgerufen: 2026-12-11
ENTWURF der Fortschreibung (Version 2.0.0) der Föderalen IT-Architekturrichtlinie, nicht beschlossen. Geltende Fassung ist v1.9.0 (siehe `FIT-AB_Foederale-IT-Architekturrichtlinie-v1-9-0_2025-02-28.pdf`). Zusammengeführt aus den Markdown-Dateien des Branches, je Datei ein Abschnitt, Inhalt unverändert.

---


<!-- ===== Datei: dokument/1_Einfuehrung/1_2_Geltungsbereich/1_2_Geltungsbereich.md ===== -->

## Geltungsbereich

Die Föderale IT-Architekturrichtlinie ist bei Planung, Errichtung und Betrieb der informationstechnischen Systeme anzuwenden, die für das Zusammenwirken von Bund und Ländern für ihre Aufgabenerfüllung benötigt werden.

Sie erlangt Verbindlichkeit durch den [IT-Planungsrats-Beschluss B-2025/17-IT](https://www.it-planungsrat.de/beschluss/beschluss-2025-17) und zusätzlich über die [Verordnung über Standards für den Onlinezugang zu Verwaltungsleistungen](https://www.gesetze-im-internet.de/ozsv/BJNR0DD0A0025.html) (OZG-Standardverordnung, OZSV) auf Grundlage von [§ 6 Absatz 1 OZG](https://www.gesetze-im-internet.de/ozg/__6.html) Verbindlichkeit für informationstechnische Systeme, die für den übergreifenden informationstechnischen Zugang zu den Verwaltungsleistungen von Bund und Ländern genutzt werden.

<!-- ===== Datei: dokument/2_Architekturvorgaben/2_1_Allgemeine_Vorgaben/AV-01_Konformitaet.md ===== -->

##### ID: V-9001-R04
#### AV-01 Konformität

###### Informationstechnik und Digitalisierung **müssen** *konform* zu den Architekturvorgaben und rechtlichen Rahmenbedingungen gestaltet sein.

**Regeln der Nationalen Architekturrichtlinie**

 1. Die Konformität **muss** im festgelegten *Geltungsbereich* sichergestellt werden (siehe Abschnitt Geltungsbereich).
 2. Die Konformität **muss** gemäß dem *Verbindlichkeitsgrad* sichergestellt werden (siehe Abschnitt Verbindlichkeit).
 3. Die Konformität **muss** entsprechend den *Nutzungsgrundsätzen* sichergestellt werden (siehe Abschnitt Umgang).
 4. Die Konformität **muss** durch die Einhaltung der *Rechtsgrundlagen* sichergestellt werden.

**Begründung**

 - Die Architekturvorgaben können ihre Wirkung nur dann umfassend entfalten, wenn sie eingehalten und bei allen relevanten Entscheidungen der IT-Weiterentwicklung und IT-Neubeschaffung zugrunde gelegt werden.
 - Die öffentliche Verwaltung ist in ihrer Gesamtheit verpflichtet, jederzeit alle geltenden Gesetze und Verwaltungsvorschriften umzusetzen und zu befolgen.

**Abhängigkeiten**

 - Keine

**Implikationen**

 1. Bei Umsetzungsvorhaben wird frühzeitig die Konformität mit und die Wirksamkeit von Architekturvorgaben beachtet.
 2. Zur Umsetzung der Architekturvorgaben sind adäquate Aus- und Weiterbildungsmöglichkeiten im Rahmen eines Architekturmanagements sicherzustellen.
 3. Das Zusammenspiel zwischen der IT-Governance und den Vorgaben der Architekturrichtlinie ist zu beachten.
 4. Es ist notwendig, dass die mit der Umsetzung der Richtlinien betrauten Mitarbeitenden die für ihren Tätigkeitsbereich relevanten Gesetze, Verwaltungsvorschriften und Richtlinien sowie die verfolgten Ziele kennen und anwenden.
 5. Aktive Steuerung der Kommunikationsflüsse zwischen der Gesetzgebung und den IT-Bereichen der Behörden sowie von Architekturentscheidungen im Rahmen eines Architekturmanagements ist anzustreben.


<!---DirectiveTextEnd--->


<!---Self Assessment: This section is reserved for questions for the self assessment. The content of this block will not be displayed in the PDF.

###### Gestalten Sie Ihre Informationstechnik und Digitalisierung konform? [Konformität] ######
 1. Stellen Sie die Konformität für Ihren festgelegten Geltungsbereich sicher? [Geltungsbereich]
     1. Haben Sie einen Geltungsbereich festgelegt? []
     2. Stellen Sie die Bekanntheit der Architekturvorgaben im Geltungsbereich sicher? []
     3. Haben Sie Mechanismen zur Sicherstellung der Einhaltung der Architekturvorgaben im Geltungsbereich? [Wirksamkeit]
 2. Stellen Sie die Konformität gemäß den Verbindlichkeiten sicher? [Verbindlichkeit]
     1. Sind Architekturentscheidungen und deren Abweichungen dokumentiert? [Architektur, Entscheidung, Architekturentscheidung, Abweichung, Ausnahme]
     2. Sind bei Soll-Vorgaben die begründeten Abweichungen dokumentiert? []
     3. Werden bei Kann-Vorgaben die Optionen kommuniziert? []
 3. Stellen Sie die Konformität (bei konkurrierenden Architekturvorgaben) entsprehend den Nutzungsgrundsätzen sicher? [Konkurrenz, Nutzungsgrundsatz, Vorgabe, Architekturvorgabe]
     1. Haben Sie die für den Prüfgegenstand relevanten Architekturvorgaben selektiert? [Prüfgegenstand, Selektion]
     2. Haben Sie die Abhängigkeiten der selektierten Architekturvorgaben beachtet? [Abhängigkeit, Selektion]
     3. Haben Sie konkurrierende Architekturvorgaben systematisch aufeinander abgestimmt (z.B. über satisfizierte Nutzwertanalyse)? [Konkurrenz]
     4. Pflegen Sie kontinuierlich die Architekturvorgaben? [Kontinuität]
 4. Stellen Sie die Konformität durch Einhaltung der Rechtsgrundlagen sicher? [Recht]
     1. Haben Sie eine Übersicht über alle relevanten Rechtsgrundlagen? []
     2. Werden die betroffenen Gesetze vollständig eingehalten? [Gesetz]
     3. Werden die betroffenen Verordnungen vollständig eingehalten? [Verordnung]
     4. Werden die betroffenen Richtlinien und Rechtssetzungsakte vollständig eingehalten? [Richtlinie, Rechtssetzungsakt]
     5. Werden die betroffenen Verwaltungsvorschritften vollständig eingehalten? [Verwaltungsvorschrift]
     6. Werden die betroffenen Beschlüsse vollständig eingehalten? [Beschluss]

--->


<!---Controlling: This section is reserved for key figures and dashboard issues. The content of this block will not be displayed in the PDF.

Kennzahlen für Controlling, konkrete Erhebung muss an anderer Stelle erfolgen

--->


<!---Tags: This section is reserved for tags of the directive. The content of this block will not be displayed in the PDF.

 - xy1
 - xy2
 - ... 

--->


<!---Issues: This section is reserved for open issues and remarks of the authors. The content of this block will not be displayed in the PDF.

--->

<!-- ===== Datei: dokument/2_Architekturvorgaben/2_1_Allgemeine_Vorgaben/AV-02_Interoperabilitaet.md ===== -->

##### ID: V-9003-R04
#### AV-02 Interoperabilität

###### Informationstechnik und Digitalisierung **sollen** *interoperabel* gestaltet sein.

**Regeln der Nationalen Architekturrichtlinie**

 1. Die Interoperabilität **soll** durch offene *Standards* und *Profile* sichergestellt werden (u.a. XML, XÖV, ADatP-34[^NATO-ADatP34]).
 2. Die Interoperabilität **soll** in den *Dimensionen* Governance, Recht, Organisation, Semantik und Technik sichergestellt werden (EIF[^KOM-EIF]).
 3. Die Interoperabilität **soll** durch etablierte organisatorische *Methoden*, *Vorgehensmodelle*, *Austauschformate* und *Fähigkeiten* umgesetzt werden (beispielsweise NAF™[^NATO-NAF], V-Modell® XT[^Weit-VMXT], Scrum[^Scrum-Web], SAFe®[^ScaledAgile-SAFe], TOGAF®[^OpenGroup-TOGAF], ITIL©[^ITSMF-ITIL], COBIT®[^ISACA-COBIT], PRINCE2, PMSquare).
 4. Die Interoperabilität **soll** auf Basis von *Referenzarchitekturen* umgesetzt werden.
 5. Die Interoperabilität **soll** hinsichtlich der *Kompatibilität* von *Betriebsumgebungen* und *Plattformen* sichergestellt werden.

<!---Further rules: Bitte ergänzen Sie spezifizierende Regeln hier in dem folgenden Format.

**Weitere Regeln**

x. Regel...
y. Regel...

--->
**Föderale Ergänzung**

 6.	Bestehende Marktstandards SOLLEN verwendet werden.
 7. Standards und Standardisierungsprozesse MÜSSEN den Kriterien der Free Software Foundation Europe[^FSFEOffeneStandards] entsprechen.

<!-- TODO:
semantische Interoperabilität, Planbarkeit, Verlässlichkeit, Verbindlichkeit, Finanzierung; Steuerung durch die öffentliche Verwaltung; Beteiligung aller relevanten Stakeholder; Offenheit der Standards im Sinne der Free Software Foundation Europe; Praxisorientierung; regelmäßige Weiterentwicklung (Änderungsmanagement – nicht nur bei Änderungen der Rechtsgrundlagen, sondern auch aufgrund von Feedback aus der Praxis); hoher Detaillierungsgrad, hohe Qualität, technische Robustheit; nachgewiesener Reifegrad der Methodik / des Rahmenwerks sowie die angemessene Berücksichtigung der Vorgaben und Angebote der EU sicherstellen.
-->

**Begründung**

 - Standardisierung fördert den medienbruchfreien Austausch von Informationen und Daten sowie die Kompatibilität von IT-Komponenten und IT-Lösungen und ermöglicht damit eine echte Ende-zu-Ende-Digitalisierung.
 - Dies stellt u. a. die Interoperabilität und Wiederverwendbarkeit der IT-Komponenten und IT-Lösungen sicher.
 - Des Weiteren wird eine höhere Bündelungsfähigkeit unterstützt.
 - In Bezug auf Methoden und Konzepte erlaubt die Standardisierung eine bessere behördenübergreifende Zusammenarbeit und gemeinsame Abstimmung.
 - Die Orientierung an Referenzarchitekturen, insbesondere Domänen und Softwarearchitekturen, im Rahmen der Erstellung und Änderung der Landschaft an IT-Lösungen und damit die Anlehnung an Branchenstandards sowie gemeinschaftlich erhobener fachlicher und technischer Anforderungen, fördert die Wirtschaftlichkeit und Wartbarkeit der IT-Lösungen durch Wiederverwendung interner oder externer praxiserprobter Lösungsansätze.
 - Die Interoperabilität fördert die Möglichkeit des Datenaustauschs von unterschiedlichen IT-Lösungen und damit ein ressort- und verwaltungsebenenübergreifendes medienbruchfreies Arbeiten. Die Interoperabilität ermöglicht zudem eine einfache Integration von IT-Lösungen in unterschiedliche Betriebsumgebungen und unterstützt die Kommunikationswege über alle Verwaltungsebenen (EU/ Bund/ Länder/ Kommunen) sowohl vertikal als auch horizontal und leistet einen Beitrag für die durchgängige Digitalisierung der öffentlichen Verwaltung.
 - Die Interoperabilität ermöglicht den Wettbewerb und damit den Austausch von IT-Lösungen durch alternative Produkte.

**Abhängigkeiten**

 - [GV-04 Planung](../2_2_Geschaeftliche_Vorgaben/GV-04_Planung.md)
 - [GV-05 Prozessmanagement](../2_2_Geschaeftliche_Vorgaben/GV-05_Prozessmanagement.md)
 - [TV-02 Schnittstellen](../2_4_Technische_Vorgaben/TV-02_Schnittstellen.md)
 - [TV-10 Betrieb](../2_4_Technische_Vorgaben/TV-10_Betrieb.md)

**Implikationen**

 1. Im Zuge der (Weiter-)Entwicklung, Beschlussfassung und Umsetzung von Standardisierungen sind Standards und einheitliche Methoden zu berücksichtigen.
 2. Die Schaffung notwendiger Prozesse und Strukturen, die für eine funktionsfähige Steuerung der ressortübergreifenden Strategien benötigt werden, sollte berücksichtigt werden.
 3. Bei der Implementierung einer Architektur auf Basis von Referenzarchitekturen ist die Notwendigkeit der Anpassung auf behördenspezifische Bedarfe zu berücksichtigen.
 4. Die Fortschreibung einer Referenzarchitektur ist stets einer behördenspezifischen Architektur zur Bedarfsabdeckung vorzuziehen.
 5. Die Abstimmung notwendiger Regelungen vor der Bereitstellung von IT-Lösungen ist zu beachten.
 6. Die Interoperabilität von IT-Lösungen sollte sowohl bei Neu- als auch bei Weiterentwicklungen beachtet werden.
 7. Ein übergreifendes Schnittstellenmanagement sollte bereits in der Entwicklungsphase entsprechender Dienste beachtet werden.


<!---DirectiveTextEnd--->


[^ISACA-COBIT]: ISACA, COBIT Framework, 2019, verfügbar unter [https://www.isaca.org/credentialing/cobit](https://www.isaca.org/credentialing/cobit), zuletzt abgerufen am 23. Mai 2022.

[^ITSMF-ITIL]: IT-Service Management Forum, Arbeitskreis Publikation ITIL Version 3 Translation Project, 2016, verfügbar unter [https://web.archive.org/web/20160430161729/https://www.itsmf.de/fileadmin/dokumente/AK_Publikationen/20070831_ITIL_V3_Glossary_Germany.pdf](https://web.archive.org/web/20160430161729/https://www.itsmf.de/fileadmin/dokumente/AK_Publikationen/20070831_ITIL_V3_Glossary_Germany.pdf), zuletzt abgerufen am 23. Mai 2022.

[^KOM-EIF]: Europäische Kommission, Mitteilung der Kommission - Europäischer Interoperabilitätsrahmen – Umsetzungsstrategie (COM/2017/0134 final), 2017, verfügbar unter [https://eur-lex.europa.eu/legal-content/DE/TXT/?uri=CELEX:52017DC0134&qid=1710430918493](https://eur-lex.europa.eu/legal-content/DE/TXT/?uri=CELEX:52017DC0134&qid=1710430918493), zuletzt abgerufen am 14. März 2024.

[^NATO-ADatP34]: NATO, NATO Interoperability Standards and Profiles, 2023, verfügbar unter [https://nhqc3s.hq.nato.int/apps/architecture/nisp/pdf/NISP-Vol1-v15-release.pdf](https://nhqc3s.hq.nato.int/apps/architecture/nisp/pdf/NISP-Vol1-v15-release.pdf), zuletzt abgerufen am 19. August 2024.

[^NATO-NAF]: NATO, NATO Architecture Framework, 2022, verfügbar unter [https://www.nato.int/cps/en/natohq/topics_157575.htm](https://www.nato.int/cps/en/natohq/topics_157575.htm), zuletzt abgerufen am 19. August 2024.

[^OpenGroup-TOGAF]: The Open Group, The TOGAF Standard Version 9-2, 2022, verfügbar unter [https://publications.opengroup.org/c182?_ga=2.209896722.686744425.1649171558-784988137.1649171558](https://publications.opengroup.org/c182?_ga=2.209896722.686744425.1649171558-784988137.1649171558), zuletzt abgerufen am 23. Mai 2022.

[^ScaledAgile-SAFe]: Scaled Agile Inc, SAFe - Scaled Agile Framework for Lean Enterprises, 2022, verfügbar unter [https://www.scaledagileframework.com/](https://www.scaledagileframework.com/), zuletzt abgerufen am 23. Mai 2022.

[^Scrum-Web]: Scrum org, Scrum Webseite, 2022, verfügbar unter [https://www.scrum.org/](https://www.scrum.org/), zuletzt abgerufen am 23. Mai 2022.

[^Weit-VMXT]: Verein zur Weiterentwicklung des V-Modell XT  eV (Weit eV), V-Modell XT - Version 2.4, 2024, verfügbar unter [https://www.cio.bund.de/Webs/CIO/DE/digitaler-wandel/Achitekturen_und_Standards/V_modell_xt/v_modell_xt-node.html](https://www.cio.bund.de/Webs/CIO/DE/digitaler-wandel/Achitekturen_und_Standards/V_modell_xt/v_modell_xt-node.html), zuletzt abgerufen am 11. Januar 2024.

[^FSFEOffeneStandards]: Offene Standards, Free Software Foundation Europe, verfügbar unter https://fsfe.org/freesoftware/standards/def.de.html, zuletzt abgerufen am 16. September 2026.

<!---Self Assessment: This section is reserved for questions for the self assessment. The content of this block will not be displayed in the PDF.

###### Gestalten Sie Ihre Informationstechnik und Digitalisierung interoperabel? [Interoperabilität] ######
 1. Stellen Sie die Interoperabilität durch offene Standards und Profile sicher? [Offenheit, Standard, Profil]
     1. Haben Sie einen Überblick zu den bei Ihnen verwendeten Standards und Profilen? []
     2. Leben Sie aktiv die dauerhafte Betreuung und Weiterentwicklung von Standards und Profilen? [Kontinuität, Betreuung, Weiterentwicklung]
     3. Nutzen Sie offene Standards und Profile (z.B. XÖV, NISP ADatP-34 STANAG 552420)? []
     4. Nutzen Sie Standards und Profile von Standardisierungsorganisationen (z.B. ISO, CEN, DIN, ITU, ETSI, W3C, IETF, IEEE, OASIS, OMG, OpenGroup)? [Standardisierungsorganisation]
     5. Bringen Sie Inhalte in Standardisierungsorganisationen ein? [Standardisierungsorganisation]
 2. Stellen Sie die Interoperabilität in den Dimensionen Governance, Recht, Organisation, Semantik und Technik sicher? [Governance, Recht, Organisation, Semantik, Technik]
     1. Governance: Leben Sie aktiv eine Governance für die dauerhafte Betreuung und Weiterentwicklung von Interoperabilität (insb. EIF Empfehlung Nr. 20 und 25)? [Kontinuität, Betreuung, Weiterentwicklung]
     2. Governance: Leben Sie aktiv eine Governance für die dauerhafte Betreuung und Weiterentwicklung von Normen und Spezifikationen (insb. EIF Empfehlung Nr. 21 bis 24)? [Kontinuität, Betreuung, Weiterentwicklung, Norm, Spezifikation]
     3. Recht: Führen Sie Interoperabilitäts-Checks (Interoperabilitätshürden und Kohärenz im Recht) durch (insb. EIF Empfehlung Nr. 27)? [Check, Hürde, Kohärenz]
     4. Recht: Führen Sie Digital-Checks (Umsetzbarkeit des Rechts im digitalen Raum) durch (insb. EIF Empfehlung Nr. 27)? [Check, Umsetzbarkeit]
     5. Organisation: Haben Sie Geschäftsprozesse und Verantwortlichkeiten modelliert (insb. EIF Empfehlung Nr. 28)? [Prozess, Verantwortung, Modellierung, Modell]
     6. Organisation: Haben Sie die Beziehungen der Prozessteilnehmenden verbindlich festgelegt (insb. EIF Empfehlung Nr. 26 und 29)? [Beziehung, Prozess, Stakeholder]
     7. Semantik: Haben Sie ein Informationsmanagementsystem (semantischer Rahmen und Verständnis) etabliert (insb. EIF Empfehlung Nr. 31)? [Informationsmanagement, Verständnis]
     8. Semantik: Haben Sie Metadaten und Datenstandards für den Datenaustausch festgelegt (insb. EIF Empfehlung Nr. 30 und 32)? [Metadaten, Daten, Datenaustausch]
     9. Technik: Verwenden Sie prioritär verfügbare offene Spezifikation für den technischen Datenaustausch (insb. EIF Empfehlung Nr. 33)? [Offenheit, Spezifikation, Datenaustausch]
 3. Setzen Sie etablierte organisatorische Methoden, Vorgehensmodelle, Austauschformate und Fähigkeiten um? [Organisation, Methode, Vorgehensmodell, Austauschformat, Fähigkeit]
     1. Setzen Sie EAM-Rahmenwerke ein (insb. TOGAF, SAFe, NAF)? [Architektur, Unternehmensarchitektur]
     2. Setzen Sie ITSM-Rahmenwerke ein (insb. ITIL, COBIT)? [Service Management]
     3. Setzen Sie lineare/ sequentielle PM-Rahmenwerke ein (insb. V-Modell XT, V-Modell XT Bund)? [Projekt, Projektmanagement]
     4. Setzen Sie agile/ evolutionäre PM-Rahmenwerke ein (insb. Scrum, Kanban, XP, RUP)? [Projekt, Projektmanagement, Agilität]
     5. Setzen Sie standardisierte und schematisierte Daten- und Informationsaustauschformate ein (insb. XÖV)? [Daten, Schema, Austauschformat]
     6. Haben Sie etablierte Fähigkeiten zu Interoperabilität?  [Fähigkeit]
 4. Setzen Sie Die Interoperabilität auf Basis von Referenzarchitekturen um? [Architektur, Referenzarchitektur, Landkarte]
     1. Nutzen Sie Referenzarchitekturen oder Landkarten für Ihr Business-IT-Alignment (EAM-Gesamtarchitektur)? [Business-IT-Alignment]
     2. Nutzen Sie Referenzarchitekturen oder Landkarten für Ihre methodische und fachliche Abstimmung (Business Architektur)? [Geschäftsarchitektur]
     3. Nutzen Sie Referenzarchitekturen oder Landkarten für Ihre Anwendungslandschaft und funktionalen Schnittstellen (Funktionale Architektur)? []
     4. Nutzen Sie Referenzarchitekturen oder Landkarten für Ihre Infrastruktur, Betriebsumgebungen und technischen Schnittstellen (Technische Architektur)? []
     5. Nutzen Sie Referenzarchitekturen oder Landkarten für Ihre Migration und Transformation (Migrationsarchitekturen)? [Migrationsarchitektur]
     6. Nutzen Sie Referenzarchitekturen oder Landkarten für spezifische Teilaspekte der Interoperabilität (z.B. IT-Sicherheit, Notfallmanagement)? [Sicherheit, Notfallmanagement]
 5. Stellen Sie Interoperabilität hinsichtlich Kompatibilität (Passfähigkeit) der Betriebsumgebungen und Plattformen sicher? [Kompatibilität, Betriebsumgebung, Plattform]
     1. Sind Ihre Betriebsumgebungen und Plattformen umfänglich auf Kompatibilität ausgerichtet? []
     2. Ist bei Änderungen in den Betriebsumgebungen und Plattformen die Interoperabilität ohne größeren rechtlichen Aufwand gesichert? [Recht]
     3. Ist bei Änderungen in den Betriebsumgebungen und Plattformen die Interoperabilität ohne größeren organisatorischen Aufwand gesichert? [Organisation]
     4. Ist bei Änderungen in den Betriebsumgebungen und Plattformen die Interoperabilität ohne größeren semantischen Aufwand gesichert? [Semantik]
     5. Ist bei Änderungen in den Betriebsumgebungen und Plattformen die Interoperabilität ohne größeren technischen Aufwand gesichert? [Technik]

--->


<!---Controlling: This section is reserved for key figures and dashboard issues. The content of this block will not be displayed in the PDF.

Kennzahlen für Controlling, konkrete Erhebung muss an anderer Stelle erfolgen

--->


<!---Tags: This section is reserved for tags of the directive. The content of this block will not be displayed in the PDF.

 - xy1
 - xy2
 - ...

--->


<!---Issues: This section is reserved for open issues and remarks of the authors. The content of this block will not be displayed in the PDF.

--->

<!-- ===== Datei: dokument/2_Architekturvorgaben/2_1_Allgemeine_Vorgaben/AV-03_Nachhaltigkeit.md ===== -->

##### ID: V-9012-R04
#### AV-03 Nachhaltigkeit

###### Informationstechnik und Digitalisierung **sollen** über den gesamten Lebenszyklus *nachhaltig* gestaltet sein.

**Regeln der Nationalen Architekturrichtlinie**

 1. Die Nachhaltigkeit **soll** *ökologisch* und *sozial* umgesetzt werden (u.a. IT-Beschaffungsstrategie[^KoITB-BeschS]).
 2. Die Nachhaltigkeit **soll** anhand von Kriterien aus *Zertifikaten* und *Labeln* umgesetzt werden (beispielsweise Blauer Engel[^RAL-BlauerEngel], u.a. Europäisches Umweltzeichen[^RAL-Ecolabel], Energy Label[^KOM-Eco]).
 3. Die Nachhaltigkeit **soll** durch *Optimierung* von *Energieverbrauch* und *Ressourcenverbrauch* umgesetzt werden (Green IT [^ITPLR-GreenIT]).
 4. Die Nachhaltigkeit **soll** durch *Verwertung* nach Nutzungsende (Recycling, Reuse) sichergestellt werden (ElektroG [^BGBl-ElektroG]).
 5. Die Nachhaltigkeit **soll** *Wiederverwendbarkeit* berücksichtigen.

<!---Further rules: Bitte ergänzen Sie spezifizierende Regeln hier in dem folgenden Format.

**Weitere Regeln**

x. Regel...
y. Regel...

--->
**Föderale Ergänzung**

 6. Bei der Neu- und Weiterentwicklung von IT-Lösungen und -Diensten soll die Wiederverwendung von Komponenten/Modulen anderer IT-Lösungen und Dienste geprüft werden.
 7.	Die Anforderungen des “Blauen Engels” für einen energieeffizienten Rechenzentrumsbetrieb sind in den Rechenzentren der öffentlichen Verwaltung einzuhalten


**Begründung**

 - Mit der Beschaffung von umweltverträglicher IT und ressourceneffizienter Software werden die Regelungen der „Allgemeinen Verwaltungsvorschrift zur Beschaffung energieeffizienter Leistungen (AVV-EnEff[^BA-AVV-EnEff])“ eingehalten.
 - Die Einhaltung der Verpflichtungen aus dem Maßnahmenprogramm Nachhaltigkeit – Weiterentwicklung 2021[^BReg-MPN] der Bundesregierung, aus dem Klimaschutzprogramm 2030 und dem Deutschen Ressourceneffizienzprogramm III werden gefördert.
 - Durch eine fachgerechte Entsorgung sowie einer Zuführung von technischen Geräten zum Reuse-Markt und der daraus entstehenden Nachnutzung von Rohstoffen, kann der fortschreitenden Ressourcenknappheit entgegengewirkt sowie die Umweltbelastung reduziert werden.
 - Die Wiederverwendung von IT-Komponenten und IT-Lösungen vermeidet unnötige Redundanzen und konzeptionell unterschiedliche Ausgestaltungen derselben Problemstellung und trägt damit wesentlich zur Aufwands- und Kostenreduzierung für die  Entwicklung, die Wartung und den Betrieb bei.
 - Durch die Umsetzung der Vorgabe wird die im Rahmen der OZG-Umsetzung geforderte Wiederverwendung und Nachnutzung als Servicestandard gefördert.[^BMI-OZG-P14]

**Abhängigkeiten**

 - Keine

**Implikationen**

 1. Die Anschaffungskosten für Hardware können im Zusammenhang mit dieser Richtlinie steigen, da umweltfreundliche Geräte häufig preisintensiver sind.
 2. Die ergänzenden Hilfestellungen des Umweltbundesamts sowie der Kompetenzstelle nachhaltige Beschaffung (KNB) sollten berücksichtigt werden.
 3. Es sollte die Möglichkeit des (dynamischen) Up-/ Down-Sizing, um bedarfsgerechte Hardwarenutzung zu fördern, beachtet werden.
 4. Bei der Verwertung von IT-Komponenten mit Datenspeichersystemen bei weiter bestehender Funktionsfähigkeit sollten die Regelungen des BSI für die Löschung und Vernichtung von Informationen unter CON.6[^BSI-ITG] berücksichtigt werden.
 5. Es sollten spezifische Maßgaben hinsichtlich des Designs von logischen Teilblöcken zur Optimierung der Wiederverwendbarkeit berücksichtigt werden.
 6. Die Wiederverwendung und Wiederverwendbarkeit von IT-Komponenten sollte bei Neu- und Weiterentwicklungen im Rahmen übergreifender Architekturgremien beachtet werden.


<!---DirectiveTextEnd--->


[^BA-AVV-EnEff]: Bundesanzeiger - Bundesministerium der Justiz, Allgemeine Verwaltungsvorschrift zur Beschaffung energieeffizienter Leistungen (AVV-EnEff) vom 18. Mai 2020, 2020, verfügbar unter [https://www.bmwk.de/Redaktion/DE/Downloads/A/avv-eneff.pdf?__blob=publicationFile&v=8](https://www.bmwk.de/Redaktion/DE/Downloads/A/avv-eneff.pdf?__blob=publicationFile&v=8), zuletzt abgerufen am 14. März 2024.

[^BGBl-ElektroG]: Bundesgesetzblatt - Bundesministerium der Justiz, Elektro- und Elektronikgerätegesetz vom 20. Oktober 2015 (BGBl. I S. 1739) zuletzt geändert durch Artikel 1 des Gesetzes vom 8. Dezember 2022 (BGBl. I S. 2240), 2022, verfügbar unter [https://www.gesetze-im-internet.de/elektrog_2015/](https://www.gesetze-im-internet.de/elektrog_2015/), zuletzt abgerufen am 14. März 2024.

[^BReg-MPN]: Die Bundesregierung, Maßnahmenprogramm Nachhaltigkeit der Bundesregierung, 2021, verfügbar unter [https://www.bundesregierung.de/breg-de/themen/massnahmenprogramm-nachhaltigkeit-der-bundesregierung-427896](https://www.bundesregierung.de/breg-de/themen/massnahmenprogramm-nachhaltigkeit-der-bundesregierung-427896), zuletzt abgerufen am 14. März 2024.

[^BSI-ITG]: Bundesamt für Sicherheit in der Informationstechnik, IT-Grundschutz-Kompendium – Werkzeug für Informationssicherheit, 2023, verfügbar unter [https://www.bsi.bund.de/DE/Themen/Unternehmen-und-Organisationen/Standards-und-Zertifizierung/IT-Grundschutz/IT-Grundschutz-Kompendium/it-grundschutz-kompendium_node.html](https://www.bsi.bund.de/DE/Themen/Unternehmen-und-Organisationen/Standards-und-Zertifizierung/IT-Grundschutz/IT-Grundschutz-Kompendium/it-grundschutz-kompendium_node.html), zuletzt abgerufen am 14. März 2024.

[^ITPLR-GreenIT]: IT-Planungsrat, Beschluss Nr. 2021/11 vom 17. März 2021 - KG Green IT, 2021, verfügbar unter [https://www.it-planungsrat.de/beschluss/beschluss-2021-11](https://www.it-planungsrat.de/beschluss/beschluss-2021-11), zuletzt abgerufen am 14. März 2024.

[^KoITB-BeschS]: Konferenz der IT-Beauftragten der Ressorts, IT-Beschaffungsstrategie für die zentralen IT-Beschaffungsstellen, 2018, verfügbar unter [https://www.cio.bund.de/SharedDocs/downloads/Webs/CIO/DE/it-rat/beschluesse/beschluss_2018_02.pdf?__blob=publicationFile&v=1](https://www.cio.bund.de/SharedDocs/downloads/Webs/CIO/DE/it-rat/beschluesse/beschluss_2018_02.pdf?__blob=publicationFile&v=1), zuletzt abgerufen am 09. Januar 2024.

[^KOM-Eco]: Europäische Kommission, Energielabel und Ökodesign, 2024, verfügabr unter [https://ec.europa.eu/info/energy-climate-change-environment/standards-tools-and-labels/products-labelling-rules-and-requirements/energy-label-and-ecodesign/about_de](https://ec.europa.eu/info/energy-climate-change-environment/standards-tools-and-labels/products-labelling-rules-and-requirements/energy-label-and-ecodesign/about_de), zuletzt abgerufen am 19. August 2024.

[^RAL-BlauerEngel]: RAL gemeinnützige GmbH, Blauer Engel - Energieeffizienter Rechenzentrumsbetrieb (DE-ZU 161), 2024, verfügbar unter [https://www.blauer-engel.de/de/produktwelt/rechenzentren](https://www.blauer-engel.de/de/produktwelt/rechenzentren), zuletzt abgerufen am 19. August 2024.

[^RAL-Ecolabel]: RAL gemeinnützige GmbH, Über das EU Ecolabel, 2024, verfügbar unter [https://eu-ecolabel.de/eu-ecolabel-das-umweltzeichen-ihres-vertrauens/ueber-das-eu-ecolabel](https://eu-ecolabel.de/eu-ecolabel-das-umweltzeichen-ihres-vertrauens/ueber-das-eu-ecolabel), zuletzt abgerufen am 19. August 2024.

[^BMI-OZG-P14]: Bundesministerium des Innern, Onlinezugangsgesetz - Prinzip 14: Wiederverwendung und Nachnutzung, 2024, verfügbar unter [https://www.digitale-verwaltung.de/Webs/DV/DE/onlinezugangsgesetz/servicestandard/prinzip-14/prinzip-14-node.html](https://www.digitale-verwaltung.de/Webs/DV/DE/onlinezugangsgesetz/servicestandard/prinzip-14/prinzip-14-node.html), zuletzt abgerufen am 14. März 2024.


<!---Self Assessment: This section is reserved for questions for the self assessment. The content of this block will not be displayed in the PDF.

###### Gestalten Sie Ihre Informationstechnik und Digitalisierung nachhaltig? [Nachhaltigkeit] ######
 1. Setzen Sie die Nachhaltigkeit ökonomisch, ökologisch und sozial um? [Ökonomie, Ökologie, Soziales]
     1. Haben Sie Nachhaltigkeit in Ihrer Corporate Social Responsibility verankert? [Corporate Social Responsibility]
     2. Haben Sie die Nachhaltigkeitsziele der Agenda 2030 bewertet (sustainable development goals)? [Nachhaltigkeitsziele]
     3. Haben Sie die Nachhaltigkeitsziele der IT-Beschaffungsstrategie bewertet? [Beschaffung]
     4. Ökonomisch: Stellen Sie dauerhaft Wirtschaftlichkeit und Wachstum sicher? [Wirtschaftlichkeit, Wachstum, Kontinuität]
     5. Ökonimisch: Haben Sie ein langfristiges Geschäfts-, Finanzierungs- und Liquiditätsmodell? [Geschäftsmodell, Finanzierungsmodell, Liquiditätsmodell]
     6. Ökologisch: Stellen Sie dauerhaft den Schutz der Umwelt sicher? [Umwelt, Umweltschutz]
     7. Ökologisch: Stellen Sie dauerhaft den Schutz des Klimas sicher?? [Klima, Klimaschutz]
     8. Sozial: Stellen Sie angemessene Arbeitsbedingungen sicher? [Arbeitsbedingung]
     9. Sozial: Beteiligen Sie die Vertretungen und Beauftragten für die Interessen der Mitarbeitenden (z.B. Personalrat, Gleichstellungsbeauftragte)? [Beauftragte, Interessensvertretung]
 2. Setzen Sie die Nachhaltigkeit anhand von Zertifikaten und Labeln (z.B. Blauer Engel, EU Ecolabel, Energy Label) um? [Zertifikat, Label]
     1. Haben Sie Zertifikate und Label? []
     2. Haben Sie eine positive Zertfikatebilanz (mehr Bereitstellung als Zukauf)? [Zertifikatebilanz]
     3. Verzichten Sie auf den Einsatz von schädlichen Ressourcen? [Ressource]
 3. Setzen Sie die Nachhaltigkeit durch Optimierung von Energieverbrauch und Ressourcenverbrauch (inklusive Wasser, Energie und Fläche) um? [Energie, Energieverbrauch, Ressource, Ressourcenverbrauch]
     1. Setzen Sie nachwachsende/ erneuerbare Ressourcen ein? []
     2. Minimieren Sie den Einsatz von Ressourcen? []
     3. Optimieren Sie Ihren Verbrauch von Ressourcen über den Lebenszyklus bei möglichst optimaler Auslastung? [Lebenszyklus, Auslastung]
     4. Minimieren Sie den Aufwand für Transport (z.B. Logistik, Vor-Ort-Termine)? [Transport, Logistik]
     5. Optimieren Sie den Fussabdruck des Ressourcenverbrauchs bei Nutzung der Produkte durch Anwendende? [Fussabdruck, Nutzung, Produkt]
     6. Leisten Sie einen Ausgleich für den Ressourcenverbrauch und negative Auswirkungen?  [Ausgleich]
 4. Stellen Sie die Nachhaltigkeit durch Verwertung nach Nutzungsende sicher? [Verwertung, Nutzungsende, Betriebsmittel, Hilfsmittel]
     1. Minimieren Sie Abfall und Einsatz von Betriebs- und Hilfsmitteln? [Abfall]
     2. Recyceln Sie Abfall und verbrauchte Betriebs- und Hilfsmittel? [Abfall]
     3. Wiederverwenden Sie konsequent Betriebs- und Hilfsmittel bis zum Nutzungsende? []
     4. Verwerten Sie Betriebs- und Hilfsmittel nach Nutzungsende? []

--->


<!---Controlling: This section is reserved for key figures and dashboard issues. The content of this block will not be displayed in the PDF.

Kennzahlen für Controlling, konkrete Erhebung muss an anderer Stelle erfolgen

--->


<!---Tags: This section is reserved for tags of the directive. The content of this block will not be displayed in the PDF.

 - xy1
 - xy2
 - ...

--->


<!---Issues: This section is reserved for open issues and remarks of the authors. The content of this block will not be displayed in the PDF.

--->

<!-- ===== Datei: dokument/2_Architekturvorgaben/2_1_Allgemeine_Vorgaben/AV-04_Datenbasiertes_Handeln.md ===== -->

##### ID: V-9080-R03
#### AV-04 Datenbasiertes Handeln

###### Informationstechnik und Digitalisierung **muss** datenbasiertes Verwaltungshandeln unterstützen.

**Regeln der Nationalen Architekturrichtlinie**

1. Daten **müssen** interdisziplinär für die Generierung von Information und Wissen bereitgestellt und genutzt werden.
2. Daten **müssen** zur Steigerung der Transparenz und Nachvollziehbarkeit von Entscheidungen eingesetzt werden.
3. Daten **müssen** genutzt werden, um ein proaktives Verwaltungshandeln zu fördern.


<!---Further rules: Bitte ergänzen Sie spezifizierende Regeln hier in dem folgenden Format.

**Weitere Regeln**

x. Regel...
y. Regel...

--->
**Föderale Ergänzung**

4. Bürgerinnen und Bürger sollten ihre Daten und Dokumente nur einmal mitteilen müssen. 
5. Nachweisdokumente werden schrittweise durch Registerabfragen und zwischenbehördliche Datenaustausche ersetzt

**Begründung**

 - Der Einsatz von Daten ermöglicht das Treffen transparenter Entscheidungen und dadurch eine Stärkung des Vertrauens der Gesellschaft in die öffentliche Verwaltung. Ferner fördern Erkenntnisgewinne aus der Zusammenführung fachübergreifender Daten ein proaktives, evidenzbasiertes Verwaltungshandeln. 

 - Darüber hinaus ermöglicht die gezielte Bereitstellung und Verwendung von Daten verschiedene Mehrwerte für die öffentliche Verwaltung, wie unter anderem eine Reduktion des Ressourcenaufwands durch Automatisierungsmöglichkeiten.

**Abhängigkeiten**

 - [GV-06 Daten-Governance](../2_2_Geschaeftliche_Vorgaben/GV-06_Daten-Governance.md) 
 - [FV-05 Information und Daten](../2_3_Funktionale_Vorgaben/FV-05_Information_und_Daten.md)
 - [TV-05 Entwicklung](../2_4_Technische_Vorgaben/TV-05_Entwicklung.md) 

**Implikationen**

 1. Ausreichende Schulungsmöglichkeiten zu Daten und dem Aufbau von Datenkompetenz in der öffentlichen Verwaltung sind zur Verfügung zu stellen.
 2. Bei der Entwicklung und Überarbeitung von Verwaltungsmaßnahmen sind weitere Einsatzmöglichkeiten von Daten zu berücksichtigen.


<!---DirectiveTextEnd--->


<!---Self Assessment: This section is reserved for questions for the self assessment. The content of this block will not be displayed in the PDF.

###### Gestalten Sie Ihre Informationstechnik und Digitalisierung nachvollziehbar? [Nachvollziehbarkeit] ######
 1. Gestalten Sie die Nachvollziehbarkeit durch interdisziplinäres Wissen? [Wissen, Interdisziplinarität]
     1. Stellen Sie Wissen interdisziplinär zur Verfügung? []
     2. Haben Sie Mechanismen zum Wissenstransfer? [Wissenstransfer]
     3. Haben Sie Mechanismen zur Nutzung interdisziplinären Wissens? []
     4. Sind Sie organisatorisch für Interdisziplinärität aufgestellt? []
 2. Steigern Sie die Nachvollziehbarkeit durch Transparenz von Entscheidungen? [Transparenz]
     1. Haben Sie eine festgelegte Single Source of Truth? [Single Source of Truth]
     2. Werden Entscheidungen und deren Entstehung transparent veröffentlicht? [Entscheidung]
     3. Werden Entscheidungen aus verschiedenen Perspektiven bewertet und aufbereitet? [Perspektive]
     4. Haben Sie einen transparenten Konsultationsprozess für Stakeholder etabliert? [Konsultation, Stakeholder]
     5. Haben Sie einen transparenten Mechanismus für Feedback und Anfragen (z.B. bei IfG, Petitionen)? [Feedback, Anfrage]
     6. Haben Sie einen Mechanismus für Transparenz von Einflussnahme (z.B. Lobbyregister)? [Lobbyismus, Einflussnahme]
     7. Haben Sie Mechanismen für die Meldung von Missständen (z.B. Whistleblower)? [Missstand, Whistleblower]
     8. Minimieren Sie verstecktes Wissen/ Geschäftsgeheimnisse/ schützenswerte Informationen? [Schutz, Geheimschutz]
 3. Fördern Sie die Nachvollziehbarkeit durch proaktives Verwaltungshandeln (analog Leistungserbringung)? [Proaktivität, Verwaltungshandeln]
     1. Vermeiden Sie die Notwendigkeit für individuelle Anträge für das Verwaltungshandeln (keine Reaktion)? [Individualität]
     2. Haben Sie Rahmenvereinbarungen/ automatisierbare Grundlagen für das Verwaltungshandeln definiert? [Rahmenvereinbarung]
     3. Aktualisieren Sie kontinuierlich die Rahmenvereinbarungen/ Grundlagen entlang der Erwartungshaltung der Empfänger? [Kontinuität, Erwartungshaltung]
     4. Fördern Sie das Vertrauen in das proaktive (automatisierte) Verwaltungshandeln? [Vertrauen]
     5. Identifizieren Sie die Empfänger und deren aktuelle Daten? [Empfänger, Daten]
     6. Haben Sie die Auslöser/ Ereignisse und Rahmenbedingungen für das Verwaltungshandeln definiert? [Auslöser, Trigger, Ereignis, Rahmenbedingung]
     7. Haben Sie die Prüf-, Validierungs- und Berechtigungsschritte anhand von transparenten Regeln nachvollziehbar automatisiert? [Regel, Prüfung, Validierung, Berechtigung]
     8. Haben Sie das Verwaltungshandeln durchgängig digitalisiert? []
     9. Verteilen Sie Lastspitzen ohne Auswirkung auf ein zeitnahes Verwaltungshandeln? [Lastspitze, Zeitnah]

--->


<!---Controlling: This section is reserved for key figures and dashboard issues. The content of this block will not be displayed in the PDF.

Kennzahlen für Controlling, konkrete Erhebung muss an anderer Stelle erfolgen

--->


<!---Tags: This section is reserved for tags of the directive. The content of this block will not be displayed in the PDF.

 - xy1
 - xy2
 - ... 

--->


<!---Issues: This section is reserved for open issues and remarks of the authors. The content of this block will not be displayed in the PDF.

--->

<!-- ===== Datei: dokument/2_Architekturvorgaben/2_1_Allgemeine_Vorgaben/AV-05_Benutzerfreundlichkeit_und_Barrierefreiheit.md ===== -->

##### ID: V-9007-R04
#### AV-05 Benutzerfreundlichkeit und Barrierefreiheit

###### Informationstechnik und Digitalisierung **müssen** *benutzerfreundlich und barrierefrei* gestaltet sein.

**Regeln der Nationalen Architekturrichtlinie**

 1. Die Nutzbarkeit **muss** durch *Benutzerfreundlichkeit* (Gebrauchstauglichkeit) sichergestellt werden (ISO 9241 110[^ISO-9241-110], ISO 9241 210[^ISO-9241-210], Styleguide[^BPA-Styleguide]).
 2. Die Nutzbarkeit **muss** durch *Barrierefreiheit* (Zugänglichkeit) sichergestellt werden (BFSG[^BGBl-BFSG], BGG[^BGBl-BGG], BITV2[^BGBl-BITV2], ISO 8241 171[^ISO-9241-171], EN 301549[^EN-301549]).


**Begründung**

 - Die Berücksichtigung anerkannter Konzepte für die Benutzerfreundlichkeit von IT-Lösungen schafft eine höhere Akzeptanz bei den Nutzenden und fördert ein produktiveres Arbeiten, eine höhere Qualität der Arbeitsergebnisse und verringert Fehlbedienungen. 

 - Die Herstellung von Barrierefreiheit in IT-Lösungen schafft neben der Umsetzung geltenden Rechts auch Akzeptanz und ermöglicht, dass die Beschäftigung von Menschen mit Behinderung und somit die Attraktivität des öffentlichen Dienstes als Arbeitgeber gesteigert wird.

**Abhängigkeiten**

 - [GV-05 Prozessmanagement](../2_2_Geschaeftliche_Vorgaben/GV-05_Prozessmanagement.md)
 - [TV-01 Administration](../2_4_Technische_Vorgaben/TV-01_Administration.md)

**Implikationen**

 1. Die Benutzerfreundlichkeit sowie die Barrierefreiheit sollten als ein Kriterium bei der Beschaffung und Erstellung von IT-Lösungen berücksichtigt werden.
 2. Die Mehraufwände, die bei der Beschaffung oder bei der Erstellung von barrierefreier Software entstehen, sollten bei der Planung berücksichtigt werden.


<!---DirectiveTextEnd--->


[^BGBl-BFSG]: Bundesgesetzblatt - Bundesministerium der Justiz, Barrierefreiheitsstärkungsgesetz vom 16. Juli 2021 (BGBl. I S. 2970) zuletzt geändert durch Artikel 28 des Gesetzes vom 8. Oktober 2023 (BGBl. 2023 I Nr. 272), 2023, verfügbar unter [https://www.gesetze-im-internet.de/bfsg/](https://www.gesetze-im-internet.de/bfsg/), zuletzt aufgerufen am 12. März 2024.

[^BGBl-BGG]: Bundesgesetzblatt - Bundesministerium der Justiz, Behindertengleichstellungsgesetz vom 27. April 2002 (BGBl. I S. 1467f.) zuletzt geändert durch Artikel 7 des Gesetzes vom 23. Mai 2022 (BGBl. I S. 760), 2022, verfügbar unter [https://www.gesetze-im-internet.de/bgg/](https://www.gesetze-im-internet.de/bgg/), zuletzt abgerufen am 12. März 2024.

[^BGBl-BITV2]: Bundesgesetzblatt - Bundesministerium der Justiz, Barrierefreie-Informationstechnik-Verordnung vom 12. September 2011 (BGBl. I S. 1843) zuletzt geändert durch Artikel 1 der Verordnung vom 24. Oktober 2023 (BGBl. 2023 I Nr. 286), 2023, verfügbar unter [https://www.gesetze-im-internet.de/bitv_2_0/](https://www.gesetze-im-internet.de/bitv_2_0/), zuletzt abgerufen am 12. März 2024.

[^BPA-Styleguide]: Presse- und Informationsamt der Bundesregierung, Das Corporate Design der Bundesregierung, 2024, verfügbar unter [https://styleguide.bundesregierung.de/sg-de](https://styleguide.bundesregierung.de/sg-de), zuletzt abgerufen am 12. März 2024.

[^EN-301549]: Deutsches Institut für Normung eV, DIN EN 301549 - Barrierefreiheitsanforderungen für IKT-Produkte und -Dienstleistungen, 2021, verfügbar unter [https://www.din.de/de/mitwirken/normenausschuesse/naerg/veroeffentlichungen/wdc-beuth:din21:353869627](https://www.din.de/de/mitwirken/normenausschuesse/naerg/veroeffentlichungen/wdc-beuth:din21:353869627), zuletzt abgerufen am 12. März 2024.

[^ISO-9241-110]: Deutsches Institut für Normung eV, DIN EN ISO 9241-110 - Ergonomie der Mensch-System-Interaktion - Teil 110: Interaktionsprinzipien (ISO 9241-110:2020), 2020, verfügbar unter [https://www.din.de/de/mitwirken/normenausschuesse/naerg/veroeffentlichungen/wdc-beuth:din21:320862700](https://www.din.de/de/mitwirken/normenausschuesse/naerg/veroeffentlichungen/wdc-beuth:din21:320862700), zuletzt abgerufen am 12. März 2024.

[^ISO-9241-171]: Deutsches Institut für Normung eV, DIN EN ISO 9241-171 - Ergonomie der Mensch-System-Interaktion - Teil 171: Leitlinien für die Zugänglichkeit von Software (ISO 9241-171:2008), 2008, verfügbar unter [https://www.din.de/de/mitwirken/normenausschuesse/naerg/veroeffentlichungen/wdc-beuth:din21:107114575](https://www.din.de/de/mitwirken/normenausschuesse/naerg/veroeffentlichungen/wdc-beuth:din21:107114575), zuletzt abgerufen am 12. März 2024.

[^ISO-9241-210]: Deutsches Institut für Normung eV, DIN EN ISO 9241-210 - Ergonomie der Mensch-System-Interaktion - Teil 210: Menschzentrierte Gestaltung interaktiver Systeme (ISO 9241-210:2019), 2019, verfügbar unter [https://www.din.de/de/mitwirken/normenausschuesse/naerg/veroeffentlichungen/wdc-beuth:din21:313017070](https://www.din.de/de/mitwirken/normenausschuesse/naerg/veroeffentlichungen/wdc-beuth:din21:313017070), zuletzt abgerufen am 12. März 2024.


<!---Self Assessment: This section is reserved for questions for the self assessment. The content of this block will not be displayed in the PDF.

###### Gestalten Sie Ihre Informationstechnik und Digitalisierung nutzbar? [Nutzbarkeit, Nutzung] ######
 1. Stellen Sie die Nutzbarkeit durch Benutzerfreundlichkeit (Gebrauchstauglichkeit) sicher? [Benutzerfreundlichkeit, Gebrauchstauglichkeit]
     1. DIN EN ISO 9241-110 (Ergonomie): Können die Nutzenden Ihre Aufgaben rasch und mit Auswahlmöglichkeiten erledigen (Aufgabenangemessenheit)? [Ergonomie, Aufgabenangemessenheit]
     2. DIN EN ISO 9241-110 (Ergonomie): Können die Nutzenden alle wichtigen Informationen finden und verstehen (Selbstbeschreibungsfähigkeit)? [Ergonomie, Selbstbescheibungsfähigkeit]
     3. DIN EN ISO 9241-110 (Ergonomie): Können die Nutzenden Veränderungen konsistent anhand Ihrer Erwartung nachvollziehen (Erwartungskonformität)? [Ergonomie, Erwartungskonformität]
     4. DIN EN ISO 9241-110 (Ergonomie): Können die Nutzenden Funktionalitäten erlernen und ausprobieren (Lernförderlichkeit)? [Ergonomie, Lernförderlichkeit]
     5. DIN EN ISO 9241-110 (Ergonomie): Können die Nutzenden Ihre Aufgaben flexibel, individuell und zeitunabhängig abarbeiten (Steuerbarkeit)? [Ergonomie, Steuerbarkeit]
     6. DIN EN ISO 9241-110 (Ergonomie): Werden die Fehler in der Nutzung abgefangen und soweit möglich vermieden (Fehlertoleranz)? [Ergonomie, Fehlertoleranz]
     7. DIN EN ISO 9241-110 (Ergonomie): Können die Nutzenden die Abarbeitung an Ihre Bedürfnisse individuell anpassen und Feedback geben (Individualisierbarkeit)? [Ergonomie, Individualisierung, Individualisierbarkeit]
     8. DIN EN ISO 9241-210 (User Experience): Gestalten Sie die Erwartungshaltung und die Bindung der Nutzenden vor und nach der Nutzung? [User Experience, Erwartung, Nutzerbindung]
     9. Testen/ Messen Sie die Gebrauchstauglichkeit (z.B. entsprechend DIN EN ISO 9241-220)? [Gebrauchstauglichkeit]
 2. Stellen Sie die Nutzbarkeit durch Barrierefreiheit (Zugänglichkeit) sicher? [Barrierefreiheit, Zugang, Zugänglichkeit]
     1. Stellen Sie die Anforderungen aus dem BFSG sicher? []
     2. Stellen Sie die Anforderungen aus dem BGG sicher? []
     3. Stellen Sie die Anforderungen aus dem BITV2 sicher? []
     4. Stellen Sie die Anforderungen aus ISO 8241 171 sicher? []
     5. Stellen Sie die Anforderungen aus EN 301549 sicher? []

--->


<!---Controlling: This section is reserved for key figures and dashboard issues. The content of this block will not be displayed in the PDF.

Kennzahlen für Controlling, konkrete Erhebung muss an anderer Stelle erfolgen

--->


<!---Tags: This section is reserved for tags of the directive. The content of this block will not be displayed in the PDF.

 - xy1
 - xy2
 - ... 

--->


<!---Issues: This section is reserved for open issues and remarks of the authors. The content of this block will not be displayed in the PDF.

--->

<!-- ===== Datei: dokument/2_Architekturvorgaben/2_1_Allgemeine_Vorgaben/AV-06_Kollaboration.md ===== -->

##### ID: V-9074-R03
#### AV-06 Kollaboration

###### Die digitale Kollaboration **soll** funktional ermöglicht werden.

**Regeln der Nationalen Architekturrichtlinie**

 1. Die Kollaboration **soll** durch *zentral* bereitgestellte kollaborative Dienste gefördert werden.
 2. Die Kollaboration **soll** durch Nutzung innerhalb einer IT-Anwendung oder durch *Einbindung* einer Drittanwendung in die genutzte IT-Anwendung gefördert werden.
 3. Die Kollaboration **soll** durch digitale behördenübergreifende Zusammenarbeit in *Echtzeit* gefördert werden.

<!---Further rules: Bitte ergänzen Sie spezifizierende Regeln hier in dem folgenden Format.

**Weitere Regeln**

x. Regel...
y. Regel...

--->
**Föderale Ergänzung**

4. Die Vorgaben 1. bis 3. **müssen** eingehalten werden.

**Begründung**

 - Mit der Nutzung digitaler Kollaborationsdienste kann die Effizienz und Effektivität der Art der Zusammenarbeit erhöht werden. Der Einsatz aktueller technischer Möglichkeiten in der Zusammenarbeit und das Angebot mobilen Arbeitens erhöhen die Attraktivität der Arbeitsbedingungen in der öffentlichen Verwaltung. Darüber hinaus wird die Familienfreundlichkeit durch die Möglichkeit des mobilen Arbeitens[^BMI-DemS] gestärkt.

**Abhängigkeiten**

 - [FV-01 Nutzungs- und Leistungsverpflichtung](../2_3_Funktionale_Vorgaben/FV-01_Nutzungs-_und_Leistungsverpflichtung.md)
 - [TV-10 Betrieb](../2_4_Technische_Vorgaben/TV-10_Betrieb.md) 

**Implikationen**

 1. Bei der Einbindung kollaborativer Dienste ist die Vermeidung von Medienbrüchen je Anwendungsgebiet (z. B. unterschiedliche Chatprogramme) zu beachten.
 2. Bei der Digitalisierung bestehender Prozesse ist eine frühzeitige Berücksichtigung der Einbindung digitaler kollaborativer Funktionen zielführend. Bei bestehenden digitalen Prozessen ist eine Erweiterung um kollaborative Funktionen  sinnvoll.
 3. Beim Einsatz digitaler kollaborativer Dienste sind die behördeninternen Nutzungsregeln zu beachten und bedarfsweise weiterzuentwickeln.
 4. Bei der Nutzung von kollaborativen Funktionalitäten ist die Einstufung der Inhalte zu beachten.


<!---DirectiveTextEnd--->


[^BMI-DemS]: Bundesministerium des Innern, Jedes Alter zählt - Die Demografiestrategie der Bundesregierung - Arbeitsgruppenergebnisse zum Demografiegipfel am 16. März 2017, 2017, verfügbar unter [https://www.demografie-portal.de/DE/Politik/Bund/Dialogprozess/Arbeitsgruppen/ergebnisbericht-arbeitsgruppen-2017.pdf?__blob=publicationFile&v=1](https://www.demografie-portal.de/DE/Politik/Bund/Dialogprozess/Arbeitsgruppen/ergebnisbericht-arbeitsgruppen-2017.pdf?__blob=publicationFile&v=1), zuletzt abgerufen am 14. März 2024.


<!---Self Assessment: This section is reserved for questions for the self assessment. The content of this block will not be displayed in the PDF.

###### Gestalten Sie Ihre Informationstechnik und Digitalisierung kollaborativ? [Kollaboration] ######
 1. Fördern Sie die Kollaboration durch zentral bereitgestellte Dienste? [Zentral, Bereitstellung]
     1. Nutzen Sie zentrale Kollaborationsdienste? [Nutzung]
 2. Fördern Sie die Kollaboration durch Nutzung innerhalb einer IT-Anwendung oder Einbindung in eine Drittanwendung? [Nutzung, IT-Lösung, Drittanwendung, Integration]
     1. Binden Sie Kollaborationsfunktionen in Drittanwendungen ein? []
 3. Fördern Sie die Kollaboration durch digitale behördenübergreifenden Zusammenarbeit in Echtzeit? [Zusammenarbeit, Echtzeit]
     1. Nutzen Sie Kollaboration in Echtzeit? []

--->


<!---Controlling: This section is reserved for key figures and dashboard issues. The content of this block will not be displayed in the PDF.

Kennzahlen für Controlling, konkrete Erhebung muss an anderer Stelle erfolgen

--->


<!---Tags: This section is reserved for tags of the directive. The content of this block will not be displayed in the PDF.

 - xy1
 - xy2
 - ... 

--->


<!---Issues: This section is reserved for open issues and remarks of the authors. The content of this block will not be displayed in the PDF.

--->

<!-- ===== Datei: dokument/2_Architekturvorgaben/2_1_Allgemeine_Vorgaben/AV-07_Open_Source.md ===== -->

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


<!---DirectiveTextEnd--->


[^ITPLR-OZG]: IT-Planungsrat, Beschluss Nr. 2020/39 vom 18. September 2020 - OZG-Umsetzung (Digitalisierung von Verwaltungsleistungen) Konjunkturpaket, 2020, verfügbar unter [https://www.it-planungsrat.de/beschluss/beschluss-2020-39](https://www.it-planungsrat.de/beschluss/beschluss-2020-39), zuletzt abgerufen am 14. März 2024.

[^ZenDiS-OpenCode]: Zentrum für Digitale Souveränität, Open CoDE, 2024, verfügbar unter [https://opencode.de/](https://opencode.de/), zuletzt aufgerufen am 19. August 2024.


<!---Self Assessment: This section is reserved for questions for the self assessment. The content of this block will not be displayed in the PDF.

###### Gestalten Sie Ihre Informationstechnik und Digitalisierung offen? [Offenheit] ######
 1. Bauen Sie die Offenheit in ihrem Einsatz kontinuierlich aus? [Kontinuität]
     1. Steigern Sie kontinuierlich den Anteil von Open Source Lösungen? [Open Source]
 2. Fördern Sie die Offenheit durch aktive Beteiligung an den Communities? [Beteiligung, Community]
     1. Bringen Sie sich die Open Source Communities zu Ihren Produkten ein? [Open Source]
     2. Liefern Sie eigene Anteile am Open Source Code? [Code]
 3. Fördern Sie die Offenheit durch zentrale Veröffentlichung der Ergebnisse? [Veröffentlichung]
     1. Veröffentlichen Sie Inhalte auf OpenCode? []

--->


<!---Controlling: This section is reserved for key figures and dashboard issues. The content of this block will not be displayed in the PDF.

Kennzahlen für Controlling, konkrete Erhebung muss an anderer Stelle erfolgen

--->


<!---Tags: This section is reserved for tags of the directive. The content of this block will not be displayed in the PDF.

 - xy1
 - xy2
 - ...

--->


<!---Issues: This section is reserved for open issues and remarks of the authors. The content of this block will not be displayed in the PDF.

--->

<!-- ===== Datei: dokument/2_Architekturvorgaben/2_1_Allgemeine_Vorgaben/AV-08_Sicherheit_und_Schutz.md ===== -->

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


<!---DirectiveTextEnd--->


[^BGBl-BDSG]: Bundesgesetzblatt - Bundesministerium der Justiz, Bundesdatenschutzgesetz vom 30. Juni 2017 (BGBl. I S. 2097) zuletzt geändert durch Artikel 10 des Gesetzes vom 22. Dezember 2023 (BGBl. 2023 I Nr. 414), 2023, verfügbar unter [https://www.gesetze-im-internet.de/bdsg_2018/](https://www.gesetze-im-internet.de/bdsg_2018/), zuletzt abgerufen am 12. März 2024.

[^BGBl-BSIG]: Bundesgesetzblatt - Bundesministerium der Justiz, BSI-Gesetz vom 14. August 2009 (BGBl. I S. 2821) zuletzt geändert durch Artikel 12 des Gesetzes vom 23. Juni 2021 (BGBl. I S. 1982), 2021, verfügbar unter [https://www.gesetze-im-internet.de/bsig_2009/](https://www.gesetze-im-internet.de/bsig_2009/), zuletzt abgerufen am 12. März 2024.

[^BGBl-SUEG]: Bundesgesetzblatt - Bundesministerium der Justiz, Sicherheitsüberprüfungsgesetz vom 20. April 1994 (BGBl. I S. 867) zuletzt geändert durch Artikel 3 des Gesetzes vom 22. Dezember 2023 (BGBl. 2023 I Nr. 413), 2023, verfügbar unter [https://www.gesetze-im-internet.de/s_g/](https://www.gesetze-im-internet.de/s_g/), zuletzt abgerufen am 12. März 2024.

[^BMI-SUEG-AVV]: Bundesministerium des Innern und für Heimat, Allgemeine Verwaltungsvorschrift zum personellen Geheimschutz und zum vorbeugenden personellen Sabotageschutz – SÜG-Ausführungsvorschrift (SÜG-AVV) vom 15. Februar 2018 (GMBl S. 270) i.d.F. der mit Rundschreiben des Bundesministeriums des Innern und für Heimat vom 8. Juni 2022 – ÖS II 5 – 54001/41#3 – bekanntgegebenen Änderungen, 2022, verfügbar unter [https://www.verwaltungsvorschriften-im-internet.de/bsvwvbund_08062022_SII554001415.htm](https://www.verwaltungsvorschriften-im-internet.de/bsvwvbund_08062022_SII554001415.htm), zuletzt abgerufen am 12. März 2024.

[^BMI-VSA]: Bundesministerium des Innern und für Heimat, Allgemeine Verwaltungsvorschrift zum materiellen Geheimschutz (Verschlusssachenanweisung - VSA), 2023, verfügbar unter [https://www.verwaltungsvorschriften-im-internet.de/bsvwvbund_13032023_SII554001405.htm](https://www.verwaltungsvorschriften-im-internet.de/bsvwvbund_13032023_SII554001405.htm), zuletzt abgerufen am 12. März 2024.

[^BSI-200-1]: Bundesamt für Sicherheit in der Informationstechnik, BSI-Standard 200-1 - Managementsysteme für Informationssicherheit (ISMS), 2017, verfügbar unter [https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Grundschutz/BSI_Standards/standard_200_1.pdf?__blob=publicationFile&v=2](https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Grundschutz/BSI_Standards/standard_200_1.pdf?__blob=publicationFile&v=2), zuletzt abgerufen am 12. März 2024.

[^BSI-200-2]: Bundesamt für Sicherheit in der Informationstechnik, BSI-Standard 200-2 - IT-Grundschutz-Methodik, 2017, verfügbar unter [https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Grundschutz/BSI_Standards/standard_200_2.pdf?__blob=publicationFile&v=2](https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Grundschutz/BSI_Standards/standard_200_2.pdf?__blob=publicationFile&v=2), zuletzt abgerufen am 12. März 2024.

[^BSI-200-3]: Bundesamt für Sicherheit in der Informationstechnik, BSI-Standard 200-3 - Risikoanalyse auf der Basis von IT-Grundschutz, 2017, verfügbar unter [https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Grundschutz/BSI_Standards/standard_200_3.pdf?__blob=publicationFile&v=2](https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Grundschutz/BSI_Standards/standard_200_3.pdf?__blob=publicationFile&v=2), zuletzt abgerufen am 12. März 2024.

[^BSI-INFO]: Bundesamt für Sicherheit in der Informationstechnik, Informationen und Empfehlungen, 2024, verfügbar unter [https://www.bsi.bund.de/DE/Themen/Unternehmen-und-Organisationen/Informationen-und-Empfehlungen/informationen-und-empfehlungen_node.html](https://www.bsi.bund.de/DE/Themen/Unternehmen-und-Organisationen/Informationen-und-Empfehlungen/informationen-und-empfehlungen_node.html), zuletzt abgerufen am 22. August 2024.

[^EU-DSGVO]: Das Europäische Parlament und der europäische Rat, Verordnung (EU) 2016/679 vom 27. April 2016 zum Schutz natürlicher Personen bei der Verarbeitung personenbezogener Daten zum freien Datenverkehr und zur Aufhebung der Richtlinie 95/46/EG (Datenschutz-Grundverordnung), 2016, verfügbar unter [https://eur-lex.europa.eu/legal-content/DE/TXT/?uri=CELEX:32016R0679](https://eur-lex.europa.eu/legal-content/DE/TXT/?uri=CELEX:32016R0679), zuletzt abgerufen am 12. März 2024.

[^ITPLR-SDM]: IT-Planungsrat, Beschluss Nr. 2020/06 vom 25. März 2020 - Standard-Datenschutzmodell, 2020, verf+gbar unter [https://www.it-planungsrat.de/beschluss/beschluss-2020-06](https://www.it-planungsrat.de/beschluss/beschluss-2020-06), zuletzt abgerufen am 12. März 2024.

[^NATO-Cyber]: North Atlantic Treaty Organization, Cyber Defence, 2024, verfügbar unter [https://www.nato.int/cps/en/natohq/topics_78170.htm](https://www.nato.int/cps/en/natohq/topics_78170.htm), zuletzt abgerufen am 26. August 2024.


<!---Self Assessment: This section is reserved for questions for the self assessment. The content of this block will not be displayed in the PDF.

###### Gestalten Sie Ihre Informationstechnik und Digitalisierung sicher? [Sicherheit] ######
 1. Gewährleisten Sie die Sicherheit durch Informationssicherheit? [Informationssicherheit]
     1. Haben Sie ein Informationssicherheitsmanagement gem. BSI 200-1? [Informationssicherheitsmanagement]
     2. Halten Sie den IT-Grundschutz ein gem. BSI 200-2? [Grundschutz]
     3. Machen Sie Risikoanalysen gem. BSI 200-3? [Risiko, Risikoanalyse]
     4. Gewährleisten Sie die Einhaltung der Vorgaben aus dem BSI Gesetz? []
     5. Orientieren Sie sich an den Informationen und Empfehlungen des BSI? []
     6. Orientieren Sie sich an den Informationen und Empfehlungen der NATO? []
 2. Gewährleisten Sie die Sicherheit durch Geheimschutz? [Geheimschutz]
     1. Führen Sie bei Bedarf Sicherheitsüberprüfungen gem. SÜG durch? [Sicherheitsüberprüfung]
     2. Managen Sie den personellen Schutz gem. AVV SÜG? [Schutz, personeller Schutz]
     3. Stellen Sie den materiellen Schutz/ Schutz von Verschlusssachen gem. VSA sicher? [Schutz, materieller Schutz, Verschlusssache]
 3. Gewährleisten Sie die Sicherheit durch Datenschutz? [Datenschutz]
     1. Setzen Sie die Rahmenbedingungen gem. DSGVO/ BDSG um? []
     2. Arbeiten Sie nach dem Standard-Datenschutzmodell (SDM)? [Modell]

--->


<!---Controlling: This section is reserved for key figures and dashboard issues. The content of this block will not be displayed in the PDF.

Kennzahlen für Controlling, konkrete Erhebung muss an anderer Stelle erfolgen

--->


<!---Tags: This section is reserved for tags of the directive. The content of this block will not be displayed in the PDF.

 - xy1
 - xy2
 - ...

--->


<!---Issues: This section is reserved for open issues and remarks of the authors. The content of this block will not be displayed in the PDF.

--->

<!-- ===== Datei: dokument/2_Architekturvorgaben/2_1_Allgemeine_Vorgaben/AV-09_Souveraenitaet.md ===== -->

##### ID: V-9070-R04
#### AV-09 Digitale Souveränität

###### Informationstechnik und Digitalisierung **müssen** *digital souverän* gestaltet sein.

**Regeln der Nationalen Architekturrichtlinie**

 1. Die digitale Souveränität **muss** durch *Kontrollierbarkeit* und *Steuerbarkeit* sichergestellt werden.
 2. Die digitale Souveränität **muss** durch *Flexibilität*, *Erweiterbarkeit* und *Austauschbarkeit* sichergestellt werden (insbesondere Wechselmöglichkeiten).
 3. Die digitale Souveränität **muss** durch ausreichend *interne Kompetenzen* gewährleistet sein (insbesondere Gestaltungsfähigkeit).
 4. Die digitale Souveränität **soll** durch *Herstellerunabhängigkeit* und *Anbieterunabhängigkeit* (Multi-Vendor-Ansatz, IT-Sourcing-Strategie, unabhängige IT-Leistungen) sichergestellt werden.

**Begründung**

 - Durch die Einhaltung der Vorgabe können kritische Abhängigkeiten der öffentlichen Verwaltung zu einzelnen Technologieanbietern reduziert und damit die Selbstständigkeit und Selbstbestimmtheit gewahrt werden.
 - Die Vorgabe zur Stärkung der digitalen Souveränität erfüllt den Beschluss 2021/09[^ITPLR-DS] des IT-Planungsrates.
 - Hersteller- und Anbieterunabhängigkeit ist gerade für die öffentliche Verwaltung ein wesentliches Leitprinzip zur Sicherstellung architektonischer Flexibilität, Gestaltungs- und Handlungshoheit und Vermeidung von Abhängigkeitsverhältnissen zu einzelnen Herstellern („Herstellermonopole“) und Anbietern.
 - Hersteller- und Anbieterunabhängigkeit ist ein zentrales Element zur Erreichung der Digitalen Souveränität. Die Ergebnisse und abgeleiteten Maßnahmen der Studien zur Digitalen Souveränität[^BfIT-DS] sollten bei größeren Änderungen und Neubeschaffungen beachtet werden.

**Abhängigkeiten**

 - Keine

**Implikationen**

 1. Beim Einsatz neuer IT-Komponenten oder IT-Lösungen sind bereits bestehende Abhängigkeiten zu beachten.
 2. Bei der Nutzung innovativer Technologien sind durch den unwesentlichen Grad der Verbreitung sowie die geringe Anzahl an Anbietenden mögliche entstehende Abhängigkeiten besonders zu beachten.
 3. Die notwendigen Ressourcen für die Sicherstellung der Digitalen Souveränität sind bei der Planung zu berücksichtigen.
 4. Die Hersteller- und Anbieterunabhängigkeit sollte nicht nur auf technischer, sondern auch auf strategischer und prozessualer Ebene Beachtung finden. Dies betrifft sowohl die Beschaffung von Standardlösungen als auch die Entwicklung von Individuallösungen und die Implementierung von Schnittstellen zwischen den IT-Lösungen.
 5. Die Vorgaben des Vergaberechts, insbesondere der Grundsatz der produktneutralen Beschaffung (§31)[^BGBl-VgV], sollten beachtet und die ergänzenden Vertragsbedingungen der EVB-IT bei der Beschaffung in ihrer jeweils gültigen Fassung angewendet werden.
 6. Bei der Einführung von Multi-Vendor-Strategien sollte die Einrichtung notwendiger Rollen und Prozesse beachtet werden.
 7. Die Mehraufwände, die bei der Gewährleistung der Herstellerunabhängigkeit aufgrund des Verzichts auf einzelne herstellerabhängige Funktionen und des damit möglichen hohen Implementierungsaufwands entstehen können, sollten bei der Planung berücksichtigt werden.


<!---DirectiveTextEnd--->


[^BfIT-DS]: Der Beauftragte der Bundesregierung für Informationstechnik, Digitale Souveränität, 2024, verfügbar unter [https://www.cio.bund.de/Webs/CIO/DE/digitale-loesungen/digitale-souveraenitaet/digitale-souveraenitaet-node.html](https://www.cio.bund.de/Webs/CIO/DE/digitale-loesungen/digitale-souveraenitaet/digitale-souveraenitaet-node.html), zuletzt abgerufen am 20. Oktober 2024.

[^BGBl-VgV]: Bundesgesetzblatt - Bundesministerium der Justiz, Vergabeverordnung vom 12. April 2016 (BGBl. I S. 624) zuletzt geändert durch Artikel 1 der Verordnung vom 7. Februar 2024 (BGBl. 2024 I Nr. 39), 2024, verfügbar unter [https://www.gesetze-im-internet.de/vgv_2016/](https://www.gesetze-im-internet.de/vgv_2016/), zuletzt abgerufen am 14. März 2024.

[^ITPLR-DS]: IT-Planungsrat, Beschluss Nr. 2021/09 vom 17. März 2021 - AG Cloud Computing und Digitale Souveränität, 2021, verfügbar unter [https://www.it-planungsrat.de/beschluss/beschluss-2021-09](https://www.it-planungsrat.de/beschluss/beschluss-2021-09), zuletzt abgerufen am 14. März 2024.


<!---Self Assessment: This section is reserved for questions for the self assessment. The content of this block will not be displayed in the PDF.

###### Gestalten Sie Ihre Informationstechnik und Digitalisierung souverän? [Souveränität] ######
 1. Stellen Sie die Souveränität durch vollumfängliche Steuerung sicher? [Steuerung, Steuerungshoheit]
     1. Stellen Sie Kontrollierbarkeit in Ihrer Informationstechnik sicher? [Kontrollierbarkeit]
     2. Stellen Sie Steuerbarkeit in Ihrer Informationstechnik sicher? [Steuerbarkeit]
 2. Stellen Sie die Souveränität durch Flexibilität, Erweiterbarbeit und Austauschbarkeit sicher? [Flexibilität, Erweiterbarkeit, Austauschbarkeit]
     1. Haben Sie Flexibilität in Ihrer Informationstechnik berücksichtigt? []
     2. Haben Sie Erweiterbarkeit in Ihrer Informationstechnik berücksichtigt? []
     3. Haben Sie Austauschbarkeit in Ihrer Informationstechnik berücksichtigt? []
 3. Decken Sie Souveränität durch ausreichend interne Kompetenzen ab? [Kompetenz, Sourcing]
     1. Haben Sie interne Kompetenzen für Entwicklung? [Entwicklung]
     2. Haben Sie interne Kompetenzen für Wartung? [Wartung]
     3. Haben Sie interne Kompetenzen für Pflege? [Pflege]
     4. Haben Sie interne Kompetenzen für Betrieb? [Betrieb]
 4. Stellen Sie Souveränität durch Unabhängigkeit sicher? [Abhängigkeit, Unabhängigkeit]
     1. Sind Sie unabhängig von Herstellern? [Hersteller]
     2. Sind Sie unabhängig von Anbietern? [Anbieter]
     3. Leben Sie eine Multi-Vendor-Strategie? [Multi-Vendor]
     4. Leben Sie eine IT-Sourcing-Strategie? [Sourcing]
     5. Nutzen Sie hersteller-/anbieterspezifische Funktionen? [Funktion]
     6. Nutzen Sie hersteller-/anbieterspezifische Schnittstellen? [Schnittstelle]
     7. Nutzen Sie hersteller-/anbieterspezifische Plattformen? [Plattform]
     8. Nutzen Sie hersteller-/anbieterspezfische Hardware? [Hardware]
     9. Nutzen Sie hersteller-/anbieterspezfische Serviceleistungen? [IT-Leistung, Service]

--->


<!---Controlling: This section is reserved for key figures and dashboard issues. The content of this block will not be displayed in the PDF.

--->


<!---Tags: This section is reserved for tags of the directive. The content of this block will not be displayed in the PDF.

 - xy1
 - xy2
 - ... 

--->


<!---Issues: This section is reserved for open issues and remarks of the authors. The content of this block will not be displayed in the PDF.

--->

<!-- ===== Datei: dokument/2_Architekturvorgaben/2_1_Allgemeine_Vorgaben/AV-10_Skalierbarkeit.md ===== -->

##### ID: V-9011-R04
#### AV-10 Skalierbarkeit

###### Informationstechnik und Digitalisierung **sollen** *skalierbar* gestaltet sein.

**Regeln der Nationalen Architekturrichtlinie**

 1. Die Skalierbarkeit **soll** durch *Komplexitätsreduktion* unterstützt werden. (u.a. Anzahl, Heterogenität, Abhängigkeiten, Redundanzen, fachliche Struktur).
 2. Die Skalierbarkeit **soll** durch *Modularität* unterstützt (Separation of Concerns, Wirtschaftlichkeit) werden.
 3. Die Skalierbarkeit **soll** durch automatische und *flexible Anpassung von Ressourcen* (insbesondere durch Cloud Computing) unterstützt werden.

**Föderale Ergänzung**

4. IT-Komponenten der föderale IT-Architektur (Deutschland-Architektur) MÜSSEN eigenständig nutzbar sein und entsprechend unabhängig weiterentwickelt, aktualisiert und betrieben werden können.
5. Der funktionale Umfang einer IT-Komponente MUSS, sofern vorhanden, etablierte Referenzmodelle und -architekturen sowie sinnvollen Kriterien für den jeweiligen Zuschnitt berücksichtigen (z. B. der Abdeckung fachlich abgegrenzter Funktionen, Wirtschaftlichkeit, Wiederverwendbarkeit).
6. Die Entwicklung und der Betrieb von Cloud-Services[^CloudServices] durch IT-Dienstleister der öffentlichen Verwaltung in der föderalen IT erfolgen nach dem Reifegradmodell[^DVC-Reifegradmodell] und den Detailstandards[^DVC-Detailstandards] der DVC in der jeweils gültigen Fassung.

**Begründung**

 - Wesentlicher Erfolgsfaktor für den Aufbau skalierbarer IT-Architekturen und den langfristigen Betrieb umfangreicher IT-Lösungen ist die Reduzierung der Komplexität auf ein notwendiges Maß.
 - Die Reduktion der Komplexität fördert die Übersichtlichkeit (z. B. für Betrieb und Wartung) und die Stabilität des IT-Betriebs (z. B. durch die Verringerung von Fehlern und einer einfacheren Fehlersuche) und damit eine Verringerung der  laufenden direkten und indirekten Kosten über den gesamten Lebenszyklus hinweg.
 - Modularität bietet die Möglichkeit, dass die einzelnen IT-Komponenten separat geplant, entwickelt und getestet werden können.
 - Durch die Nutzung von Cloud Computing und modularer Cloud-Infrastruktur wird die Effizienz und Effektivität in Entwicklung, Inbetriebnahme und Betrieb von Anwendungen gesteigert, das Datenmanagement optimiert und die Skalierbarkeit der Infrastrukturplattformkomponenten ermöglicht. Auch deshalb wurden die Entscheidungen des IT-Planungsrats 2020/54[^ITPLR-DVSföderal] und 2021/46[^ITPLR-DVS] zur DVS getroffen.

**Abhängigkeiten**

 - [FV-09 Entkopplung](../2_3_Funktionale_Vorgaben/FV-09_Entkopplung.md)
 - [TV-01 Administration](../2_4_Technische_Vorgaben/TV-01_Administration.md)
 - [TV-10 Betrieb](../2_4_Technische_Vorgaben/TV-10_Betrieb.md)

**Implikationen**

 1. Mechanismen zur Reduktion der Komplexität sind in strategischen, prozessualen und technischen Strukturen zu verankern.
 2. Bei der Reduktion der Komplexität und Heterogenität ist darauf zu achten, dass das Risiko einer Hersteller- oder Anbieterabhängigkeit und damit einhergehender Gefährdung der digitalen Souveränität in die Abwägung einbezogen wird.
 3. Durch die Umsetzung der Modularität kann es zu Performanceverlusten kommen, dies sollte berücksichtigt werden.
 4. Der erhöhte Planungs- und Umsetzungsaufwand für IT-Lösungen, der durch die Entkopplung von IT-Komponenten entsteht, sollte beachtet werden.
 5. Modularisierung sollte bereits bei der Architekturkonzeption und in Ausschreibungsunterlagen berücksichtigt werden.
 6. Standards für die Infrastruktur- und Plattformbereitstellungen für Cloud Computing sind zu berücksichtigen.


<!---DirectiveTextEnd--->

[^CloudServices]: Cloud-Services sind netzwerkbasierte IT-Dienste (IaaS, PaaS, SaaS), die skalierbare, gemeinsam genutzte Ressourcen bedarfsgerecht im Self-Service bereitstellen.

[^DVC-Reifegradmodell]: Reifegradmodell der Deutschen Verwaltungscloud, verfügbar unter [https://docs.fitko.de/dvc/docs/Reifegradmodell/](https://docs.fitko.de/dvc/docs/Reifegradmodell/), zuletzt abgerufen am 6. Oktober 2026.

[^DVC-Detailstandards]: Detailstandards der Deutschen Verwaltungscloud, verfügbar unter [https://docs.fitko.de/dvc/](https://docs.fitko.de/dvc/), zuletzt abgerufen am 6. Oktober 2026.

[^ITPLR-DVS]: IT-Planungsrat, Beschluss Nr. 2021/46 vom 29. Oktober 2021 - Deutsche Verwaltungscloud-Strategie, 2021, verfügbar unter [https://www.it-planungsrat.de/beschluss/beschluss-2021-46](https://www.it-planungsrat.de/beschluss/beschluss-2021-46), zuletzt abgerufen am 12. März 2024.

[^ITPLR-DVSföderal]: IT-Planungsrat, Beschluss Nr. 2020/54 vom 28. Oktober 2020 - AG Cloud Computing und digitale Souveränität, 2020, verfügbar unter [https://www.it-planungsrat.de/beschluss/beschluss-2020-54](https://www.it-planungsrat.de/beschluss/beschluss-2020-54), zuletzt abgerufen am 14. März 2024.


<!---Self Assessment: This section is reserved for questions for the self assessment. The content of this block will not be displayed in the PDF.

###### Gestalten Sie Ihre Informationstechnik und Digitalisierung elastisch? [Elastizität] ######
 1. Verbessern Sie die Elastizirät durch Reduzierung der Komplexität (notwendiges Maß)? [Komplexität, Kontinuität]
     1. Reduzieren Sie kontinuierlich die Anzahl/ Menge an Informationstechnik? [Menge]
     2. Reduzieren Sie kontinuerlich die Heterogenität an Informationstechnik? [Heterogenität]
     3. Reduzieren Sie kontinuierlich die Abhängigkeiten in der Informationstechnik? [Abhängigkeit]
     4. Reduzieren Sie kontinuierlich funktionale Redundanzen? [Redundanz]
     5. Vereinfachen Sie kontinuerliche die fachlichen Strukturen? [Struktur]
 2. Verbessern Sie die Elastizität durch Modularisierung? [Modul, Modularisierung]
     1. Arbeiten Sie nach dem Prinzip Separation of Concerns? [Separation of Concerns]
     2. Erhöhen Sie die Wirtschaftlichkeit durch Modularisierung? [Wirtschaftlichkeit]
 3. Verbessern Sie die Elastizität durch Skalierung? [Skalierung]
     1. Nutzen Sie prioritär elastische Infrastrukturen (u.a. Cloud)? [Cloud]
     2. Skaliert Ihre Infrastruktur bei Lastspitzen in Echtzeit? [Lastspitze, Echtzeit]
     3. Nutzen Sie Load Balancing? [Load Balancer]
     4. Verschieben Sie Lastspitzen in Nebenzeiten? [Lastspitze]

--->


<!---Controlling: This section is reserved for key figures and dashboard issues. The content of this block will not be displayed in the PDF.

Kennzahlen für Controlling, konkrete Erhebung muss an anderer Stelle erfolgen

--->


<!---Tags: This section is reserved for tags of the directive. The content of this block will not be displayed in the PDF.

 - xy1
 - xy2
 - ...

--->


<!---Issues: This section is reserved for open issues and remarks of the authors. The content of this block will not be displayed in the PDF.

--->

{{< pagebreak >}}

<!-- ===== Datei: dokument/2_Architekturvorgaben/2_2_Geschaeftliche_Vorgaben/GV-01_Veraenderung.md ===== -->

##### ID: V-9100-R01
#### GV-01 Veränderung

###### Die Veränderung **muss** *bewertet* und *gestaltet* werden.

**Regeln der Nationalen Architekturrichtlinie**

 1. Die Veränderung **muss** durch *Machbarkeitsprüfungen* (zeitliche, finanzielle, organisatorische Abschätzung) bewertet werden.
 2. Die Veränderung **muss** durch eine *Migrationsstrategie* beschrieben sein.
 3. Lösungen derselben Funktionalität **sollen** mit dem nächsten grundlegenden *Versionswechsel* zur Sicherstellung der *Überschneidungsfreiheit* abgelöst werden.
 4. Veränderungen mit Auswirkungen auf Mitarbeitende **sollen** durch ein aktives Veränderungsmanagement begleitet werden.

**Begründung**

 - Keine

**Abhängigkeiten**

  - [AV-05 Benutzerfreundlichkeit und Barrierefreiheit](../2_1_Allgemeine_Vorgaben/AV-05_Benutzerfreundlichkeit_und_Barrierefreiheit.md)
  - [GV-04 Planung](../2_2_Geschaeftliche_Vorgaben/GV-04_Planung.md)
  - [GV-05 Prozessmanagement](../2_2_Geschaeftliche_Vorgaben/GV-05_Prozessmanagement.md)

**Implikationen**

 1. Der Rollout und die Umstellungen werden zwischen Behörde und IT-Dienstleistern abgestimmt.
 2. Die Behörden entscheiden anhand der fachlich-rechtlichen Vorgaben über die IT-technische Unterstützung (mit oder ohne IT).


<!---DirectiveTextEnd--->


<!---Self Assessment: This section is reserved for questions for the self assessment. The content of this block will not be displayed in the PDF.

###### Gestalten Sie die Veränderungen? [Veränderung] ######
 1. Lösen Sie Lösungen derselben Funktionalität mit dem nächsten grundlegenden Versionswechsel ab? [IT-Lösung, Funktion, Versionswechsel]
     1. Haben Sie einen Release-/ Versionsplan? [Releaseplan, Versionsplan]
     2. Prüfen Sie funktionale Überschneidungen? [Überschneidung]
 2. Bewerten Sie Veränderungen anhand von Machbarkeitsprüfungen? [Machbarkeit, Machbarkeitsprüfung]
     1. Haben Sie eine zeitliche Abschätzung der Veränderung? []
     2. Haben Sie eine finanielle Abschätzung der Veränderung? []
     3. Haben Sie eine organisatorische Abschätzung der Veränderung? [] 
 3. Beschreiben Sie die Veränderungen durch Migrationsstragien? [Migration, Regeln]
     1. Haben Sie ein Change Management? [Veränderungsmanagement, Change Management]
     2. Haben Sie ein Migrationsmanagement? [Migrationsmanagement]
     3. Machen Sie Baselines, Snapshots, Replizierung und Revisionierung? [Baseline, Snapshot, Replikat, Revision]

--->


<!---Controlling: This section is reserved for key figures and dashboard issues. The content of this block will not be displayed in the PDF.

Kennzahlen für Controlling, konkrete Erhebung muss an anderer Stelle erfolgen

--->


<!---Tags: This section is reserved for tags of the directive. The content of this block will not be displayed in the PDF.

 - xy1
 - xy2
 - ... 

--->


<!---Issues: This section is reserved for open issues and remarks of the authors. The content of this block will not be displayed in the PDF.

--->

<!-- ===== Datei: dokument/2_Architekturvorgaben/2_2_Geschaeftliche_Vorgaben/GV-04_Planung.md ===== -->

##### ID: V-9015-R04
#### GV-04 Planung

###### Die Planung **soll** *methodengestützt* durchgeführt werden.

**Regeln der Nationalen Architekturrichtlinie**

 1. Bei der Planung **sollen** *Praxisleitfäden* beachtet werden (u.a. Projektmanagement öV[^BMI-LfPM]).
 2. Bei der Planung von Organisationsprojekten **soll** ein *Organisationshandbuch* berücksichtigt werden (Organisationshandbuch[^BMI-OrgHB]).
 3. Bei der Planung von Projekten **sollen** *Projektmanagementmethoden* verwendet werden (u.a. V-Modell XT®[^Weit-VMXT], S-O-S-Methode[^BVA-SOS], Scrum[^Scrum-Web]).
 4. Bei der Planung von Haushaltsmitteln für den IT-Einsatz **soll** eine *IT-Rahmenplanung* verwendet werden.

**Föderale Ergänzung**

5. Bei der Entwicklung zentral bereitgestellter Dienste und Komponenten (inkl. EfA-Onlinediensten) MUSS sichergestellt werden, dass die Anforderungen nachnutzender öffentlicher Stellen in einem transparenten Prozess bewertet, priorisiert und nach Prüfung berücksichtigt werden.
6. Der Betriebsverantwortliche für einen länderübergreifend nutzbaren Online-Dienst MUSS mindestens den Marktplatz Deutschland Digital als rechtliche Mitnutzungsmöglichkeit anbieten.
7. Die Mindestanforderungen an den Betrieb von „Einer für Alle“-Services MÜSSEN eingehalten werden.[^EfABetrieb]

**Begründung**

 - Die Einführung von IT-Lösungen - und der entsprechenden Erhebung und Anpassung der Verwaltungsabläufe sollte im Rahmen strukturierter Projekte erfolgen.
 - Zur Unterstützung dieser Projekte sind wesentliche Aspekte zum Aufbau und zur Durchführung zentral im „Praxisleitfaden Projektmanagement für die Öffentliche Verwaltung“ und im Organisationshandbuch dargestellt.
 - Die Mindestanforderungen an den Betrieb von „Einer für Alle“-Services wurden beschlossen in Beschluss [B-2024/49-IT](https://www.it-planungsrat.de/beschluss/beschluss-2024-49).

**Abhängigkeiten**

 - [AV-02 Interoperabilität](../2_1_Allgemeine_Vorgaben/AV-02_Interoperabilitaet.md)

**Implikationen**

 1. Das für einen länderübergreifend nutzbaren Online-Dienst verantwortliche Land muss über ausreichende Lizenzrechte für die Nutzung durch andere Länder und Kommunen verfügen.


<!---DirectiveTextEnd--->


[^BMI-LfPM]: Bundesministerium des Innern, Praxisleitfaden Projektmanagement für die Öffentliche Verwaltun, 2013, verfügbar unter [https://www.bmi.bund.de/SharedDocs/downloads/DE/veroeffentlichungen/themen/moderne-verwaltung/praxisleitfaden-projektmanagement.html](https://www.bmi.bund.de/SharedDocs/downloads/DE/veroeffentlichungen/themen/moderne-verwaltung/praxisleitfaden-projektmanagement.html), zuletzt abgerufen am 12. März 2024.

[^BMI-OrgHB]: Bundesministerium des Innern und für Heimat, Organisationshandbuch, 2024, verfügbar unter [https://www.orghandbuch.de/](https://www.orghandbuch.de/), zuletzt abgerufen am 21. August 2024.

[^BVA-SOS]: Bundesverwaltungsamt, S-O-S-Methode für Großprojekte, 2022, verfügbar unter [https://www.bva.bund.de/DE/Services/Behoerden/Beratung/Beratungszentrum/GrossPM/_documents/stda_sos_methode.html](https://www.bva.bund.de/DE/Services/Behoerden/Beratung/Beratungszentrum/GrossPM/_documents/stda_sos_methode.html), zuletzt abgerufen am 12. März 2024.

[^Scrum-Web]: Scrum org, Scrum Webseite, 2022, verfügbar unter [https://www.scrum.org/](https://www.scrum.org/), zuletzt abgerufen am 23. Mai 2022.

[^Weit-VMXT]: Verein zur Weiterentwicklung des V-Modell XT eV (Weit eV), V-Modell XT - Version 2.4, 2024, verfügbar unter [https://www.cio.bund.de/Webs/CIO/DE/digitaler-wandel/Achitekturen_und_Standards/V_modell_xt/v_modell_xt-node.html](https://www.cio.bund.de/Webs/CIO/DE/digitaler-wandel/Achitekturen_und_Standards/V_modell_xt/v_modell_xt-node.html), zuletzt abgerufen am 11. Januar 2024.

[^EfABetrieb]: EfA-Mindestanforderungen Betrieb, verfügbar unter https://docs.fitko.de/fit/policies/efa-mindestanforderungen-betrieb/, zuletzt abgerufen am 16. September 2026.


<!---Self Assessment: This section is reserved for questions for the self assessment. The content of this block will not be displayed in the PDF.

###### Führen Sie Ihre Planung methodengestützt durch? [Planung, Methode] ######
 1. Beachten Sie Praxisleitfäden bei der Planung? [Praxisleitfaden]
     1. Beachten Sie den Praxisleitfaden Projektmanagement für die öffentliche Verwaltung? [Projektmanagement]
 2. Berücksichtigen Sie das Organisationshandbuch bei der Planung von Organisationsprojekten? [Organisationshandbuch, Projekt]
     1. Machen Sie eine Personalbedarfsermittlung? [Personalbedarf, Personalbedarfsermittlung]
     2. Machen Sie eine Aufgabenkritik/ Aufgabenplanung? [Aufgabe, Aufgabenkritik, Aufgabenplanung]
     3. Nutzen Sie Methoden zur Aufgabenbeschreibung? [Aufgabe, Aufgabenbeschreibung]
     4. Nutzen Sie Methoden zur Aufgabenvisualisierung? [Aufgabe, Aufgabenvisualisierung]
 3. Verwenden Sie Projektmanagementmethoden? [Projekt, Projektmanagement]
     1. Setzen Sie lineare/ sequentielle PM-Rahmenwerke ein (insb. V-Modell XT, V-Modell XT Bund)? []
     2. Setzen Sie agile/ evolutionäre PM-Rahmenwerke ein (insb. Scrum, Kanban, XP, RUP)? [Agilität]
     3. Setzen Sie Methoden für Großprojekt oder Programme ein (insb. S-O-S-Methode)? [Großprojekt, Programm]
 4. Verwenden Sie IT-Rahmenplanung zur Planung Ihrer IT-Haushaltsmittel? [IT-Rahmenplanung, Haushalt, IT-Haushaltsmittel]
     1. Pflegen Sie ein IT-Rahmenkonzept? [IT-Rahmenkonzept]
     2. Führen Sie ein IT-Bestandsverzeichnis? [IT-Bestandsverzeichnis]

--->


<!---Controlling: This section is reserved for key figures and dashboard issues. The content of this block will not be displayed in the PDF.

Kennzahlen für Controlling, konkrete Erhebung muss an anderer Stelle erfolgen

--->


<!---Tags: This section is reserved for tags of the directive. The content of this block will not be displayed in the PDF.

 - xy1
 - xy2
 - ...

--->


<!---Issues: This section is reserved for open issues and remarks of the authors. The content of this block will not be displayed in the PDF.

--->

<!-- ===== Datei: dokument/2_Architekturvorgaben/2_2_Geschaeftliche_Vorgaben/GV-05_Prozessmanagement.md ===== -->

##### ID: V-9016-R04
#### GV-05 Prozessmanagement

###### Prozessmanagement **muss** standardisiert etabliert, Prozessmodelle **müssen** auf standardisierten Notationen aufbauen und spezifische Austauschformate verwenden.

**Regeln der Nationalen Architekturrichtlinie**

 1. Prozessmodelle **müssen** auf standardisierten Normen aufsetzen (u.a. DIN SPEC 90158[^DIN-90158])
 2. Bei der Modellierung **müssen** *Muster- und Referenzprozesse* (Prozesstemplates) beachtet werden.
 3. Bei der Modellierung von Verwaltungsleistungen **soll** das *Föderale Informationsmanagement* verwendet werden (FIM[^FITKO-FIM]).
 4. Bei der Modellierung **müssen** *Modellierungssprachen* und *Notationen* verwendet werden (u.a. BPMN 2.0[^OMG-BPMN], CMMN 1.1[^OMG-CMMN], DMN 1.2[^OMG-DMN], UML 2.5[^OMG-UML], Archimate 3.2[^OpenGroup-ArchiMate]).
 5. Modelle **müssen** über *Austauschformate* wiederverwendbar sein (u.a. XProzess2[^GKFIM-XProzess]).

<!---Further rules: Bitte ergänzen Sie spezifizierende Regeln hier in dem folgenden Format.

**Weitere Regeln**

x. Regel...
y. Regel...

--->
**Föderale Ergänzung**

 6. Bei der Modellierung von Verwaltungsleistungen **muss** das Föderale Informationsmanagement verwendet werden (FIM).
 7. Antragsbearbeitende Behörden MÜSSEN ihre Zuständigkeits- und Onlinedienst-Informationen (Behördenbezeichnung, Ortsangaben etc.) mittels der im Land etablierten FIM-Redaktionssysteme pflegen und eine Übertragung dieser Informationen an den Portalverbund (Sammlerdienst des PVOG) sicherstellen, damit Online-Dienste über den Portalverbund auffindbar sind und Fachverfahren maschinenlesbar adressiert werden können (vgl. [TV-02](../2_4_Technische_Vorgaben/TV-02_Schnittstellen.md)).
 8. Antragsbearbeitende Behörden SOLLEN Statusinformationen zu laufenden Verwaltungsvorgängen und Bescheide gemäß § 9 OZG mit Einwilligung der Nutzer:in rechtssicher und digital an antragstellende natürliche und juristische Personen übermitteln.

**Begründung**

 - Die Prozesse sollen erhoben, dargestellt, bewertet und verbessert werden.
 - Nach § 3 Absatz 3 EGovG[^BGBl-EGovG] sollen Behörden allgemeine Leistungsinformationen in standardisierter Form bereitstellen.
 - Dies beinhaltet auch die Prozessdokumentation.
 - Zudem gelten der Beschluss 2016/29[^ITPLR-FIM] des IT-Planungsrats zur Etablierung von FIM als Anwendung bzw. Produkt des IT-Planungsrats und der Beschluss 2019/01[^ITPLR-OZG] des IT-Planungsrats zur Nutzung von FIM im Rahmen von OZG.
 - Mit vollständig modellierten Prozessen lassen sich Entscheidungen bezüglich der IT-Ausrichtung und der Anpassung organisatorischer Rahmenbedingungen schneller und effizienter treffen.
 - Die aufgeführten Vorgaben sind Standards in Lehre und Forschung und sind erprobt und verlässlich.
 - Die Verwendung gemeinsamer Konventionen und Standards in Bezug auf die Modellierung fördert darüber hinaus die Austauschbarkeit der Ergebnisse und schafft damit Synergien z. B. durch gemeinsame Prozessbibliotheken.
 - Um einen reibungslosen Austausch von Prozessmodellen über verschiedene Nutzende, IT-Anwendungen und Behörden zu ermöglichen, ist es notwendig, Austauschformate zu definieren. Durch die Nutzung von einheitlichen, offenen Austauschformaten können Prozessmodelle ohne Abhängigkeiten zu Herstellern oder Technologien ausgetauscht werden.
 - Laut Beschluss des IT-Planungsrats 2019/14[^ITPLR-XProzess] ist dafür der Standard XProzess zu verwenden.

**Abhängigkeiten**

 - [AV-02 Interoperabilität](../2_1_Allgemeine_Vorgaben/AV-02_Interoperabilitaet.md)

**Implikationen**

 1. Da bis 2025 in den von der IT-Konsolidierung betroffenen Bereichen von den zentralen IT-Dienstleistern jeweils nur noch maximal zwei Basisdienste bzw. Querschnittsdienste für gleiche Funktionalitäten bereitgestellt werden sollen, enthält das IT-Rahmenkonzept 2023 das Projekt „Prozessmanagementtool“.
 2. Den entsprechenden Modellierern müssen geeignete IT-Anwendungen und Schulungen zur Verfügung gestellt werden.
 3. Die genutzten IT-Anwendungen müssen die entsprechenden Austauschformate unterstützen und geeignete Schnittstellen bereitstellen.



<!---DirectiveTextEnd--->


[^DIN-90158]: Deutsches Institut für Normung e. V., DIN SPEC 90158:2017-08 - Handlungsleitfaden für ein strategisches und operatives Prozessmanagement in der öffentlichen Verwaltung, 2017, verfügbar unter [https://www.dinmedia.de/de/technische-regel/din-spec-90158/273163811](https://www.dinmedia.de/de/technische-regel/din-spec-90158/273163811), zuletzt abgerufen am 21. August 2024.

[^FITKO-FIM]: Föderale IT-Kooperation, Föderales Informationsmanagement, 2024, verfügbar unter [https://fimportal.de/](https://fimportal.de/), zuletzt aufgerufen am 21. August 2024.

[^GKFIM-XProzess]: Geschäfts- und Koordinierungsstelle Föderales Informationsmanagement - Baustein Prozesse (GK_FIM), XProzess - Version 2.0.1, 2024, verfügbar unter [https://www.xrepository.de/details/urn:xoev-de:mv:em:standard:xprozess](https://www.xrepository.de/details/urn:xoev-de:mv:em:standard:xprozess), zuletzt aufgerufen am 21. August 2024.

[^ITPLR-FIM]: IT-Planungsrat, Beschluss Nr. 2016/29 vom 13. Oktober 2016 - Steuerungsprojekt Förderales Informationsmanagement (FIM), 2016, verfügbar unter [https://www.it-planungsrat.de/beschluss/beschluss-2016-29](https://www.it-planungsrat.de/beschluss/beschluss-2016-29), zuletzt abgerufen am 14. März 2024.

[^ITPLR-OZG]: IT-Planungsrat, Beschluss Nr. 2019/01 vom 12. März 2019 -  OZG-Umsetzung (Digitalisierung von Verwaltungsleistungen), 2019, verfügbar unter [https://www.it-planungsrat.de/beschluss/beschluss-2019-01](https://www.it-planungsrat.de/beschluss/beschluss-2019-01), zuletzt abgerufen am 14. März 2024.

[^ITPLR-XProzess]: IT-Planungsrat, Beschluss Nr. 2019/14 vom 12. März 2019 - XÖV-Standard für FIM: XProzess, 2019, verfügbar unter [https://www.it-planungsrat.de/beschluss/beschluss-2019-14](https://www.it-planungsrat.de/beschluss/beschluss-2019-14), zuletzt abgerufen am 14. März 2024.

[^OMG-BPMN]: Object Management Group, Business Process Model and Notation - Version 2.0.2, 2014, verfügbar unter [https://www.omg.org/spec/BPMN](https://www.omg.org/spec/BPMN), zuletzt abgerufen am 21. August 2024.

[^OMG-CMMN]: Object Management Group, Case Management Model and Notation - Version 1.1, 2016, verfügbar unter [https://www.omg.org/spec/CMMN/](https://www.omg.org/spec/CMMN/), zuletzt abgerufen am 21. August 2024.

[^OMG-DMN]: Object Management Group, Decision Model and Notation - Version 1.5, 2024, verfügbar unter [https://www.omg.org/spec/DMN/](https://www.omg.org/spec/DMN/), zuletzt abgerufen am 21. August 2024.

[^OMG-UML]: Object Management Group, Unified Modeling Language - Version 2.5.1, 2017, verfügbar unter [https://www.omg.org/spec/UML/](https://www.omg.org/spec/UML/), zuletzt abgerufen am 21. August 2024.

[^OpenGroup-ArchiMate]: The Open Group, ArchiMate® 3.2 Specification, 2023, verfügbar unter [https://pubs.opengroup.org/architecture/archimate3-doc/](https://pubs.opengroup.org/architecture/archimate3-doc/), zuletzt aufgerufen am 21. August 2024.


<!---Self Assessment: This section is reserved for questions for the self assessment. The content of this block will not be displayed in the PDF.

###### Modellieren Sie Ihre Geschäftsprozesse? [Prozess, Geschäftsprozess, Modellierung] ######
 1. Managen Sie Ihren Geschäftsprozess standardisiert? [Standard]
     1. Beachten Sie DIN SPEC 90158? []
 2. Beachten Sie bei der Modellierung die Muster- und Referenzprozesse? [Muster, Referenz]
     1. Haben Sie Prozesstemplates? [Template]
 3. Verwenden Sie bei der Modellierung von Verwaltungsleistungen das FIM? [Verwaltungsleistung, Föderal]
     1. Nutzen Sie das FIM-Portal? []
 4. Verwenden Sie Modellierungssprachen und Notationen? [Modellierungssprache, Notation]
     1. Verwenden Sie BPMN 2.0? []
     2. Verwenden Sie CMMN 1.1? [Fall]
     3. Verwenden Sie DMN 1.2? [Entscheidung]
     4. Verwenden Sie UML 2.5? [Anwendungsfall]
     5. Verwenden Sie Archimate 3.2? [Architektur]
     6. Verwenden Sie Wertschöpfungskettendiagramme (WKD)? [Wertschöpfungskette]
 5. Wiederverwenden Sie Modelle?? [Modell]
     1. Verwenden Sie XProzess 2? []

--->


<!---Controlling: This section is reserved for key figures and dashboard issues. The content of this block will not be displayed in the PDF.

Kennzahlen für Controlling, konkrete Erhebung muss an anderer Stelle erfolgen

--->


<!---Tags: This section is reserved for tags of the directive. The content of this block will not be displayed in the PDF.

 - xy1
 - xy2
 - ...

--->


<!---Issues: This section is reserved for open issues and remarks of the authors. The content of this block will not be displayed in the PDF.

--->

<!-- ===== Datei: dokument/2_Architekturvorgaben/2_2_Geschaeftliche_Vorgaben/GV-06_Daten-Governance.md ===== -->

##### ID: V-9081-R03
#### GV-06 Daten-Governance

###### Die Daten-Governance soll ausgebaut werden.

**Regeln der Nationalen Architekturrichtlinie**

 1. Die Daten-Governance **soll** den Rahmen für einen effektiven und effizienten Umgang mit Daten legen und bildet somit die Grundlage für eine *datenorientierte* Organisation in der öffentlichen Verwaltung.
 2. Für die Daten-Governance **sollen** *Richtlinien und Regeln* (z.B. Hausanordnungen) sowie anzuwendende *Standards* festgelegt sein.
 3. Die Daten-Governance **soll** *Rollen und Verantwortlichkeiten* definieren.
 4. In der Daten-Governance **sollen** *Verhaltensregeln*, *Prozesse* und *Best-Practices* aufgestellt sein.

**Begründung**

 - Der Ausbau der Daten-Governance ist ein wesentlicher Bestandteil zur Steigerung von Datenkompetenzen, zum Umgang mit Daten, zu datenbasierten Entscheidungsprozessen und zum Aufbau von Datenökosystemen, wodurch gleichzeitig datenorientierte Innovationen innerhalb des bestehenden Rechtsrahmens ermöglicht werden.

 - Gemäß dem Vorschlag der Europäischen Kommission für einen gemeinsamen europäischen Data Governance Act[^EU-DGA] soll die Gewährleistung von Datenzugangsneutralität, Übertragbarkeit und Interoperabilität von Daten sowie die Vermeidung von Lock-in-Effekten sichergestellt werden, welches für die Schaffung eines europäischen Datenraumes berücksichtigt werden soll.

**Abhängigkeiten**

 - [AV-04 Datenbasiertes Handeln](../2_1_Allgemeine_Vorgaben/AV-04_Datenbasiertes_Handeln.md)  
 - [FV-05 Information und Daten](../2_3_Funktionale_Vorgaben/FV-05_Information_und_Daten.md)
 - [TV-05 Entwicklung](../2_4_Technische_Vorgaben/TV-05_Entwicklung.md)

**Implikationen** 

 1. Bei der Einführung einer Daten-Governance sind auch Vorgaben für die Datenqualität zu berücksichtigen.
 2. Für die Etablierung, Weiterentwicklung und Einhaltung einer Daten-Governance werden Ressourcen benötigt.
 3. Bei der Überprüfung bestehender und der Einführung zukünftiger datengestützter Leistungsangebote sind die in der Daten-Governance festgelegten Rahmenbedingungen zu beachten.


<!---DirectiveTextEnd--->


[^EU-DGA]: Das Europäische Parlament und der Rat, Verordnung (EU) 2022/868 vom 30. Mai 2022 über europäische Daten-Governance und zur Änderung der Verordnung (EU) 2018/1724 (Daten-Governance-Rechtsakt), 2022, verfügbar unter [https://eur-lex.europa.eu/legal-content/DE/TXT/?uri=CELEX:32022R0868](https://eur-lex.europa.eu/legal-content/DE/TXT/?uri=CELEX:32022R0868), zuletzt abgerufen am 12. März 2024.


<!---Self Assessment: This section is reserved for questions for the self assessment. The content of this block will not be displayed in the PDF.

###### Gestalten Sie Ihre Organisation aus? [Organisation] ######
 1. Arbeitet Ihre Organisation datenorientiert? [Daten]
     1. Haben Sie einen Überblick über die generierten und verwendeten Daten? [Datengenerierung, Datennutzung]
 2. Sind Richtlinien, Regel und Standards für die Organisation festgelegt? [Richtlinie, Regel, Standard]
     1. Haben Sie Hausanordnungen? [Hausanordnung]
     2. Haben Sie Dienstvereinbarungen? [Dienstvereinbarung]
 3. Definieren Sie Rollen und Verantwortlichkeiten in der Organisation? [Rolle, Verantwortung]
     1. Haben Sie Rollen definiert? []
     2. Haben Sie Verantwortlichkeiten definiert? []
     3. Haben Sie RACI/ RASCI Matrizen? []
 4. Stellen Sie Verhaltensregeln, Prozesse und Best Practices auf? [Verhalten, Regel, Prozess, Best Practice]
     1. Haben Sie Verhaltensregeln aufgestellt? []
     2. Haben Sie Prozesse aufgestellt? []
     3. Haben Sie Best Practices aufgestellt? []

--->


<!---Controlling: This section is reserved for key figures and dashboard issues. The content of this block will not be displayed in the PDF.

Kennzahlen für Controlling, konkrete Erhebung muss an anderer Stelle erfolgen

--->


<!---Tags: This section is reserved for tags of the directive. The content of this block will not be displayed in the PDF.

 - xy1
 - xy2
 - ... 

--->


<!---Issues: This section is reserved for open issues and remarks of the authors. The content of this block will not be displayed in the PDF.

--->

{{< pagebreak >}}

<!-- ===== Datei: dokument/2_Architekturvorgaben/2_3_Funktionale_Vorgaben/FV-01_Nutzungs-_und_Leistungsverpflichtung.md ===== -->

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


<!---DirectiveTextEnd--->


[^ITRAT-WiBe]: Rat der IT-Beauftragten der Ressorts, Beschluss Nr. 2015/3 vom 19. Februar 2015 (WiBe-Fachkonzept) - Version 5.0, 2015, verfügbar unter [https://www.cio.bund.de/SharedDocs/downloads/Webs/CIO/DE/digitale-loesungen/it-beschaffung/wirtschaftlichkeitsbetrachtung/wibe5-0/wibe-fachkonzept-5-0.pdf?__blob=publicationFile&v=4](https://www.cio.bund.de/SharedDocs/downloads/Webs/CIO/DE/digitale-loesungen/it-beschaffung/wirtschaftlichkeitsbetrachtung/wibe5-0/wibe-fachkonzept-5-0.pdf?__blob=publicationFile&v=4), zuletzt abgerufen am 21. August 2024.

[^XBezahldienste]: Standard XBezahldienste, verfügbar unter [https://docs.fitko.de/xbezahldienste/](https://docs.fitko.de/xbezahldienste/), zuletzt abgerufen am 23. März 2026.



<!---Self Assessment: This section is reserved for questions for the self assessment. The content of this block will not be displayed in the PDF.

###### Halten Sie die Verpflichtung zur Nutzung und Leistung ein? [Nutzung, Leistung, Verpflichtung] ######
 1. Nutzen Sie Dienste der Dienstekonsoliderung Bund? [Dienst]
     1. Nutzen Sie die Dienste im definiertem Funktionsumfang gem. Steckbriefen? [Funktionsumfang, Steckbrief]
     2. Nutzen Sie die Dienste im definierten Produktumfang gem. Produktkatalog/ Warenkorb? [Produktumfang, Produktkatalog, Warenkorb]
 2. Legen Sie Basis-, Querschnitts- und Infrastruktur-IT fest (IT-Rahmenarchitektur)? [Basis, Querschnitt, Infrastruktur, BQI, Rahmenarchitektur]
     1. Haben Sie die betroffenen Aufgaben festgelegt? [Aufgabe]
     2. Haben Sie die Dienste festgelegt? [Dienst]
     3. Haben Sie die IT-Lösungen/ Produkte festgelegt? [IT-Lösung, Produkt]
 3. Haben Sie die Wirtschaftlichkeit nachgewiesen? [Wirtschaftlichkeit]
     1. Haben Sie eine Wirtschaftlichkeitsbetrachtung durchgeführt? [Wirtschaftlichkeitsbetrachtung, WiBe]
     2. Haben Sie eine aktuelle Wirtschaftlichkeitsbetrachtung? [Aktualität]

--->


<!---Controlling: This section is reserved for key figures and dashboard issues. The content of this block will not be displayed in the PDF.

Kennzahlen für Controlling, konkrete Erhebung muss an anderer Stelle erfolgen

--->


<!---Tags: This section is reserved for tags of the directive. The content of this block will not be displayed in the PDF.

 - xy1
 - xy2
 - ...

--->


<!---Issues: This section is reserved for open issues and remarks of the authors. The content of this block will not be displayed in the PDF.

--->

<!-- ===== Datei: dokument/2_Architekturvorgaben/2_3_Funktionale_Vorgaben/FV-02_Dienste-_und_Schnittstellenbeschreibung.md ===== -->

##### ID: V-9025-R04
#### FV-02  Dienste- und Schnittstellenbeschreibung

###### Die Beschreibung von Diensten und Schnittstellen **muss** *standardisiert* dokumentiert sein.

**Regeln der Nationalen Architekturrichtlinie**

 1. Die Beschreibung von Dienten und Schnittstellen **muss** spezifisch hinsichtlich *Utility* (Funktions- und Leistungsumfang), *Warranty* (Leistungsqualität) und *Service Design Aspekten* (u.a. Organisation, technischer Aufbau) gestaltet sein.
 2. Die Beschreibung von Diensten und Schnittstellen **muss** vorhandene *Regelungen* und *Templates* (u.a. Steckbriefe, Muster) berücksichigen.
 3. Die Beschreibung von Schnittstellen **muss** *Ein- und Ausgabeparameter* sowie *Verhalten* detailliert umfassen.
 4. Die Beschreibung **muss** *alle* Funktionen und Schnittstellen umfassen (vollumfänglich, keine versteckten und undokumentierten).

**Begründung**

 - Sowohl die Merkmale eines Dienstes aus Kundinnen- und Kunden- bzw. Nutzendensicht (Utility, Warranty, Schnittstellen) als auch aus Dienstleistersicht (Service Design Aspekte, Schnittstellen) sind für die Modularisierung, die lose Koppelung, die Interoperabilität und die Reduzierung der Komplexität entscheidend. 
 - Weiterhin kann eine effektive Zugriffskontrolle und -steuerung nur dann etabliert werden, wenn sämtliche Schnittstellen und Funktionen bekannt sind. 
 - Die Sicherheit wird gestärkt, da keine versteckten Funktionen bestehen.

**Abhängigkeiten**

 - [GV-05 Prozessmanagement](../2_2_Geschaeftliche_Vorgaben/GV-05_Prozessmanagement.md)

**Implikationen**

 1. Es sind übergreifende Vorgaben für die Dokumentation von Diensten und Schnittstellen festzulegen.
 2. Diese Vorgaben für die standardisierte Dokumentation sind bei Entwurf, Entwicklung und Bereitstellung von Diensten zu berücksichtigen.


<!---DirectiveTextEnd--->


<!---Self Assessment: This section is reserved for questions for the self assessment. The content of this block will not be displayed in the PDF.

###### Sind Ihre Beschreibungen von Diensten und Schnittstellen standardisiert? [Beschreibung, Dokumentation, Dienst, Schnittstelle, Standard] ######
 1. Ist Ihre Beschreibung von Diensten und Schnittstellen spezifisch gestaltet? []
     1. Haben Sie die Utility beschrieben (Funktions-/ Leistungsumfang? [Funktionsumfang, Leistungsumfang, Utility]
     2. Haben Sie die Warranty beschrieben (Leistungsqualität)? [Leistungsqualität, Warranty]
     3. Haben Sie die Service Design Aspekte beschrieben (u.a. Organisation, technischer Aufbau)? [Service Design, Organisation, Technik]
 2. Berücksichtigt Ihre Beschreibung vorhandene Regelungen und Templates? [Regel, Template]
     1. Haben Sie Regelungen berücksichtigt? []
     2. Haben Sie Templates, Muster berücksichtigt? [Muster]
     3. Haben Sie Leitfäden, Best Practices berücksichtigt? [Leitfaden, Best Practice]
 3. Detaillieren Sie die Beschreibung von Schnittstellen? []
     1. Haben Sie die Ein- und Ausgabeparamenter beschrieben? [Eingabeparameter, Ausgabeparameter]
     2. Haben Sie das Verhalten beschrieben? [Verhalten]
 4. Haben Sie alle Funktionen und Schnittstellen beschrieben? [Funktion]
     1. Stellen Sie die vollumfängliche Dokumentation von Funktionen und Schnittstellen sicher? [] 
     2. Haben Sie alle Funktionen beschrieben? []
     3. Haben Sie alle Schnittstellen beschrieben? []
     4. Haben Sie keine versteckten Funktionen und Schnittstellen? []

--->


<!---Controlling: This section is reserved for key figures and dashboard issues. The content of this block will not be displayed in the PDF.

Kennzahlen für Controlling, konkrete Erhebung muss an anderer Stelle erfolgen

--->


<!---Tags: This section is reserved for tags of the directive. The content of this block will not be displayed in the PDF.

 - xy1
 - xy2
 - ... 

--->


<!---Issues: This section is reserved for open issues and remarks of the authors. The content of this block will not be displayed in the PDF.

--->

<!-- ===== Datei: dokument/2_Architekturvorgaben/2_3_Funktionale_Vorgaben/FV-05_Information_und_Daten.md ===== -->

##### ID: V-9040-R04
#### FV-05 Information und Daten

###### Information und Daten **sollen** standardisiert *beschrieben*, *ausgetauscht*, *gemanagt* und *bereitgestellt* werden.

**Regeln der Nationalen Architekturrichtlinie**

 1. Informationen und Daten (inklusive Metadaten) **sollen** anhand einheitlicher *Standards*, *Formate* und *Zeichensätze* beschrieben, verlinkt und ausgetauscht werden (u.a. FAIR[^SD-FAIR]).
 2. Informationen und Daten **sollen** für die Nutzung hinsichtlich *Kosten* und *Aufwand* bewertet werden.
 3. Informationen und Daten **sollen** einheitlich *gemanagt* (insbesondere Erhebung, Analyse, Verarbeitung, Speicherung, Archivierung, Löschung, Nutzung) werden.
 4. Daten **müssen** zum elektronischen Abruf öffentlich *bereitgestellt* werden (EGovG[^BGBl-EGovG], Sunlight[^GD-ODP]).
 5. Die öffentliche Bereitstellung von Daten **muss** anhand § 12a – Gesetz zur Förderung der elektronischen Verwaltung erfolgen.

**Föderale Ergänzung**

6. Verwaltungsverfahren MÜSSEN strukturierte Datenmodelle (z.B. für Antragsdaten, Bescheiddaten, Nachweise) einsetzen.
7. Wo Anwendungsfälle ohne existierende standardisierte Datenmodelle aufgefunden werden, MÜSSEN diese in Standardisierungsprozessen behördenübergreifend harmonisiert werden und - sofern vorhanden - auf nationale und/oder europäische Datenmodelle aufsetzen.
8. Strukurierte Datenmodelle SOLLEN einem Standard folgen (z.B. gemäß eines XÖV-Standards, nach FIM-Methodik oder in einem Linked-Data-Format).
9. Online-Dienste MÜSSEN strukturierte Antragsdaten über eine automatisierte Schnittstelle bereitstellen, damit diese von Fachverfahren automatisch verarbeitet werden können.
10. Onlinedienste SOLLEN für Fachbehörden, welche keine Fachverfahren einsetzen, aus den Antragsdaten zusätzlich eine menschenlesbare PDF-Datei erzeugen.

**Begründung**

 - Der Einsatz von einheitlichen Austauschformaten erleichtert die Kooperation der beteiligten Organisationen.
 - Damit geht eine höhere Effektivität in der Aufgabenerfüllung der Behörden einher.
 - Der Einsatz von standardisierten Zeichensätzen und -kodierungen erleichtert die Kooperation der beteiligten Organisationen, insbesondere bei der Erfassung von Namen zur korrekten Identifikation von Personen.
 - Damit geht eine höhere Effektivität in der Aufgabenerfüllung der Behörden einher.

 - Die einheitliche Abbildung von Metadaten in verschiedenen Kontexten erleichtert die automatisierte Zuordnung und Auswertung von Metadaten.

 - Fast alle Behörden arbeiten mit Daten, die einen räumlichen Bezug aufweisen (Geodaten).
 - Das Architekturkonzept der GDI-DE stellt insbesondere unter Beachtung der gesetzlichen Pflichten sicher, dass gängige Standards im Geoinformationswesen einheitlich und kompatibel innerhalb der Verwaltung in Deutschland angewendet werden können.

 - Nur durch eine konsequente Umsetzung der organisationsinternen Regelungen hinsichtlich des Umgangs mit Daten können die sich daraus ergebenden Mehrwerte, wie z. B. die Steigerung der Datenqualität und das Treffen datengestützter Entscheidungen, voll ausgeschöpft werden.
 - Zudem ermöglicht das operative Datenmanagement die Betrachtung von Daten hinsichtlich ihres gesamten Lebenszyklus.
 - Die (semantische) Verknüpfung von Daten mittels Linked Data erhöht die Verwendbarkeit der Daten und fördert unter anderem die Möglichkeit des Einsatzes im Rahmen von Anwendungen der Künstlichen Intelligenz.

 - Open Data fördert ein offenes Regierungs- und Verwaltungshandeln und stärkt die Ziele aus der europäischen Datenstrategie[^KOM-DS] wie z. B. der Aufbau eines gemeinsamen Daten-Ökosystems, die verstärkte Datennachnutzung, die Innovationsförderung und die Stärkung des Wirtschaftsstandorts Deutschland.
 - Das E-Government-Gesetz[^BGBl-EGovG] und Datennutzungsgesetz[^BGBl-DNG], bilden die Grundlage und Verpflichtung für die Bereitstellung von offenen Verwaltungsdaten und im Grundsatz auch von Forschungsdaten.
 - Die Bereitstellung offener Verwaltungsdaten durch den formalen Austauschstandard für offene Verwaltungsdaten DCAT-AP.de im nationalen Metadatenportal GovData erleichtert den Datenzugang auf sämtlichen Verwaltungsebenen und unterstützt gleichzeitig den Aufbau eines europäischen Datenbinnenmarktes, ein Ziel aus der Europäischen Datenstrategie[^KOM-DS], indem die Daten in das Europäische Metadatenportal (EDP) überführt werden.

**Abhängigkeiten**

 - [AV-04 Datenbasiertes Handeln](../2_1_Allgemeine_Vorgaben/AV-04_Datenbasiertes_Handeln.md)
 - [AV-09 Souveränität](../2_1_Allgemeine_Vorgaben/AV-09_Souveraenitaet.md)
 - [GV-06 Daten-Governance](../2_2_Geschaeftliche_Vorgaben/GV-06_Daten-Governance.md)
 - [TV-05 Entwicklung](../2_4_Technische_Vorgaben/TV-05_Entwicklung.md)

**Implikationen**

 1. Für die Umsetzung der Vorgabe ist die regelmäßige Prüfung der Mindestanforderungen von genutzten Austauschformaten zu berücksichtigen.
 2. Für eine Nutzung von Geodaten und Geodatendiensten sind u. U. Änderungen bei den Einstellungen in Grundanwendungen wie z. B. im Browser notwendig.
 3. Eine Nichtumsetzung der verbindlichen Vorgaben aus den europäischen INSPIRE-Regelungen kann zu einem Vertragsverletzungsverfahren seitens der Europäischen Kommission gegenüber der Bundesrepublik Deutschland führen.
 4. Die bei der Umsetzung gemachten Erfahrungen sind bei der Weiterentwicklung der Regelungen zu beachten.
 5. Es ist zu beachten, dass schutzbedürftige Daten entsprechend ihres Schutzbedarfs veröffentlicht werden.
 6. Es ist zu beachten, dass keine personenbezogenen Daten für einen unberechtigten Empfängerkreis veröffentlicht werden.
 7. Die Einführung und Befolgung von funktionalen und organisatorischen Strukturen und Prozessen zur öffentlichen Bereitstellung von Daten sind wichtige Bausteine zur Einhaltung der Vorgabe.
 8. Die öffentliche Bereitstellung der Daten sollte bereits bei der Datenerhebung mit dem „Open by default“-Prinzip beachtet werden.


<!---DirectiveTextEnd--->

[^BGBl-DNG]: Bundesgesetzblatt - Bundesministerium der Justiz, Datennutzungsgesetz vom 16. Juli 2021 (BGBl. I S. 2941f. und 4114), 2021, verfügbar unter [https://www.gesetze-im-internet.de/dng/](https://www.gesetze-im-internet.de/dng/), zuletzt abgerufen am 14. März 2024.

[^BGBl-EGovG]: Bundesgesetzblatt - Bundesministerium der Justiz, E-Government-Gesetz vom 25. Juli 2013 (BGBl. I S. 2749) zuletzt geändert durch Artikel 2 des Gesetzes vom 19. Juli 2024 (BGBl. 2024 I Nr. 245) , verfügbar unter [http://www.gesetze-im-internet.de/egovg/EGovG.pdf](http://www.gesetze-im-internet.de/egovg/EGovG.pdf), zuletzt abgerufen am 30. Januar 2024.


[^GD-ODP]: GovData, Die zehn Open-Data-Kriterien der Sunlight-Foundation, 2014, verfügbar unter [https://www.govdata.de/documents/10156/18448/GovData_Open-Data-Kriterien_der_Sunlight_Foundation.pdf/dca8fea0-8e04-4de0-8531-2bc3e8d4abc0](https://www.govdata.de/documents/10156/18448/GovData_Open-Data-Kriterien_der_Sunlight_Foundation.pdf/dca8fea0-8e04-4de0-8531-2bc3e8d4abc0), zuletzt abgerufen am 14. März 2024.

[^KOM-DS]: Europäische Kommission, Eine europäische Datenstrategie - Die EU zum Vorbild für eine digitale Gesellschaft machen, 2024, verfügbar unter [https://ec.europa.eu/info/strategy/priorities-2019-2024/europe-fit-digital-age/european-data-strategy_de](https://ec.europa.eu/info/strategy/priorities-2019-2024/europe-fit-digital-age/european-data-strategy_de), zuletzt abgerufen am 14. März 2024.

[^SD-FAIR]: Scientific Data, The FAIR Guiding Principles for scientific data management and stewardship, 2016, verfügbar unter [https://www.nature.com/articles/sdata201618](https://www.nature.com/articles/sdata201618), zuletzt abgerufen am 14. März 2024.


<!---Self Assessment: This section is reserved for questions for the self assessment. The content of this block will not be displayed in the PDF.

###### Werden Informationen standardisiert beschrieben, ausgetauscht, gemanagt und bereitgestellt? [Information, Daten, Standard, Austausch, Datenaustausch, Datenmanagement, Datenbereitstellung] ######
 1. Beschreiben, verlinken und tauschen Sie Ihre Informationen und Daten standardisiert aus? [Linked Data]
     1. Nutzen Sie einheitliche Datenstandards? []
     2. Nutzen Sie einheitliche Datenformate? [Format, Datenformat]
     3. Nutzen Sie einheitliche Zeichensätze? [Zeichensatz]
     4. Orientieren Sie sich an den FAIR-Prinzipien? []
 2. Bewerten Sie die Kosten und den Aufwand Ihrer Informationen und Daten? [Kosten, Aufwand]
     1. Bewerten Sie die Kosten Ihrer Informationen und Daten? []
     2. Bewerten Sie den Aufwand Ihrer Informationen und Daten? []
     3. Stellen Sie den Aufwand und die Kosten Ihrer Informationen und Daten dem Nutzen gegenüber? [Nutzen]
 3. Managen Sie Ihre Informationen und Daten? [Datenmanagement, Informationsmanagement]
     1. Haben Sie einen standardisierten Erhebungsprozess für Informationen und Daten? [Datenerhebung, Prozess]
     2. Haben Sie einen standardisierten Analyseprozess für Informationen und Daten? [Datenanalyse, Prozess]
     3. Haben Sie einen standardisierten Speicherprozess für Informationen und Daten? [Datenspeicherung, Prozess]
     4. Haben Sie einen standardisierten Verarbeitungsprozess für Informationen und Daten? [Datenverarbeitung, Prozess]
     5. Haben Sie einen standardisierten Archivierungsprozess für Informationen und Daten? [Datenarchivierung, Prozess]
     6. Haben Sie einen standardisierten Löschprozess für Informationen und Daten? [Datenlöschen, Prozess]
     7. Haben Sie einen standardisierten Nutzungsprozess für Informationen und Daten? [Datennutzung, Prozess]
 4. Stellen Sie Ihre Daten elektronisch öffentlich bereit? [Offenheit]
     1. Stellen Sie Daten gem. EGovG bereit? []
     2. Stellen Sie Daten nach den Sunlight-Prinzipien bereit? []

--->


<!---Controlling: This section is reserved for key figures and dashboard issues. The content of this block will not be displayed in the PDF.

Kennzahlen für Controlling, konkrete Erhebung muss an anderer Stelle erfolgen

--->


<!---Tags: This section is reserved for tags of the directive. The content of this block will not be displayed in the PDF.

 - xy1
 - xy2
 - ...

--->


<!---Issues: This section is reserved for open issues and remarks of the authors. The content of this block will not be displayed in the PDF.

--->

<!-- ===== Datei: dokument/2_Architekturvorgaben/2_3_Funktionale_Vorgaben/FV-07_Gestaltung.md ===== -->

#### FV-07 Gestaltung

###### Die Gestaltung staatlicher Angebote **muss** ein über Bund, Länder und Kommunen hinweg einheitliches Erscheinungsbild gewährleisten.

**Regeln der Nationalen Architekturrichtlinie**

keine

<!---Further rules: Bitte ergänzen Sie spezifizierende Regeln hier in dem folgenden Format.

**Weitere Regeln**

x. Regel...
y. Regel...

--->
**Föderale Ergänzung**

1. Übergreifende Angebote von Bund, Ländern und Kommunen (inkl. Online-Dienste) MÜSSEN das KERN-Designsystem inkl. dem KERN[^KERN] Markenkonzept[^KERN-Markenkonzept] nutzen.
2. Übergreifende Angebote von Bund, Ländern und Kommunen (inkl. Online-Dienste) MÜSSEN die Kopfzeile, Bildwortmarke („föderaler Adler“) und den Domain-Namen der Digitalen Dachmarke[^Digitale-Dachmarke] nutzen.
3. Bei der Gestaltung übergreifender Angebote von Bund, Ländern und Kommunen (inkl. Online-Diensten) MÜSSEN die Vorgaben des Servicestandard[^Servicestandard] berücksichtigt werden.
4. Onlinedienste MÜSSEN den Namen und die Kontaktdaten der für die jeweilige Verwaltungsleistung zuständigen Behörde anzeigen und SOLLEN das Wappen/Logo der zuständigen Gebietskörperschaft/Behörde anzeigen, sofern es durch diese hinterlegt wurde.

**Begründung**


**Abhängigkeiten**


**Implikationen**


<!---DirectiveTextEnd--->

[^KERN]: Designsystem KERN [https://www.kern-ux.de/](https://www.kern-ux.de/), zuletzt abgerufen am 23. März 2026.

[^KERN-Markenkonzept]: KERN-Markenkonzept [https://www.kern-ux.de/design-system/branding/anwendung](https://www.kern-ux.de/design-system/branding/anwendung), zuletzt abgerufen am 23. März 2026.

[^Digitale-Dachmarke]: Digitale Dachmarke, verfügbar [auf der Webseite des BMDS](https://bmds.bund.de/service/digitale-dachmarke), zuletzt abgerufen am 23. März 2026.

[^Servicestandard]: Servicestandard, verfügbar unter [https://servicestandard.gov.de/](https://servicestandard.gov.de/), zuletzt abgerufen am 23. März 2026.



<!---Self Assessment: This section is reserved for questions for the self assessment. The content of this block will not be displayed in the PDF.

###### Gewährleisten Sie den Schutz durch Schutzmechanismen? [Sicherheit, Schutz, Schutzmechanismen] ######
 1. Gewährleisten Sie den Schutz von Identitäten? [Identität]
     1. Gewährleisten Sie den Schutz von Identitätsinformationen? [Identitätsinformation]
     2. Gewährleisten Sie den Schutz von identitätsbeschreibenden Attributen (u.a. Benutzer-/Rollenverwaltung)? [Identitätsattribute, Benutzer, Rolle]
     3. Gewährleisten Sie den Schutz von Berechtigungsrichtlinien (u.a. ACL)? [Berechtigungsrichtlinie]
     4. Nutzen Sie dedizierte Schnittstellen für Identitätsinformationen? [Schnittstelle]
     5. Nutzen Sie ein zentrales IAM? [Zugriff, Identitätsmanagement, Zugriffsmanagement]
     6. Nutzen Sie ein SSO (u.a. SAML, ...)? [Single-Sign-On]
 2. Gewährleisten Sie den Zugriffsschutz auf Ressourcen? [Zugriffsschutz, Ressource]
     1. Wird jeder Zugriff auf eine Ressource durch das Access Management geschützt? [Zugriffsmanagement]
     2. Werden die Zugriffe von Administratoren durch das Access Management geschützt? [Administration, Zugriffsmanagement]
 3. Haben Sie ein Informationssicherheitskonzept? [Informationssicherheitskonzept]
     1. Umfasst Ihr Informationssicherheitskonzept alle relevanten Sicherheitsaspekte? []
     2. Aktualisieren Sie Ihr Informationssicherheitskonzept regelmäßig? []
     3. Auditieren Sie Ihr Informationssicherheitskonzept regelmäßig (insbesondere Wirksamkeit, Angemessenheit und Aktualität)? [Audit, Kontinuität, Wirksamkeit, Angemessenheit, Aktualität]
 4. Gewährleisten Sie den Schutzbedarf und die Quality of Service? [Schutzbedarf, Quality of Service]
     1. Haben Sie Schutzbedarf und Quality of Service festgelegt? []
     2. Aktualisieren Sie Ihren Schutzbedarf und Quality of Service regelmäßig? [Kontinuität, Aktualität]
 5. Stellen Sie passfähige Trennungs- und Vertrauensmechanismen sicher? [Trennung, Vertrauen, Trennungsmechanismus, Vertrauensmechanismus]
     1. Haben Sie Mandandentrennung umgesetzt? [Mandant, Mandantentrennung]
     2. Haben Sie Separierung umgesetzt? [Separierung]
     3. haben Sie Segmentierung umgesetzt? [Segmentierung]
     4. Haben Sie sonstige Trennungs- und Vertrauensmechanismen umgesetzt? []
 6. Gewährleisten Sie den Schutz durch aktivierte Sicherheitseinstellungen? [Sicherheitseinstellung]
     1. Nutzen Sie eine definierte Systemgrundkonfiguration? [Systemgrundkonfiguration]
     2. Auditieren Sie die Sicherheitseinstellungen regelmäßig? [Audit, Kontinuität]

--->


<!---Controlling: This section is reserved for key figures and dashboard issues. The content of this block will not be displayed in the PDF.

Kennzahlen für Controlling, konkrete Erhebung muss an anderer Stelle erfolgen

--->


<!---Tags: This section is reserved for tags of the directive. The content of this block will not be displayed in the PDF.

 - xy1
 - xy2
 - ...

--->


<!---Issues: This section is reserved for open issues and remarks of the authors. The content of this block will not be displayed in the PDF.

--->

<!-- ===== Datei: dokument/2_Architekturvorgaben/2_3_Funktionale_Vorgaben/FV-08_Schutz.md ===== -->

##### ID: V-9028-R05
#### FV-08 Schutz

###### Der Schutz von sensiblen Informationen **muss** durch bedarfsgerechte *Schutzmechanismen* gewährleistet werden.

**Regeln der Nationalen Architekturrichtlinie**

 1. Der Schutz **muss** für *Identitätsinformationen* inklusive *identitätsbeschreibender Attribute* (u.a. Rollen) und *Berechtigungsrichtlinien* (u.a. Access Control Policies) gewährleistet werden.
 2. Zum Schutz **muss** jeder *Zugriff* auf Ressourcen durchgängig sichergestellt werden (Access Management).
 3. Zum Schutz **muss** ein *Informationssicherheitskonzept* gemäß BSI Grundschutz erstellt, umgesetzt und regelmäßig auditiert werden.
 4. Zum Schutz **müssen** *Schutzbedarf* und *Quality of Service* von IT-Lösungen und Ressourcen festgelegt, überprüft und gewährleistet werden.
 5. Zum Schutz **müssen** passfähige *Trennungs- und Vertrauensmechanismen* (inklusive Separierung, Segmentierung und Mandantentrennung) sichergestellt werden.
 6. Zum Schutz **müssen** *Sicherheitseinstellungen* aktiviert und regelmäßig auditiert werden (Systemgrundkonfiguration, Audits).

<!---Further rules: Bitte ergänzen Sie spezifizierende Regeln hier in dem folgenden Format.

**Weitere Regeln**

x. Regel...
y. Regel...

--->
**Föderale Ergänzung**

 7. Die TR Portalverbund des BSI ist einzuhalten.

**Begründung**

 - Eine Integration von IAM-System und -Dienst ist nur dann möglich, wenn alle für die Zugangs- und Zugriffssteuerung des Dienstes benötigten Informationen auch extern abfragbar sind.
 - Identity und Access Management muss ganzheitlich gesehen werden und bezogen auf Zugang und Zugriff auf eine Ressource einen durchgängigen Schutz bieten. 
 - Dies gilt ebenfalls für privilegierte Identitäten, wie z. B. die Administrierenden.
 - Integraler Bestandteil der Sicherheitskonzeption im Sinne des ISM.
 - Die Festlegung von Schutzbedarf und Quality of Service ist die Basis für die Sicherheitskonzeption.
 - „Security by Design“ ist das zentrale Element einer ganzheitlichen Sicherheitskonzeption, um über alle Lebenszyklen eines IT-Verfahrens die passenden Informationssicherheitsanforderungen zu berücksichtigen.
 - Separierung/ Mandantentrennung ist ein wichtiges Element, um komplexen Angriffen in einer gemeinsam genutzten IT-Umgebung zu begegnen.
 - Eine sichere Grundkonfiguration von IT-Lösungen stellt sicher, dass Nutzende keine eigenständigen Sicherheitseinstellungen vornehmen müssen und die IT-Lösung bereits in einem sicheren Zustand bereitgestellt wird. 
 - Ferner erhöht eine sichere Grundkonfiguration den Schutz der Grundwerte Vertraulichkeit, Verfügbarkeit und Integrität.

**Abhängigkeiten**

 - [AV-08 Sicherheit und Schutz](../2_1_Allgemeine_Vorgaben/AV-08_Sicherheit_und_Schutz.md)

**Implikationen**

 1. Die Etablierung zentraler Sicherheitsdienste, welche durch Querschnittsdienste genutzt werden, stellt besondere Anforderungen an deren Sicherheit, Performance und Verfügbarkeit.
 2. Selbst wenn nicht die Komponenten des IAM zur Zugriffssteuerung genutzt werden, sondern auf die im jeweiligen Dienst integrierte Access Control Funktionalität zurückgegriffen wird, muss die Einhaltung der Anforderung sichergestellt werden.
 3. Entsprechende Prozesse und Maßnahmen sind bezogen auf die Einführung zu definieren (z. B. Penetration Testing der Anwendung oder Code Reviews).
 4. Ein Informationssicherheitskonzept unterstützt das Compliance-Management von IT-Verfahren.
 5. Die Festlegung von Schutzbedarf und Quality of Service ist maßgeblich für die zu ergreifenden IT-Sicherheitsvorkehrungen bei der Entwicklung und Implementierung von IT-Verfahren[^BSI-200-1] [^BSI-200-2] [^BSI-200-3].
 6. Aspekte der Informationssicherheit sind bereits beim Entwurf von IT-Verfahren zu berücksichtigen. U. a. sind die Implikationen aus technischen Anhängen zu beachten.
 7. Bei übergreifend konzipierten IT-Verfahren ist bereits zum Zeitpunkt der Konzeption eine Separierung/ Mandantentrennung nach Anforderungen der Nutzerbehörde zu berücksichtigen.
 8. Vor Inbetriebnahme neuer IT-Systeme sollten notwendige Schutzmaßnahmen (wie z. B. die Konfigurationsempfehlungen des BSI[^BSI-Win10]) evaluiert und durch entsprechende Sicherheitseinstellungen beachtet werden.
 9. Es ist zu beachten, dass die Sicherheitseinstellungen, die die höchste Sicherheit gewährleisten, der Nutzerfreundlichkeit entgegenstehen können.
 10. Bei der Aktivierung der Sicherheitseinstellungen sollte der zur Bewältigung der Aufgabenstellung benötigte Funktionsumfang beachtet werden.


<!---DirectiveTextEnd--->


[^BSI-200-1]: Bundesamt für Sicherheit in der Informationstechnik, BSI-Standard 200-1 - Managementsysteme für Informationssicherheit (ISMS), 2017, verfügbar unter [https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Grundschutz/BSI_Standards/standard_200_1.pdf?__blob=publicationFile&v=2](https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Grundschutz/BSI_Standards/standard_200_1.pdf?__blob=publicationFile&v=2), zuletzt abgerufen am 12. März 2024.

[^BSI-200-2]: Bundesamt für Sicherheit in der Informationstechnik, BSI-Standard 200-2 - IT-Grundschutz-Methodik, 2017, verfügbar unter [https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Grundschutz/BSI_Standards/standard_200_2.pdf?__blob=publicationFile&v=2](https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Grundschutz/BSI_Standards/standard_200_2.pdf?__blob=publicationFile&v=2), zuletzt abgerufen am 12. März 2024.

[^BSI-200-3]: Bundesamt für Sicherheit in der Informationstechnik, BSI-Standard 200-3 - Risikoanalyse auf der Basis von IT-Grundschutz, 2017, verfügbar unter [https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Grundschutz/BSI_Standards/standard_200_3.pdf?__blob=publicationFile&v=2](https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Grundschutz/BSI_Standards/standard_200_3.pdf?__blob=publicationFile&v=2), zuletzt abgerufen am 12. März 2024.

[^BSI-Win10]: Bundesamt für Sicherheit in der Informationstechnik, SiSyPHuS Win10: Empfehlung zur Härtung von Windows 10 mit Bordmitteln, 2022, verfügbar unter [https://www.bsi.bund.de/DE/Service-Navi/Publikationen/Studien/SiSyPHuS_Win10/AP11/SiSyPHuS_AP11_node.html](https://www.bsi.bund.de/DE/Service-Navi/Publikationen/Studien/SiSyPHuS_Win10/AP11/SiSyPHuS_AP11_node.html), zuletzt abgerufen am 14. März 2024.


<!---Self Assessment: This section is reserved for questions for the self assessment. The content of this block will not be displayed in the PDF.

###### Gewährleisten Sie den Schutz durch Schutzmechanismen? [Sicherheit, Schutz, Schutzmechanismen] ######
 1. Gewährleisten Sie den Schutz von Identitäten? [Identität]
     1. Gewährleisten Sie den Schutz von Identitätsinformationen? [Identitätsinformation]
     2. Gewährleisten Sie den Schutz von identitätsbeschreibenden Attributen (u.a. Benutzer-/Rollenverwaltung)? [Identitätsattribute, Benutzer, Rolle]
     3. Gewährleisten Sie den Schutz von Berechtigungsrichtlinien (u.a. ACL)? [Berechtigungsrichtlinie]
     4. Nutzen Sie dedizierte Schnittstellen für Identitätsinformationen? [Schnittstelle]
     5. Nutzen Sie ein zentrales IAM? [Zugriff, Identitätsmanagement, Zugriffsmanagement]
     6. Nutzen Sie ein SSO (u.a. SAML, ...)? [Single-Sign-On]
 2. Gewährleisten Sie den Zugriffsschutz auf Ressourcen? [Zugriffsschutz, Ressource]
     1. Wird jeder Zugriff auf eine Ressource durch das Access Management geschützt? [Zugriffsmanagement]
     2. Werden die Zugriffe von Administratoren durch das Access Management geschützt? [Administration, Zugriffsmanagement]
 3. Haben Sie ein Informationssicherheitskonzept? [Informationssicherheitskonzept]
     1. Umfasst Ihr Informationssicherheitskonzept alle relevanten Sicherheitsaspekte? []
     2. Aktualisieren Sie Ihr Informationssicherheitskonzept regelmäßig? []
     3. Auditieren Sie Ihr Informationssicherheitskonzept regelmäßig (insbesondere Wirksamkeit, Angemessenheit und Aktualität)? [Audit, Kontinuität, Wirksamkeit, Angemessenheit, Aktualität]
 4. Gewährleisten Sie den Schutzbedarf und die Quality of Service? [Schutzbedarf, Quality of Service]
     1. Haben Sie Schutzbedarf und Quality of Service festgelegt? []
     2. Aktualisieren Sie Ihren Schutzbedarf und Quality of Service regelmäßig? [Kontinuität, Aktualität]
 5. Stellen Sie passfähige Trennungs- und Vertrauensmechanismen sicher? [Trennung, Vertrauen, Trennungsmechanismus, Vertrauensmechanismus]
     1. Haben Sie Mandandentrennung umgesetzt? [Mandant, Mandantentrennung]
     2. Haben Sie Separierung umgesetzt? [Separierung]
     3. haben Sie Segmentierung umgesetzt? [Segmentierung]
     4. Haben Sie sonstige Trennungs- und Vertrauensmechanismen umgesetzt? []
 6. Gewährleisten Sie den Schutz durch aktivierte Sicherheitseinstellungen? [Sicherheitseinstellung]
     1. Nutzen Sie eine definierte Systemgrundkonfiguration? [Systemgrundkonfiguration]
     2. Auditieren Sie die Sicherheitseinstellungen regelmäßig? [Audit, Kontinuität]

--->


<!---Controlling: This section is reserved for key figures and dashboard issues. The content of this block will not be displayed in the PDF.

Kennzahlen für Controlling, konkrete Erhebung muss an anderer Stelle erfolgen

--->


<!---Tags: This section is reserved for tags of the directive. The content of this block will not be displayed in the PDF.

 - xy1
 - xy2
 - ... 

--->


<!---Issues: This section is reserved for open issues and remarks of the authors. The content of this block will not be displayed in the PDF.

--->

<!-- ===== Datei: dokument/2_Architekturvorgaben/2_3_Funktionale_Vorgaben/FV-09_Entkopplung.md ===== -->

##### ID: V-9024-R04
#### FV-09 Entkopplung

###### Die Entkopplung (lose Kopplung) **soll** *optimiert* werden.

**Regeln der Nationalen Architekturrichtlinie**

 1. Zur Entkopplung (losen Kopplung) von Diensten und IT-Komponenten **sollen** *offene Standards* und *Datenmodelle* eingesetzt werden.
 2. Bei Entkopplung (loser Kopplung) **sollen** *Abhängigkeiten* zwischen IT und insbesondere zu spezifischen Laufzeitumgebungen und Software-Komponenten minimiert werden.
 3. Zur Entkopplung (loser Kopplung) **soll** die Bereitstellung von IT *serverbasiert*, der Zugriff über den *Webbrowser* und die *clientseitige Integration* nur im Einzelfall erfolgen. 

**Begründung**

 - Wesentliche Voraussetzung für die lose Koppelung von Diensten sind wohl definierte und standardisierte Schnittstellen, welche die gesamte Interaktion eines Dienstes mit der Umgebung abdecken. 
 - Die spezifischen Details der Implementierung eines Dienstes müssen damit in der Umgebung (z. B. bei anderen Diensten) nicht bekannt sein. 
 - Weiterhin wird die Wiederverwendung und Wartung sowie die Zugriffskontrolle und -steuerung erleichtert.
 - Damit werden Effizienz- und Standardisierungsvorteile realisiert.
 - Die lose Kopplung ermöglicht durch die geringe Abhängigkeit zwischen einzelnen Komponenten eine schnelle und flexible Anpassung von IT-Lösungen und vereinfacht ihre Verwaltung, Erprobung, Weiterentwicklung und Wartung.

**Abhängigkeiten**

 - [AV-10 Skalierbarkeit](../2_1_Allgemeine_Vorgaben/AV-10_Skalierbarkeit.md)

**Implikationen**

 1. Die Vorgabe soll beim Entwurf, der Entwicklung und der Bereitstellung von Diensten berücksichtigt werden, wobei ein übergreifendes Schnittstellenmanagement unterstützend zu etablieren ist.
 2. Bei der Umsetzung der losen Kopplung sollten gängige Architektur und Entwurfsmuster berücksichtigt werden.[^IEEE-Design]
 3. Die bei der Umsetzung der losen Kopplung entstehende Komplexität sollte beachtet werden.
 4. Der erhöhte Planungs- und Umsetzungsaufwand, der durch die Entkopplung von Diensten entsteht, sollte beachtet werden.


<!---DirectiveTextEnd--->


[^IEEE-Design]: Institute of Electrical and Electronics Engineers, Design patterns in object oriented analysis and design, 2011, verfügbar unter [https://ieeexplore.ieee.org/abstract/document/5982229](https://ieeexplore.ieee.org/abstract/document/5982229), zuletzt abgerufen am 14. März 2024.


<!---Self Assessment: This section is reserved for questions for the self assessment. The content of this block will not be displayed in the PDF.

###### Optimieren Sie die Entkopplung (lose Kopplung)? [Kopplung, Entkopplung, Lose Kopplung] ######
 1. Setzen Sie offene Standards und Datenmodelle zur Entkopplung (losen Kopplung) ein? [Offenheit, Standard, Datenmodell]
     1. Setzen Sie offene Standards zur Entkopplung ein? []
     2. Setzen Sie Datenmodelle zur Entkopplung ein? []
 2. Minimieren Sie Abhängigkeiten zur Entkopplung (losen Kopplung)? [Abhängigkeit]
     1. Minimieren Sie spezifische Laufzeitumgebungen? [Laufzeitumgebung]
     2. Minimieren Sie spezifische Software-Komponenten? [Software, Anwendung, Komponente]
 3. Erfolgt eine entkoppelte Bereitstellung von IT? [Bereitstellung]
     1. Erfolgt eine serverbasiert Bereitstellung? [Server]
     2. Erfolgt der Zugriff auf die IT über den Webbrowser? [Web, Browser, Webbrowser]
     3. Erfolgt keine clientseitige Integration? [Client, Integration]

--->


<!---Controlling: This section is reserved for key figures and dashboard issues. The content of this block will not be displayed in the PDF.

Kennzahlen für Controlling, konkrete Erhebung muss an anderer Stelle erfolgen

--->


<!---Tags: This section is reserved for tags of the directive. The content of this block will not be displayed in the PDF.

 - xy1
 - xy2
 - ... 

--->


<!---Issues: This section is reserved for open issues and remarks of the authors. The content of this block will not be displayed in the PDF.

--->

{{< pagebreak >}}

<!-- ===== Datei: dokument/2_Architekturvorgaben/2_4_Technische_Vorgaben/TV-01_Administration.md ===== -->

##### ID: V-9034-R04
#### TV-01 Administration

###### Die Administration **soll** über standardisierte *Prozesse* erfolgen.

**Regeln der Nationalen Architekturrichtlinie**

 1. Die Administration **soll** über automatisierte *kontinuierliche Bereitstellung* (Continuous Integration, Deployment, Delivery - DevOps) erfolgen.

**Begründung**

 - keine

**Abhängigkeiten**

 - [AV-10 Skalierbarkeit](../2_1_Allgemeine_Vorgaben/AV-10_Skalierbarkeit.md)
 - [TV-10 Betrieb](../2_4_Technische_Vorgaben/TV-10_Betrieb.md) 

**Implikationen**

 1. Keine


<!---DirectiveTextEnd--->


<!---Self Assessment: This section is reserved for questions for the self assessment. The content of this block will not be displayed in the PDF.

###### Erfolgt die Administraion über standardisierte Prozesse? [Administration, Standard, Prozess] ######
 1. Erfolgt eine kontinuierliche Bereitstellung? [Kontinuität, Bereitstellung]
     1. Nutzen Sie das DevOps-Prinzip? [Entwicklung, Betrieb]
     2. Nutzen Sie Continuous Integration? [Integration]
     3. Nutzem Sie Continuous Deployment? []
     4. Nutzen Sie Continuous Delivery? [Lieferung]

--->


<!---Controlling: This section is reserved for key figures and dashboard issues. The content of this block will not be displayed in the PDF.

Kennzahlen für Controlling, konkrete Erhebung muss an anderer Stelle erfolgen

--->


<!---Tags: This section is reserved for tags of the directive. The content of this block will not be displayed in the PDF.

 - xy1
 - xy2
 - ... 

--->


<!---Issues: This section is reserved for open issues and remarks of the authors. The content of this block will not be displayed in the PDF.

--->

<!-- ===== Datei: dokument/2_Architekturvorgaben/2_4_Technische_Vorgaben/TV-02_Schnittstellen.md ===== -->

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

<!---DirectiveTextEnd--->

[^OpenAPI]: OpenAPI Secification, verfügbar unter [https://spec.openapis.org/oas/](https://spec.openapis.org/oas/), zuletzt abgerufen am 6. Oktober 2026.
[^SemVer]: Semantic Versioning 2.0.0, verfügbar unter [https://semver.org/](https://semver.org/), zuletzt abgerufen am 6. Oktober 2026.
[^APIKatalog]: API-Katalog im Föderalen Entwicklungsportal, verfügbar unter [https://docs.gov.de/resources/?filter=type%3Aapi](https://docs.gov.de/resources/?filter=type%3Aapi), zuletzt abgerufen am 6. Oktober 2026.

<!---Self Assessment: This section is reserved for questions for the self assessment. The content of this block will not be displayed in the PDF.

###### Nutzen Sie die Schnittstellen standardisiert? [Schnittstelle, Standard] ######
 1. Nutzen Sie Schnittstellen standardisiert? []
     1. Reduzieren Sie die Anzahl an Schnittstellen? []
     2. Nutzen Sie offene Standards in den/ für die Schnittstellen? [Offenheit]
 2. Werden die Schnittstellen dokumentiert? [Dokumentation]
     1. Sind Ihre Schnittstellen dokumentiert? []
 3. Sind die Protokolldaten der Schnittstellen zugänglich? [Protokoll, Daten, Protokolldaten]
     1. Sind die Protokolldaten der Schnittstellen zugänglich? []

--->


<!---Controlling: This section is reserved for key figures and dashboard issues. The content of this block will not be displayed in the PDF.

Kennzahlen für Controlling, konkrete Erhebung muss an anderer Stelle erfolgen

--->


<!---Tags: This section is reserved for tags of the directive. The content of this block will not be displayed in the PDF.

 - xy1
 - xy2
 - ...

--->


<!---Issues: This section is reserved for open issues and remarks of the authors. The content of this block will not be displayed in the PDF.

--->

<!-- ===== Datei: dokument/2_Architekturvorgaben/2_4_Technische_Vorgaben/TV-05_Entwicklung.md ===== -->

##### ID: V-9032-R04
#### TV-05 Entwicklung

###### Die Entwicklung **soll** *standardisiert* erfolgen.

**Regeln der Nationalen Architekturrichtlinie**

 1. Die Entwicklung **soll** quelloffene standardisierte *Entwicklungswerkzeuge* mit adäquatem Support (Programme, Frameworks, Bibliotheken) verwenden.
 2. Die Entwicklung **soll** standarisierte *Programmiersprachen* sowie *Entwicklungs- und Laufzeitumgebungen* verwenden. 
 3. Die Entwicklung **muss** einem standardisierten *Qualitätsmanagement* unterliegen.
 4. Die Entwicklung **muss** *Quellcode* und *Artefakte* versionieren und *Entwicklungswissen* dokumentieren.
 5. Die Entwicklung **muss** *Analyse* und *Tests* berücksichtigen (insbesondere Codeanalyse, Softwaretests, Lasttests, Vulnerability Scans). 

**Begründung**

 - Die Standardisierung ermöglicht eine Vereinfachung der Programmierung durch einheitliche Sprache und Reduzierung des Schulungsaufwandes sowie bessere Portierbarkeit bei einem Wechsel des DBS.

 - Durch die Verwendung standardisierter Cloud-Entwicklungsumgebungen wird die Herstellerabhängigkeit reduziert und die Koordination von internen und externen Entwickelnden erleichtert. 
 - Des Weiteren bleibt die Hoheit über die Anwendungen bei den Auftragenden ebenso erhalten wie die Offenheit für moderne Entwicklungsansätze wie zum Beispiel agile Vorgehensweisen, Lean Management und DevOps. 
 - Ein hoher Grad an Automatisierung soll die Qualität der Entwicklungen zusätzlich fördern.

 - Durch die Verwendung standardisierter Programmiersprachen und Entwicklungs- und Laufzeitumgebungen wird die Herstellerabhängigkeit reduziert und IT-Personal kann flexibler für unterschiedliche Aufgaben eingesetzt werden. 
 - Mit der Verwendung quelloffener Entwicklungswerkzeuge wird die Betriebsfähigkeit der Verfahren dauerhaft sichergestellt. 

 - Durch einen kontinuierlichen Prozess des Qualitätsmanagements werden Fehler im Entwicklungsprozess frühzeitig erkannt. 
 - Nötige Änderungen können schneller eingearbeitet werden. 
 - Außerdem wird die Sicherheit der Anwendung erhöht. 
 - Insgesamt wird die Qualität der Anwendungen verbessert.

**Abhängigkeiten**

 - [AV-04 Datenbasiertes Handeln](../2_1_Allgemeine_Vorgaben/AV-04_Datenbasiertes_Handeln.md)
 - [GV-06 Daten-Governance](../2_2_Geschaeftliche_Vorgaben/GV-06_Daten-Governance.md) 
 - [TV-02 Schnittstellen](../2_4_Technische_Vorgaben/TV-02_Schnittstellen.md)

**Implikationen**

 1. Die IT-Dienstleister stellen in deren Standardkatalogen Empfehlungen von offenen Elementen, Entwicklungswerkzeugen, Bibliotheken und Standards vor.


<!---DirectiveTextEnd--->


<!---Self Assessment: This section is reserved for questions for the self assessment. The content of this block will not be displayed in the PDF.

###### Erfolgt die Entwicklung standardisiert? [Entwicklung, Standard] ######
 1. Verwenden Sie quelloffene standardisierte Entwicklungswerkzeuge? [Quelloffen, Entwicklungswerkzeug]
     1. Verwenden Sie quelloffenen standardisierte Entwicklungsprogramme? [Entwicklungsprogramm]
     2. Verwenden Sie quelloffenen standardisierte Frameworks? [Framework]
     3. Verwenden Sie quelloffenen standardisierte Bibliotheken? [Bibliothek]
 2. Verwenden Sie standardisierte Programmiersprachen und Umgebungen? [Programmiersprache, Umgebung]
     1. Verwenden Sie standardisierte Programmiersprachen? []
     2. Verwenden Sie standardisierte Emtwicklungsumgebungen? [Entwicklungsumgebung]
     3. Verwenden Sie standardisierte Laufzeitumgebungen? [Laufzeitumgebung]
 3. Unterliegt die Entwicklung einem standardisierten Qualitätsmanagement? [Qualität, Qualitätsmanagement]
     1. Unterliegt die Entwicklung einem standardisierten Qualitätsmanagement? []
 4. Dokumentieren Sie die Entwicklung? [Dokumentation, Entwicklungsdokumentation]
     1. Dokumentieren Sie den Quellcode? [Quellcode]
     2. Dokumentieren Sie die Artefakte? [Artefakt]
     3. Versionieren Sie Ihren Code? [Versionierung]
     4. Dokumentieren Sie das Entwicklungswissen? [Entwicklungswissen]
 5. Berücksichtigen Sie Analyse und Tests in der Entwicklung? [Analyse, Test]
     1. Nutzen Sie Codeanalyse? [Codeanalyse]
     2. Nutzen Sie Sofwaretests? [Softwaretest]
     3. Nutzen Sie Lasttests? [Lasttest]
     4. Nutzen Sie Vulnerability Scans? [Vulnerability Scan]
 6. Verbessern Sie die Elastizität durch Wiederverwendbarkeit? [Wiederverwendbarkeit]
     1. Nutzen Sie bestehende Module/ IT-Komponenten standardisiert nach? [Modul, Komponente, Standard]
     2. Verwenden Sie bestehende Module/ IT-Komponenten in anderen Anwendungsfällen? [Modul, Komponente, Anwendungsfall]


--->


<!---Controlling: This section is reserved for key figures and dashboard issues. The content of this block will not be displayed in the PDF.

Kennzahlen für Controlling, konkrete Erhebung muss an anderer Stelle erfolgen

--->


<!---Tags: This section is reserved for tags of the directive. The content of this block will not be displayed in the PDF.

 - xy1
 - xy2
 - ... 

--->


<!---Issues: This section is reserved for open issues and remarks of the authors. The content of this block will not be displayed in the PDF.

--->

<!-- ===== Datei: dokument/2_Architekturvorgaben/2_4_Technische_Vorgaben/TV-08_Protektion.md ===== -->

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


<!---DirectiveTextEnd--->


[^BSI-DER1]: Bundesamt für Sicherheit in der Informationstechnik, DER.1: Detektion von sicherheitsrelevanten Ereignissen (Edition 2023), 2023, verfügbar unter [https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Grundschutz/IT-GS-Kompendium_Einzel_PDFs_2023/05_DER_Detektion_und_Reaktion/DER_1_Detektion_von_sicherheitsrelevanten_Ereignissen_Edition_2023.pdf?__blob=publicationFile&v=3](https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Grundschutz/IT-GS-Kompendium_Einzel_PDFs_2023/05_DER_Detektion_und_Reaktion/DER_1_Detektion_von_sicherheitsrelevanten_Ereignissen_Edition_2023.pdf?__blob=publicationFile&v=3), zuletzt abgerufen am 26. August 2024.

[^BSI-OPS114]: Bundesamt für Sicherheit in der Informationstechnik, OPS.1.1.4: Schutz vor Schadprogrammen (Edition 2022), 2022, verfügbar unter [https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Grundschutz/IT-GS-Kompendium_Einzel_PDFs_2022/04_OPS_Betrieb/OPS_1_1_4_Schutz_vor_Schadprogrammen_Edition_2022.pdf?__blob=publicationFile&v=3](https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Grundschutz/IT-GS-Kompendium_Einzel_PDFs_2022/04_OPS_Betrieb/OPS_1_1_4_Schutz_vor_Schadprogrammen_Edition_2022.pdf?__blob=publicationFile&v=3), zuletzt abgerufen am 26. August 2024.

[^BSI-OPS115]: Bundesamt für Sicherheit in der Informationstechnik, OPS.1.1.5: Protokollierung (Edition 2023), 2023, verfügbar unter [https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Grundschutz/IT-GS-Kompendium_Einzel_PDFs_2023/04_OPS_Betrieb/OPS_1_1_5_Protokollierung_Edition_2023.pdf?__blob=publicationFile&v=3](https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Grundschutz/IT-GS-Kompendium_Einzel_PDFs_2023/04_OPS_Betrieb/OPS_1_1_5_Protokollierung_Edition_2023.pdf?__blob=publicationFile&v=3), zuletzt abgerufen am 26. August 2024.

[^BSI-PDCA]: Bundesamt für Sicherheit in der Informationstechnik, Mindeststandard des BSI zur Protokollierung und Detektion von Cyber-Angriffen nach § 8 Absatz 1 Satz 1 BSIG – Version 2.0 vom 29. Juni 2023, 2023, verfügbar unter [https://www.bsi.bund.de/DE/Themen/Oeffentliche-Verwaltung/Mindeststandards/PDCA/PDCA_node.html](https://www.bsi.bund.de/DE/Themen/Oeffentliche-Verwaltung/Mindeststandards/PDCA/PDCA_node.html), zuletzt abgerufen am 12. März 2024.

[^BSI-TR02102]: Bundesamt für Sicherheit in der Informationstechnik, Technische Richtlinie TR-02102 Kryptographische Verfahren: Empfehlungen und Schlüssellängen, 2024, verfügbar unter [https://www.bsi.bund.de/DE/Themen/Unternehmen-und-Organisationen/Standards-und-Zertifizierung/Technische-Richtlinien/TR-nach-Thema-sortiert/tr02102/tr02102_node.html](https://www.bsi.bund.de/DE/Themen/Unternehmen-und-Organisationen/Standards-und-Zertifizierung/Technische-Richtlinien/TR-nach-Thema-sortiert/tr02102/tr02102_node.html), zuletzt abgerufen am 26. August 2024.

[^BSI-TR03116]: Bundesamt für Sicherheit in der Informationstechnik, Technische Richtlinie TR-03116 Kryptographische Vorgaben für Projekte der Bundesregierung, 2024, verfügbar unter [https://www.bsi.bund.de/DE/Themen/Unternehmen-und-Organisationen/Standards-und-Zertifizierung/Technische-Richtlinien/TR-nach-Thema-sortiert/tr03116/TR-03116_node.html](https://www.bsi.bund.de/DE/Themen/Unternehmen-und-Organisationen/Standards-und-Zertifizierung/Technische-Richtlinien/TR-nach-Thema-sortiert/tr03116/TR-03116_node.html), zuletzt abgerufen am 26. August 2024.


<!---Self Assessment: This section is reserved for questions for the self assessment. The content of this block will not be displayed in the PDF.

###### Stellen Sie Protektion durch technische Sicherheitssysteme sicher? [Sicherheit, Protektion, Sicherheitssystem] ######
 1. Stellen Sie Protektion durch kryptografische Verfahren sicher? [Kryptografie]
     1. Nutzen Sie Verschlüsselung? [Verschlüsselung]
     2. Nutzen Sie TLS - Transport Security Layer? [Protokoll, Netzwerk]
     3. Nutzen Sie IPSec? [Protokoll, Netzwerk]
     4. Nutzen Sie SSH? [Protokoll, Netzwerk]
     5. Halten Sie die Vorgaben für kryptografische Verfahren gem. BSI TR 03116 ein? []
 2. Stellen Sie Protektion durch Protokollierung und Detektion sicher? [Protokollierung, Detektion]
     1. Protokollieren Sie innerhalb Ihrer Informationstechnik? []
     2. Protokollieren Sie sicherheitsrelevante Ereignisse? [sicherheitsrelevante Ereignisse]
     2. Detektieren Sie Cyberangriffe? [Cyberangriffe]
 3. Stellen Sie Protektion durch Virenschutz und Schadprogrammabwehr sicher? [Virenschutz, Schadprogrammabwehr]
     1. Stellen Sie Virenschutz sicher? []
     2. Stellen Sie Schadprogrammabwehr sicher? []

--->


<!---Controlling: This section is reserved for key figures and dashboard issues. The content of this block will not be displayed in the PDF.

Kennzahlen für Controlling, konkrete Erhebung muss an anderer Stelle erfolgen

--->


<!---Tags: This section is reserved for tags of the directive. The content of this block will not be displayed in the PDF.

 - xy1
 - xy2
 - ...

--->


<!---Issues: This section is reserved for open issues and remarks of the authors. The content of this block will not be displayed in the PDF.

--->

<!-- ===== Datei: dokument/2_Architekturvorgaben/2_4_Technische_Vorgaben/TV-09_Kommunikation.md ===== -->

##### ID: V-9036-R05
#### TV-09 Kommunikation

###### Die Kommunikation **soll** über *zentral bereitgestellte Verbindungen* genutzt werden.

**Regeln der Nationalen Architekturrichtlinie**

 1. Die Kommunikation **soll** über zentral bereitgestellte gesicherte *Netze*, *Netzanschlüsse*, *Netzzugänge*, *Netzkopplungen* und *Netzübergänge* erfolgen (u.a. IVÖV[^BDBOS-IVÖV], KTN[^BDBOS-KTN]).
 2. Die Kommunikation **soll** durch *netznahe Dienste* (u.a. E-Mail, PKI, X500) unterstützt werden.
 3. Die Kommunikation **muss** innerhalb der definierten *Netzzonen* (u.a. Grundschutz, Hoch) oder entlang des *Sicherheitsgefälles* erfolgen.
 4. Die Kommunikation **muss** vollständig über *IPv6* funktionsfähig sein (u.a. LIR de.government[^BDBOS-LIR], IPv6 Netzinfrastrukturen[^KOITB-IPV6], IPv6 Adresskonzept[^ITPLR-IPV6-Adresse], IPv6 Routing[^ITPLR-IPV6-Routing]).

**Begründung**

 - Die Nutzung der Protokollversion 4 (IPv4) wird weltweit durch die Version 6 (IPv6) abgelöst, da IPv4 langfristig mangels verfügbarem Adressraum keine Zukunftsfähigkeit bietet. 
 - IPv4-Adressen, die aus dem Internet angesprochen werden können, sind für die öffentliche Hand nur noch zu ständig steigenden Preisen und in kleinen Mengen verfügbar. 
 - Die Unterstützung von IPv4 in Netzwerken sowie herstellerseitig in IT-Komponenten und zugehörigen Serviceverträgen schwindet. 

**Abhängigkeiten**

 - Keine

**Implikationen**

 1. Unter Berücksichtigung des Schutzbedarfes der verarbeiteten Informationen und der Netzwerkinfrastruktur soll eine entsprechende Segmentierung der lokalen Netze der Nutzenden realisiert werden.
 2. Die Implikationen der flächendeckenden Einführung von IPv6 sind aufgrund der vielfachen Abhängigkeiten sehr groß und werden dramatisch größer, je länger dessen Einführung hinausgezögert wird. Neben dem finanziellen Aufwand sind Ressourcenengpässe bei Dienstleistern und Schulung zu erwarten, sodass dann eine kurzfristige Umsetzung bei akutem Bedarf nicht realistisch ist.[^BDBOS-LIR]
 3. Bei der Einführung von IPv6 muss beispielsweise berücksichtigt werden, ob
    - Der Netzbereich und seine Anwendung weitgehend autark sind und somit auf IPv4 vollständig verzichtet werden kann (IPv6 only). Beispiele:
       -  VoIP innerhalb einer Behörde
       - MPLS WAN Netz zwischen Behörden mit IPSec Tunnelverschlüsselung
    - Für den technischen Übergang der parallele Einsatz von IPv6 und IPv4 notwendig ist.
       - Normalfall in der öffentlichen Verwaltung
       - Technologiefestlegung IT-PLR: Dual Stack
    - Von IPv6 als Standardprotokoll und IPv4 als in Teilen notwendiger Lösung für den Bestandsschutz ausgegangen werden muss, bezogen auf:
       - IT-Konzepten, inkl. Sicherheitskonzepten
       - IT-Hardwarekomponenten
       - IT-Softwarekomponenten (insbesondere Einzelentwicklungen – Fachverfahren für Behörden)


<!---DirectiveTextEnd--->


[^BDBOS-IVÖV]: Bundesanstalt für den Digitalfunk der Behörden und Organisationen mit Sicherheitsaufgaben, Informationsverbund der öffentlichen Verwaltung, 2024, verfügbar unter [https://www.bdbos.bund.de/DE/Aufgaben/IVOEV/ivoev_node.html](https://www.bdbos.bund.de/DE/Aufgaben/IVOEV/ivoev_node.html), zuletzt abgerufen am 27. August 2024.

[^BDBOS-KTN]: Bundesanstalt für den Digitalfunk der Behörden und Organisationen mit Sicherheitsaufgaben, Kerntransportnetz des Bundes, 2024, verfügbar unter [https://www.bdbos.bund.de/DE/Aufgaben/KTN-Bund/ktn-bund_node.html](https://www.bdbos.bund.de/DE/Aufgaben/KTN-Bund/ktn-bund_node.html), zuletzt abgerufen am 27. August 2024.

[^BDBOS-LIR]: Bundesanstalt für den Digitalfunk der Behörden und Organisationen mit Sicherheitsaufgaben, Local Internet Registy de.government, 2024, verfügbar unter [https://www.bdbos.bund.de/DE/Aufgaben/LIRdeGovernment/lirdegovernment_node.html](https://www.bdbos.bund.de/DE/Aufgaben/LIRdeGovernment/lirdegovernment_node.html), zuletzt abgerufen am 27. August 2024.

[^ITPLR-IPV6-Adresse]: IT-Planungsrat, Beschluss Nr. 2011/04 vom 3. März 2011 - IPv6 für die öffentliche Verwaltung Deutschlands - Adresskonzept und Eckpunkte der Organisation, 2011, verfügbar unter [https://www.it-planungsrat.de/fileadmin/beschluesse/2011/Beschluss2011-04_Bericht_IpV6.pdf](https://www.it-planungsrat.de/fileadmin/beschluesse/2011/Beschluss2011-04_Bericht_IpV6.pdf), zuletzt abgerufen am 27. August 2024.

[^ITPLR-IPV6-Routing]: IT-Planungsrat, Beschluss Nr. 2016/43 vom 13. Oktober 2016 - IP-Adressverwaltung, 2016, verfügbar unter [https://www.it-planungsrat.de/fileadmin/beschluesse/2016/Beschluss2016-43_24_Anlage1_IP_Adressverwaltung.pdf](https://www.it-planungsrat.de/fileadmin/beschluesse/2016/Beschluss2016-43_24_Anlage1_IP_Adressverwaltung.pdf), zuletzt abgerufen am 27. August 2024.

[^KOITB-IPV6]: Konferenz der IT-Beauftragten der Ressorts, Beschluss Nr. 2020/14 vom 11. November 2020 - Zukunftsfähige Netzinfrastrukturen auf Basis von funktionsfähigem IPv6, 2020, verfügbar unter [https://www.cio.bund.de/SharedDocs/downloads/Webs/CIO/DE/cio-bund/steuerung-it-bund/beschluesse_cio-board_KoITB/2020_14_Beschluss_Konferenz_IT_Beauftragte.pdf?__blob=publicationFile&v=3](https://www.cio.bund.de/SharedDocs/downloads/Webs/CIO/DE/cio-bund/steuerung-it-bund/beschluesse_cio-board_KoITB/2020_14_Beschluss_Konferenz_IT_Beauftragte.pdf?__blob=publicationFile&v=3), zuletzt abgerufen am 12. März 2024.


<!---Self Assessment: This section is reserved for questions for the self assessment. The content of this block will not be displayed in the PDF.

###### Nutzen Sie zentral bereitgestellte Verbindungen zur Kommunikation? [Kommunikation, Verbindung, Netz, Zentral] ######
 1. Erfolgt die Kommunikation über zentrale Netzinfrastruktur? [Infrastruktur]
     1. Nutzen Sie zentral bereitgestellte Netze (z.B. NdB)? [Backbone, Weitverkehrsnetz, lokales Netze, drahtloses Netz]
     2. Nutzen Sie zentral bereitgestellte Netzanschlüsse (z.B. NdBA)? [Netzanschluss]
     3. Nutzen Sie zentral bereitgestellte Netzzugänge (mobile Zugänge, HomeOffice? [Netzzugang, mobiler Zugang, HomeOffice]
     4. Nutzen Sie zentral bereitgestellte Netzkopplungen? [Netzkopplung]
     5. Nutzen Sie zentral bereitgestellte Netzübergänge (z.B. Verbindungsnetz, Internetzugang)? [Netzübergang, Verbindungsnetz, Internet]
 2. Unterstützen Sie die Kommunikation durch netznahe Dienste? [IT-Leistungen, Dienste]
     1. Nutzen Sie E-Mail? [E-Mail]
     2. Nutzen Sie PKI? [PKI]
     3. Nutzen Sie X500? [X500]
 3. Erfolgt Ihre Kommunikation innerhalb der Netzzonen oder entlang des Sicherheitsgefälles? [Netzzone, Sicherheit, Sicherheitsgefälle]
     1. Kommunizieren Sie innerhalb der Netzzone? []
     2. Kommunieren Sie entland des Sicherheitsgefälles? []
 4. Ist Ihre Kommunikation vollständig über IPv6 funktionsfähig? [IPv6]
     1. Ist Ihre IT auf IPv6 umgestellt? []
     2. Halten Sie die Vorgaben und Empfehlungen zu IPv6 ein? []

--->


<!---Controlling: This section is reserved for key figures and dashboard issues. The content of this block will not be displayed in the PDF.

Kennzahlen für Controlling, konkrete Erhebung muss an anderer Stelle erfolgen

--->


<!---Tags: This section is reserved for tags of the directive. The content of this block will not be displayed in the PDF.

 - xy1
 - xy2
 - ... 

--->


<!---Issues: This section is reserved for open issues and remarks of the authors. The content of this block will not be displayed in the PDF.

--->

<!-- ===== Datei: dokument/2_Architekturvorgaben/2_4_Technische_Vorgaben/TV-10_Betrieb.md ===== -->

##### ID: V-9078-R03
#### TV-10 Betrieb

###### Der Betrieb **muss** *standardisiert* erfolgen.

**Regeln der Nationalen Architekturrichtlinie**

 1. Der Betrieb **muss** die Kriterien für die Nutzung *externer (Cloud) IT-Leistungen* einhalten (u.a. Inhouse und Kauf First, LockIn[^ITRAT-Cloud], externe Cloud-Dienste[^BSI-CLOUD]).
 2. Der Betrieb **muss** *standardisierte* (Cloud) *Betriebsumgebungen* bereitstellen und *Kompatibilität* sicherstellen. (u.a. DVS[^ITPLR-DVS], DVC[^Govdigital-DVC], GaiaX[^Acatech-GAIAX], SCS[^OSBA-SCS], BSI IT-Grundschutz OPS: Betrieb[^BSI-ITG], HV-Benchmark[^BSI-HVB]).
 3. Der Betrieb **soll** standardisierte *Prozessorarchitekturen* und *Serverbetriebssysteme* für *Hostrechner* nutzen.
 4. Der Betrieb **soll** einheitliche *Technologien* für *Server* und *Laufzeitumgebungen* verwenden.
 5. Der Betrieb **muss** in der Beschaffung die *ergänzenden Vertragsbedingungen Cloud* anwenden (EVB-IT Cloud[^BfIT-EVBIT]).

**Begründung**

 - Durch Befolgen der Kriterien und Anforderungen wird der Regelbetrieb einschließlich angemessener Maßnahmen für Planung, Protokollierung und Überwachung von Ereignissen sowie der Umgang mit Störungen, Fehlern, Schwachstellen und Sicherheitsupdates sichergestellt.
 - Ziel ist eine weitgehende Standardisierung und Ausrichtung aller Infrastrukturkomponenten im Sinne der Rechenzentrumskonsolidierung.
 - Eine standardisierte Prozessorarchitektur ermöglicht die Entwicklung von Software und den Einsatz von Systemkomponenten gegen eine definierte Plattform. 
 - Die Kompatibilität und Interdependenzen zu anderen eingesetzten Technologien und Infrastrukturen aus dem Standardkatalog sind notwendig, um die Ziele der IT-Konsolidierung bestmöglich zu verfolgen. 
 - Weiterhin wird der Betrieb durch die Nutzbarkeit von einheitlichen Installations- und Administrationswerkzeugen erleichtert und eine Reduzierung des Schulungsaufwandes erreicht.
 - Durch die Konzentration auf standardisierte Funktionalitäten wird es möglich, Applikationen über unterschiedliche Serverlandschaften zu migrieren, zu konsolidieren und wirtschaftlicher zu betreiben.
 - Mit der Nutzung von Cloud Computing geht eine Verlagerung der Datenhaltung und Datenverarbeitung einher, der durch die Umsetzung der Vorgabe geeignet Rechnung getragen wird.
 - Die Einhaltung der Anforderungen, Kriterien und Standards gewährleistet die Grundwerte der Informationssicherheit (Vertraulichkeit, Integrität und Verfügbarkeit) für Daten und deren Verarbeitung und schafft somit Rechtssicherheit beim Einsatz von Cloud Computing.
 - Durch die Nutzung von Cloud Computing und modularer Cloud-Infrastruktur wird die Effizienz und Effektivität in Entwicklung, Inbetriebnahme und Betrieb von Anwendungen gesteigert, das Datenmanagement optimiert und die Skalierbarkeit der Infrastrukturplattformkomponenten ermöglicht. Auch deshalb wurden die Entscheidungen des IT-Planungsrats 2020/54[^ITPLR-DVSföderal] und 2021/46[^ITPLR-DVS] zur DVS getroffen.

**Abhängigkeiten**

 - [AV-08 Sicherheit und Schutz](../2_1_Allgemeine_Vorgaben/AV-08_Sicherheit_und_Schutz.md)
 - [AV-10 Skalierbarkeit](../2_1_Allgemeine_Vorgaben/AV-10_Skalierbarkeit.md)
 - [TV-01 Administration](../2_4_Technische_Vorgaben/TV-01_Administration.md)

**Implikationen**

 1. Bereits vor der Inbetriebnahme sind die benannten Kriterien, Anforderungen und Standards zu überprüfen.
 2. Vor einer Beauftragung ist festzulegen, auf welcher Betriebsumgebung und mit welchen damit verbundenen Standards und Referenzen die IT-Lösungen und Verfahren betrieben werden.
 3. Beschaffte IT-Lösungen müssen mit der Prozessorarchitektur sowie dem Serverbetriebssystem kompatibel sein.
 4. Ergänzend zu den Verpflichtungen des Cloud-Anbieters ist auch der Cloud-Nutzer für den sicheren Einsatz der Cloud mitverantwortlich (shared responsibility).
 5. In der Gewährleistung der Sicherheit von Cloud-Infrastrukturen stellt deren Komplexität gegenüber herkömmlichen Infrastrukturen eine fachliche und technische Herausforderung dar, die auch auf organisatorischer Ebene zu berücksichtigen ist.
 6. Das Cloud Computing ist im Informationssicherheitsmanagement (ISM) des Cloud-Nutzers zu berücksichtigen.
 7. Die konsequente Nutzung von Cloud Computing hat Auswirkungen auf bestehende Betriebs- und Organisationskonzepte, deren Anpassung entlang der Indikatoren wie der Verfügbarkeit, Skalierbarkeit, Wirtschaftlichkeit und Automatisierung zu prüfen ist.


<!---DirectiveTextEnd--->


[^Acatech-GAIAX]: Gaia-X Hub Germany c/o acatech - Deutsche Akademie der Technikwissenschaften, Gaia-X Hub Germany, 2024, verfügbar unter [https://gaia-x-hub.de/](https://gaia-x-hub.de/), zuletzt abgerufen am 27. August 2024.

[^BfIT-EVBIT]: Der Beauftragte der Bundesregierung für Informationstechnik, Aktuelle EVB-IT, 2024, verfügbar unter [https://www.cio.bund.de/Webs/CIO/DE/digitale-loesungen/it-beschaffung/evb-it-und-bvb/evb-it/evb-it-node.html](https://www.cio.bund.de/Webs/CIO/DE/digitale-loesungen/it-beschaffung/evb-it-und-bvb/evb-it/evb-it-node.html), zuletzt abgerufen am 27. August 2024.

[^BSI-CLOUD]: Bundesamt für Sicherheit in der Informationstechnik, Mindeststandard des BSI nach § 8 Abs. 1 Satz 1 BSIG zur Nutzung externer Cloud-Dienste in der Bundesverwaltung, 2022, verfügbar unter [https://www.bsi.bund.de/DE/Themen/Oeffentliche-Verwaltung/Mindeststandards/Externe_Cloud-Dienste/Externe_Cloud-Dienste_node.html](https://www.bsi.bund.de/DE/Themen/Oeffentliche-Verwaltung/Mindeststandards/Externe_Cloud-Dienste/Externe_Cloud-Dienste_node.html), zuletzt abgerufen am 12. März 2024.

[^BSI-HVB]: Bundesamt für Sicherheit in der Informationstechnik, Mindeststandard des BSI nach § 8 Abs. 1 Satz 1 BSIG zum HV-Benchmark kompakt 5.0 Version 2.0, 2023, verfügbar unter [https://www.bsi.bund.de/DE/Themen/Oeffentliche-Verwaltung/Mindeststandards/HV-Benchmark-kompakt/HV-Benchmark-kompakt_node.html](https://www.bsi.bund.de/DE/Themen/Oeffentliche-Verwaltung/Mindeststandards/HV-Benchmark-kompakt/HV-Benchmark-kompakt_node.html), zuletzt abgerufen am 12. März 2024.

[^BSI-ITG]: Bundesamt für Sicherheit in der Informationstechnik, IT-Grundschutz-Bausteine (Edition 2023) - OPS Betrieb, 2023, verfügbar unter [https://www.bsi.bund.de/DE/Themen/Unternehmen-und-Organisationen/Standards-und-Zertifizierung/IT-Grundschutz/IT-Grundschutz-Kompendium/IT-Grundschutz-Bausteine/Bausteine_Download_Edition.html](https://www.bsi.bund.de/DE/Themen/Unternehmen-und-Organisationen/Standards-und-Zertifizierung/IT-Grundschutz/IT-Grundschutz-Kompendium/IT-Grundschutz-Bausteine/Bausteine_Download_Edition.html), zuletzt abgerufen am 26. August 2024.

[^Govdigital-DVC]: govdigital eG, Deutsche Verwaltunsgcloud (DVC), 2024, verfügbar unter [https://deutsche-verwaltungscloud.de/](https://deutsche-verwaltungscloud.de/), zuletzt abgerufen am 27. August 2024.

[^ITPLR-DVS]: IT-Planungsrat, Beschluss Nr. 2021/46 vom 29. Oktober 2021 - Deutsche Verwaltungscloud-Strategie, 2021, verfügbar unter [https://www.it-planungsrat.de/beschluss/beschluss-2021-46](https://www.it-planungsrat.de/beschluss/beschluss-2021-46), zuletzt abgerufen am 12. März 2024.

[^ITPLR-DVSföderal]: IT-Planungsrat, Beschluss Nr. 2020/54 vom 28. Oktober 2020 - AG Cloud Computing und digitale Souveränität, 2020, verfügbar unter [https://www.it-planungsrat.de/beschluss/beschluss-2020-54](https://www.it-planungsrat.de/beschluss/beschluss-2020-54), zuletzt abgerufen am 14. März 2024.

[^ITRAT-Cloud]: Rat der IT-Beauftragten, Beschluss Nr. 2015/5 vom 29. Juli 2015 - Kriterien für die Nutzung von Cloud-Diensten der IT-Wirtschaft, 2015, verfügbar unter [https://www.cio.bund.de/SharedDocs/downloads/Webs/CIO/DE/it-rat/beschluesse/beschluss_2015_05.pdf?__blob=publicationFile&v=1](https://www.cio.bund.de/SharedDocs/downloads/Webs/CIO/DE/it-rat/beschluesse/beschluss_2015_05.pdf?__blob=publicationFile&v=1), zuletzt abgerufen am 12. März 2024.

[^OSBA-SCS]: Open Source Business Alliance - Bundesverband für digitale Souveränität e.V., Sovereign Cloud Stack, 2024, verfügbar unter [https://scs.community/de/](https://scs.community/de/), zuletzt abgerufen am 27. August 2024.


<!---Self Assessment: This section is reserved for questions for the self assessment. The content of this block will not be displayed in the PDF.

###### Erfolgt Ihr Betrieb standardisiert? [Betrieb, Standard] ######
 1. Halten Sie die Kriterien für die Nutzung externer (Cloud) IT-Leistungen ein? [Cloud, IT-Leistung, Sourcing]
     1. Nutzen Sie Inhouse First? [Inhouse]
     2. Nutzen Sie Kauf First? [Make-or-Buy, Kauf]
     3. Vermeiden Sie LockIn-Effekte? [Souveränität, LockIn]
     4. Halten Sie die Sicherheitsvorgaben zu Nutzung externer Cloud Leistungen ein? [Sicherheit, Informationssicherheit]
 2. Stellen Sie standardisierte Betriebsumgebungen bereit? [Betriebsumgebung]
     1. Nutzen Sie DVC/ DVS? [Föderal, Multi-Cloud]
     2. Nutzen Sie private Clouds, u.a. Bundescloud? [OnPremise, Souveränität, Cloud]
     3. Nutzen Sie GaiaX? [Cloud, Daten, Datenraum]
     4. Nutzen Sie SCS? [Souveränität, Cloud]
     5. Beachten Sie IT-Grundschutz OPS? [Sicherheit, Informationssicherheit, Grundschutz]
     6. Beachten Sie HV-Benchmark? [Rechenzentrum]
     7. Stellen Sie Kompatibilität im Betrieb sicher? [Kompatibilität, Sicherheit, Informationssicherheit]
     8. Priorisieren Sie Cloud? [Cloud]
 3. Nutzen Sie standardisierte Hostrechner? [Host]
     1. Nutzen Sie standardisierte Prozessorarchitekturen? [Prozessor]
     2. Nutzen Sie standardisierte Serverbetriebssysteme? [Server, Betriebssystem]
 4. Nutzen Sie einheitliche Servertechnologien? [Server]
     1. Nutzen Sie einheitliche Anwendungsserver? [Anwendung]
     2. Nutzen Sie einheitliche Webserver? [Web]
     3. Nutzen Sie einheitliche Datenbankserver? [Datenbank]
     4. Nutzen Sie einheitliche Laufzeitumgebungen? [Laufzeitumgebung]
 5. Wenden Sie die ergänzenden Vertragsbedingungen an? [Beschaffung, Vertragsbedingung]
     1. Nutzen Sie die EVB-IT Cloud? [Cloud]

--->


<!---Controlling: This section is reserved for key figures and dashboard issues. The content of this block will not be displayed in the PDF.

Kennzahlen für Controlling, konkrete Erhebung muss an anderer Stelle erfolgen

--->


<!---Tags: This section is reserved for tags of the directive. The content of this block will not be displayed in the PDF.

 - xy1
 - xy2
 - ... 

--->


<!---Issues: This section is reserved for open issues and remarks of the authors. The content of this block will not be displayed in the PDF.

--->

{{< pagebreak >}}

<!-- ===== Datei: dokument/3_Anhang/3_2_Verbindlichkeit_der_Architekturvorgaben/3_2_Verbindlichkeit_der_Architekturvorgaben.md ===== -->

## Verbindlichkeit der Architekturvorgaben

Zur Verringerung des Interpretationsspielraums und somit besseren Verständlichkeit für die Anwenderin und den Anwender der Architekturrichtlinie wird zur Beschreibung der Architekturvorgaben eine einheitliche Beschreibungssemantik verwendet. Diese orientiert sich an RFC 2119[^IETF-RFC2119] und sieht zur Beschreibung des Verbindlichkeitsgrads einer Architekturvorgabe vier Abstufungen vor, die in der nachfolgenden Auflistung verdeutlicht werden.

**Muss:** kennzeichnet eine Aussage mit dem Charakter einer verbindlichen Festlegung.
Anmerkungen: Der Spezifikation liegt eine verbindliche Entscheidungs-, Beschluss- oder Rechtslage oder eine einstimmige Einigung im Ressortkreis zugrunde.

**Soll:** kennzeichnet eine verbindliche Aussage, von der bei Vorliegen wesentlicher Gründe abgewichen werden kann. Die aus der Abweichung resultierenden Auswirkungen sind sorgfältig abzuwägen. Die Abweichungen sind zu dokumentieren.
Anmerkungen: Beschreibung einer Vorgabe, von der u. a. dann abgewichen werden kann, wenn die fachliche Aufgabenerfüllung der Ressorts beeinträchtigt wäre. Abweichungen von der Vorgabe erfordern die Abwägung von Vor- und Nachteilen und die Dokumentation.

**Kann:** kennzeichnet eine Aussage mit dem Charakter einer gestatteten Option.
Anmerkungen: Beschreibung einer zulässigen rechtlichen/ technischen Option.

**Darf nicht:** kennzeichnet eine Aussage mit dem Charakter eines absoluten Verbots.
Anmerkungen: Beschreibung einer Vorgabe, die einen ausdrücklichen Ausschluss einer Spezifikation erfordert.

Die vorhergehende Auflistung verdeutlicht, dass der Verbindlichkeitsgrad einer Architekturvorgabe eng an das Vorliegen einer klaren Entscheidungslage gekoppelt ist. Diese kann in Form entsprechender Beschlüsse/ Rechtsnormen vorliegen bzw. im Rahmen der Ressortabstimmung zur Architekturrichtlinie getroffen worden sein.

Dies hat zwei wesentliche Implikationen auf die Architekturrichtlinie und die Beschreibung der Architekturvorgaben:

 - Die Beschreibung der Architekturvorgabe wird um einen Verweis auf die entsprechende Entscheidungs-, Beschluss- oder Rechtslage (im Idealfall auf das jeweilige Quelldokument) ergänzt. Dies gilt insbesondere für Architekturvorgaben, die mit einem „MUSS“ oder einem „DARF NICHT“ als verbindlich festgelegt oder verboten sind.
 - Zudem sind die dargestellten Verbindlichkeitsgrade keinesfalls als statisch zu betrachten, sondern werden entsprechend der sich ändernden rechtlichen und technologischen Rahmenbedingungen kontinuierlich angepasst.

[^IETF-RFC2119]: Internet Engineering Task Force - Network Working Group, Request for Comments 2119 - Key words for use in RFCs to Indicate Requirement Levels, 1997, verfügbar unter [https://tools.ietf.org/html/rfc2119](https://tools.ietf.org/html/rfc2119), zuletzt abgerufen am 20. September 2024.

<!-- ===== Datei: dokument/3_Anhang/3_3_Weiterentwicklung_und_Einhaltung_von_Architekturvorgaben/3_3_Weiterentwicklung_und_Einhaltung_von_Architekturvorgaben.md ===== -->

## Weiterentwicklung und Einhaltung von Architekturvorgaben

Zur Erstellung, fortlaufenden Überprüfung und bedarfsbezogenen Weiterentwicklung der in diesem Dokument dargelegten Architekturvorgaben wird der im Governance Framework COBIT 5[^142] definierte Richtlinien-Lebenszyklus herangezogen. 
COBIT 5 wird innerhalb des TOGAF Frameworks als Referenzwerk für IT-Governance genutzt, da es einen offenen Standard zur Steuerung der IT darstellt.
Der Richtlinien-Lebenszyklus dieser Architekturrichtlinie orientiert sich an den in der folgenden

![Lebenszyklus aus Cobit 5 zur Nachnutzung im Lebenszyklus der Architekturrichtlinie. Der Lebenszyklus beinhaltet in einem Kreislauf die Schritte Planung, Design, Betrieb, Evaluation/Monitoring und Aktualisierung/Abschaffung](../../assets/Richtlinie_Lebenszyklus_COBIT_5.jpg "Richtlinien-Lebenszyklus COBIT 5")

Abbildung erkennbaren Phasen: 
Jede der im COBIT Framework aufgeführten Phasen beinhaltet definierte Vorgehensweisen, die zur Erarbeitung von Prüfungs- und Steuerungsmechanismen berücksichtigt wurden. Aus diesen Mechanismen wurden anschließend die folgenden Grundsätze abgeleitet, die bei der Nutzung und Einhaltung der Architekturrichtlinie zu berücksichtigen sind:

 1. Die Beachtung der in diesem Dokument aufgeführten Architekturvorgaben ist gemäß Geltungsbereich (vgl. Kapitel [1.2 Geltungsbereich](../../1_Einfuehrung/1_2_Geltungsbereich/1_2_Geltungsbereich.md)) verbindlich.
 2. Die Sicherstellung und Überprüfung der Einhaltung der Architekturrichtlinie ist durch das jeweilige Ressort/ die Behörde und der dort verorteten Projekte und Programme selbst vorzunehmen (z. B. durch entsprechende Kommunikations- und Schulungsmaßnahmen der zuständigen Mitarbeitenden). Abweichungen bei der Anwendung der (SOLL-) Architekturvorgaben werden die jeweils zuständigen Bereiche konsultiert, welche den Ressorts/Behörden beratend zur Seite stehen. Die hinreichende Berücksichtigung der Architekturvorgaben wird im Rahmen des zukünftigen Architekturcontrolling mithilfe von Eigenbewertungen (Self-Assessment) und Kennzahlen ermittelt. Die Erkenntnisse aus der Bewertung der Architekturvorgaben werden bedarfsweise den relevanten Entscheidungsgremien zur Verfügung gestellt.
 3. Die Behörden sollten einen permanenten Feedbackprozess etablieren, um eine regelmäßige Prüfung und proaktive Anpassung und Ergänzung der Vorgaben aus ihrer operativen Aufgabenerfüllung heraus zu gewährleisten. Sollten bei Prüfung und Anwendung der Architekturvorgaben Unklarheiten oder Abweichungen auftreten, so ist der entsprechende Sachverhalt bei den jeweils zuständigen Bereichen anzuzeigen. Die im Rahmen der Fortschreibung zuständigen Bereiche werden somit in Kenntnis gesetzt[^143] und können auf dieser Basis Anpassungsbedarfe ableiten.
 4. Dieses Dokument wird kontinuierlich fortgeschrieben, um ein Höchstmaß an Aktualität und einen optimalen Umfang zu gewährleisten. Hierbei wird insbesondere auf eine kontinuierliche Synchronisation der weiteren Konzepte im Zusammenhang zur Architekturrichtlinie geachtet. Die Fortschreibung und Aktualisierung dieser Architekturrichtlinie ist eine strategische Aufgabe und liegt aktuell in der Organisation des Föderalen IT-Architekturboards des IT-Planungsrats. Eine Beteiligung der relevanten Stakeholder wird sichergestellt.

[^142]: ISACA. COBIT Framework. 2019 unter  http://www.isaca.org/COBIT/Pages/default.aspx; zuletzt abgerufen am 24. April 2019.

[^143]: Es besteht explizit keine Genehmigungspflicht auf Seiten des Föderalen IT-Architekturboards des IT-Planungsrats bzw. des jeweils zuständigen Bereiches.