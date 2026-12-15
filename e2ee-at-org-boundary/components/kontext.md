# Kontext (C4 Ebene 1)

Verallgemeinerte Sicht auf Grundlage der [Komponentenübersicht](Komponentenuebersicht.md): die d-box als System, darum die Nutzergruppen, die infrastrukturnutzenden Systeme und die unterstützenden externen Systeme. Eingezeichnet ist, dass Sachbearbeiter:innen der Behörden Fachverfahren oder die d-box direkt und Mitarbeiter:innen der Organisationen Organisationssoftware oder die d-box direkt nutzen. Privatpersonen nutzen die d-box direkt über die Web-App oder über weitere Clients wie die D-App oder Portale, in die der Postfach-Zugang eingebunden wird. Was bewusst nicht eingezeichnet ist, steht unter [Nicht eingezeichnet](#nicht-eingezeichnet). Der Aufbau im Inneren folgt in [container.md](container.md).

## Betriebsvariante 1: Zentraler Betrieb
Es gibt nur ein zentrales Backend. Alle Clients interagieren mit diesem zentralen Backend und alle angeschlossenen Parteien, inklusive aller angeschlossenen öffentlichen Stellen, sind mit diesem zentralen Backend-System verbunden.
Hinweis: Das Vorhandensein eines einzigen zentralen Backend-Systems sagt nichts über die Anzahl der tatsächlichen IT-Systeme aus, aus denen das zentrale Backend besteht (z.B. kann das Backend immer noch aus 12 einzelnen Servern bestehen, die in 3 verschiedenen Rechenzentren betrieben werden).
Exemplarisch sind zwei Behörden eingezeichnet: Behörde A nutzt ein Fachverfahren, das mit dem zentralen Backend spricht, Behörde B nutzt die d-box direkt über die Web-App.

```mermaid
C4Context
    title d-box: System Context

    Person(org, "Mitarbeiter:in, Organisation", "Unternehmen, Vereine")
    Person(behoerde_a, "Sachbearbeiter:in, Behörde A", "auch Justiz")
    Person(behoerde_b, "Sachbearbeiter:in, Behörde B", "auch Justiz")

    System_Ext(orgsw, "Organisationssoftware", "z.B. ERP, Flottenverwaltung; nutzt das SDK")
    System_Ext(fach_a, "Fachverfahren in Behörde A", "nutzt das SDK")
    System(platzhalter_1, " ")

    Person(person, "Privatperson")
    System(dbox, "d-box", "Web-App, SDK, API, Backend")
    System(platzhalter_2, " ")

    System_Ext(dapp, "Weitere Clients", "z. B. D-App, Bundesportal, Kommunalportal; binden den Postfach-Zugang ein")
    System(platzhalter_3, " ")
    System(platzhalter_4, " ")

    System_Ext(idp, "ID-Provider", "z. B. BundID, MUK, eID, EUDI-Wallet, EBW")
    System_Ext(dienste, "Externe Dienste", "Zeitstempel, Push, E-Mail")
    System_Ext(fremd, "Fremd- und Altsysteme", "z. B. EGVP, ZBP")

    Rel(person, dbox, "nutzt")
    Rel(person, dapp, "nutzt")
    Rel(org, dbox, "nutzt")
    Rel(behoerde_a, fach_a, "nutzt")
    Rel(behoerde_b, dbox, "nutzt")
    Rel(org, orgsw, "nutzt")
    Rel(fach_a, dbox, "nutzt")
    Rel(orgsw, dbox, "nutzt")
    Rel(dapp, dbox, "nutzen")
    Rel(dbox, idp, "Authentisierung")
    Rel(dbox, dienste, "Quittung, Benachrichtigung")
    BiRel(dbox, fremd, "Konverter, Fassade")

    %% Farben: Privatpersonen und Organisationen grün, Verwaltung orange
    UpdateElementStyle(org, $bgColor="#1E6B3A", $borderColor="#124527", $fontColor="white")
    UpdateElementStyle(person, $bgColor="#1E6B3A", $borderColor="#124527", $fontColor="white")
    UpdateElementStyle(orgsw, $bgColor="#4E9A68", $borderColor="#2F7049", $fontColor="white")
    UpdateElementStyle(dapp, $bgColor="#4E9A68", $borderColor="#2F7049", $fontColor="white")
    UpdateElementStyle(behoerde_a, $bgColor="#8A3F12", $borderColor="#5C290B", $fontColor="white")
    UpdateElementStyle(behoerde_b, $bgColor="#8A3F12", $borderColor="#5C290B", $fontColor="white")
    UpdateElementStyle(fach_a, $bgColor="#C9733A", $borderColor="#9C5326", $fontColor="white")

    UpdateElementStyle(platzhalter_1, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_2, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_3, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_4, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateLayoutConfig($c4ShapeInRow="3", $c4BoundaryInRow="1")
```

### Pro
- Reduktion der Anbindungskomplexität, d. h. die Reduzierung der Anzahl verschiedener APIs, mit denen insb. Fachverfahren interagieren müssen
* Gut, weil ein zentraler Ansatz die Komplexität für Clients erheblich reduziert (Clients müssen mit nur einem einzigen Backend-System interagieren)
* Gut, weil keine Interoperabilität und damit eine geringere Komplexität auf der Ebene der Backend-Systeme erforderlich ist
* Gut, weil die Wartbarkeit in einer zentralisierten Umgebung vergleichsweise hoch ist

### Neutral
* Neutral, da eine große Zahl bestehender Lösungen konsolidiert und schließlich abgeschaltet werden muss (enorme einmalige Transformationskosten, aber auch große Kosteneinsparungen in der Zukunft)
* Neutral, weil dadurch ein Single Point of Failure hinsichtlich der Verfügbarkeit entsteht (dieses Risiko kann jedoch durch den Einsatz von Cloud-Technologien erheblich reduziert werden)

### Con
* Schlecht, weil sich Teilnehmende in diesem Ansatz vollständig auf das zentral bereitgestellte Backend-System verlassen müssen und damit ein gewisses Maß an Souveränität über ihre eigene Infrastruktur aufgeben. Damit geht u.a. auch Möglichkeit verloren, die Umsetzung der Gewaltenteilung zwischen Exekutive und Legislative vollständig mit technischen Mitteln zu gewährleisten (mindestens kann beispielsweise immer die Verfügbarkeit beeinträchtigt werden).
* Schlecht, weil viele technische Kommunikations-Metadaten (wer kommuniziert mit wem usw.) an einer zentralen Stelle anfallen. Dies steht im Widerspruch zum Privacy-by-Design-Ansatz.
* Schlecht, weil dieser Ansatz aufgrund der in den jeweiligen Rechtsgrundlagen der Bestandssysteme definierten heterogenen Betriebsverantwortung (Postfach eines Nutzerkontos gemäß § 2 Abs. 7 S. 2 OZG, besonderes elektronisches Anwaltspostfach gemäß § 31a BRAO, ELSTER-Verfahren nach § 87a AO, etc.) eine Anpassung des bestehenden rechtlichen Rahmen erforderlich macht


## Betriebsvariante 2: Föderierte d-box

Statt eines einzelnen Systems besteht die d-box hier aus mehreren föderierten d-box-Systemen. Die d-box Gemeinschaftsinstanz ist das Standard-Backend. Sie enthält die Web-App und wird von Organisationssoftware und Privatpersonen genutzt, von Privatpersonen direkt oder über weitere Clients wie die D-App. Behörden ohne eigene d-box schließen sich an die d-box Gemeinschaftsinstanz an (exemplarisch Behörde A und B): Behörde A nutzt ein Fachverfahren, das mit der d-box Gemeinschaftsinstanz spricht, Behörde B nutzt deren Web-App direkt. Behörden können alternativ eine eigene d-box hosten (exemplarisch Behörde C und D): Ihr Fachverfahren spricht dann mit dieser. Die Systeme tauschen Nachrichten über die Föderation aus (Server-Server), damit mehrere Behörden am selben Vorgang beteiligt sein können, auch wenn sie unterschiedliche d-box-Systeme nutzen. Alle d-box-Systeme sind an ID-Provider, externe Dienste sowie Fremd- und Altsysteme angebunden. Mitarbeiter:innen der Organisationen können die Web-App der d-box Gemeinschaftsinstanz ebenfalls direkt nutzen.

### Pro
- Aus Privatsphäre-Sicht bieten verteilte Systeme gegenüber einem rein zentralen System häufig Vorteile, da sie eine Reduktion von zentral anfallenden Metadaten inhärent fördern
- Gleichzeitig entfällt in verteilten Systemen der Single Point of Failure eines zentralen Systems hinsichtlich der Verfügbarkeit.
- Zur Erreichung einer hohen Unabhängigkeit/Souveränität beteiligter Akteure erscheint eine Flexibilität zum Betrieb eigener Backend-Systeme wünschenswert. Gleichzeitig sollten die Hürden zur Nutzung der Infrastruktur möglichst stark reduziert werden.
- Gut, weil dieser hybride Ansatz die Komplexität für Clients reduziert (Clients müssen mit nur genau einem Backend-System interagieren).
- Gut, weil durch die Bereitstellung von zentralen Backend-Systemen für verschiedene Stakeholdergruppen die Komplexität für Stakeholder, die sich auf diese zentrale Infrastruktur verlassen wollen, verringert wird, während die Flexibilität für diejenigen erhalten bleibt, die stattdessen eigene Backend-Systeme betreiben möchten
- Gut, weil dieser Ansatz unter dem Gesichtspunkt der Souveränität ideal ist (einschließlich einer einfachen Umsetzung der Gewaltenteilung)
- Gut, weil Dezentralisierung mit einem hohen Maß an Privatsphäre einhergeht (Privacy-by-Design-Ansatz)
- Gut, da dieser Ansatz aufgrund der inhärent erweiterbaren Architektur eine Integration weiterer Stakeholdergruppen und potenziell die Interoperabilität mit EU-Systemen erleichtert.
- Gut, weil Zero-Trust-Eigenschaften in dezentralen Systemen aufgrund der geringeren Kumulation von notwendigem Vertrauen an zentraler Stelle besser umgesetzt werden können als in zentralen Systemen (Security-by-Design-Ansatz)

### Neutral
- Neutral, weil dieser Ansatz durch die Möglichkeit, bestehende Infrastrukturen beizubehalten und deren Backend-Systeme interoperabel in den Kommunikationsverbund zu integrieren, vergleichsweise gut mit dem bestehenden rechtlichen Rahmen vereinbar ist.
- Neutral, weil bestehende Infrastrukturen zwar weiterbestehen können, aber (teilweise stark) angepasst werden müssen, um eine übergreifende Interoperabilität zu ermöglichen (mittlere/hohe Transformationskosten, große Kosteneinsparungen in der Zukunft).
### Con
- Verteilte Systeme erhöhen im Allgemeinen die Komplexität und damit die Entwicklungs- und Bereitstellungskosten.
- Schlecht, weil dieser Ansatz eine Interoperabilität der Backend-Systeme erfordert und daher eine inhärent höhere technische Komplexität mit sich bringt als Option 1.
- Verfügbarkeitsanforderungen müssen in verteilten Systemen dezentral umgesetzt werden. Weil mehr Akteure involviert sind, kann deren dezentrale Realisierung in Summe einen höheren Aufwand bedeuten.
- Sicherheitsgarantien (insb. hinsichtlich der Betriebssicherheit) sind in verteilten Systemen tendenziell schwieriger durchzusetzen, u.a. auch deshalb, weil mehr Akteure und technische Systeme involviert sind. Der Einsatz von Technologien wie einer Ende-zu-Ende-Verschlüsselung kann dem entgegenwirken, Risiken im Betrieb jedoch nicht vollständig abschwächen.



```mermaid
C4Context
    title d-box: System Context, föderiert

    Person(org, "Mitarbeiter:in, Organisation", "Unternehmen, Vereine")
    Person(behoerde_a, "Sachbearbeiter:in, Behörde A", "auch Justiz")
    Person(behoerde_b, "Sachbearbeiter:in, Behörde B", "auch Justiz")
    Person(behoerde_c, "Sachbearbeiter:in, Behörde C", "auch Justiz")
    Person(behoerde_d, "Sachbearbeiter:in, Behörde D", "auch Justiz")

    System_Ext(orgsw, "Organisationssoftware", "z.B. ERP, Flottenverwaltung; nutzt das SDK")
    System_Ext(fach_a, "Fachverfahren in Behörde A", "nutzt das SDK")
    System(platzhalter_0, " ")
    System_Ext(fach_c, "Fachverfahren in Behörde C", "nutzt das SDK")
    System_Ext(fach_d, "Fachverfahren in Behörde D", "nutzt das SDK")

    Person(person, "Privatperson")
    System(dbox_std, "d-box Gemeinschaftsinstanz", "Web-App, SDK, API, Backend")
    System(platzhalter_1, " ")
    System(dbox_beh_c, "d-box Behörde C", "SDK, API, Backend")
    System(platzhalter_2, " ")

    System_Ext(dapp, "Weitere Clients", "z. B. D-App, Bundesportal, Kommunalportal; binden den Postfach-Zugang ein")
    System(platzhalter_3, " ")
    System(platzhalter_4, " ")
    System(platzhalter_5, " ")
    System(dbox_beh_d, "d-box Behörde D", "SDK, API, Backend")

    System(platzhalter_6, " ")
    System_Ext(idp, "ID-Provider", "z. B. BundID, MUK, eID, EUDI-Wallet, EBW")
    System_Ext(dienste, "Externe Dienste", "Zeitstempel, Push, E-Mail")
    System_Ext(fremd, "Fremd- und Altsysteme", "z. B. EGVP, ZBP")

    Rel(org, orgsw, "nutzt")
    Rel(org, dbox_std, "nutzt")
    Rel(person, dbox_std, "nutzt")
    Rel(person, dapp, "nutzt")
    Rel(behoerde_a, fach_a, "nutzt")
    Rel(behoerde_b, dbox_std, "nutzt")
    Rel(behoerde_c, fach_c, "nutzt")
    Rel(behoerde_d, fach_d, "nutzt")
    Rel(orgsw, dbox_std, "nutzt")
    Rel(dapp, dbox_std, "nutzen")
    Rel(fach_a, dbox_std, "nutzt")
    Rel(fach_c, dbox_beh_c, "nutzt")
    Rel(fach_d, dbox_beh_d, "nutzt")
    BiRel(dbox_std, dbox_beh_c, "Föderation", "Server-Server")
    BiRel(dbox_std, dbox_beh_d, "Föderation", "Server-Server")
    BiRel(dbox_beh_c, dbox_beh_d, "Föderation", "Server-Server")
    Rel(dbox_std, idp, "Authentisierung")
    Rel(dbox_std, dienste, "Quittung, Benachrichtigung")
    BiRel(dbox_std, fremd, "Konverter, Fassade")
    Rel(dbox_beh_c, idp, "Authentisierung")
    Rel(dbox_beh_c, dienste, "Quittung, Benachrichtigung")
    BiRel(dbox_beh_c, fremd, "Konverter, Fassade")
    Rel(dbox_beh_d, idp, "Authentisierung")
    Rel(dbox_beh_d, dienste, "Quittung, Benachrichtigung")
    BiRel(dbox_beh_d, fremd, "Konverter, Fassade")

    %% Farben: Privatpersonen und Organisationen grün, Verwaltung orange
    UpdateElementStyle(org, $bgColor="#1E6B3A", $borderColor="#124527", $fontColor="white")
    UpdateElementStyle(person, $bgColor="#1E6B3A", $borderColor="#124527", $fontColor="white")
    UpdateElementStyle(orgsw, $bgColor="#4E9A68", $borderColor="#2F7049", $fontColor="white")
    UpdateElementStyle(dapp, $bgColor="#4E9A68", $borderColor="#2F7049", $fontColor="white")
    UpdateElementStyle(behoerde_a, $bgColor="#8A3F12", $borderColor="#5C290B", $fontColor="white")
    UpdateElementStyle(behoerde_b, $bgColor="#8A3F12", $borderColor="#5C290B", $fontColor="white")
    UpdateElementStyle(behoerde_c, $bgColor="#8A3F12", $borderColor="#5C290B", $fontColor="white")
    UpdateElementStyle(behoerde_d, $bgColor="#8A3F12", $borderColor="#5C290B", $fontColor="white")
    UpdateElementStyle(fach_a, $bgColor="#C9733A", $borderColor="#9C5326", $fontColor="white")
    UpdateElementStyle(fach_c, $bgColor="#C9733A", $borderColor="#9C5326", $fontColor="white")
    UpdateElementStyle(fach_d, $bgColor="#C9733A", $borderColor="#9C5326", $fontColor="white")

    UpdateElementStyle(platzhalter_0, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_1, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_2, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_3, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_4, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_5, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_6, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateLayoutConfig($c4ShapeInRow="5", $c4BoundaryInRow="1")
```
## Beide Varianten im Vergleich zu dezentralem Betrieb / eigenen Backends
Varianten in denen Teilnehmer:innen eigene Backends vollständig eigenständig oder nach Registrierung betreiben können.
### Pro
- Gut: Die Komplexität des Systems sinkt durch die Einschränkung und vollständige Bekanntheit aller Betreiber.
- Gut: Das zu erwartende Laufzeitverhalten von durch Dritte betriebenen Postfach-Backends kann unmittelbar und Vorhinein verifiziert werden 
### Neutral

### Con
- Schlecht: Der Anschluss an das Gesamtsystem über eigen betriebene Systeme wird unmöglich.
## Nicht eingezeichnet

Aus Gründen der Übersichtlichkeit – oder weil ihre Rolle noch nicht geklärt ist – sind folgende Teile nicht eingezeichnet:

- Weitere möglicherweise relevante, externe Systeme aus der Komponentenübersicht:
  - PKI: Zertifikate für die Systeme der Organisationen und die APIs der Postfach-Backends.
  - Siegeldienst: qualifiziertes elektronisches Siegeln von Dokumenten vor dem Versand.
  - Wallet-Adapter/ZID: Ausstellung von Nachweisen in die EUDI-Wallet.
  - Malware-Scanner: prüft empfangene Nachrichten im Machtbereich des E2EE-Endpunkts, also bei der empfangenden Organisation.
  - FöPD: Autorisierung von System-zu-System-Zugriffen. Ob sie der Autorisierungsinfrastruktur (AP-API) des IT-PLR entspricht, ist zu klären.
- Systeme der Verwaltungsprozesse ohne direkte Beziehung zur d-box: Online-Dienste und Serviceportale für die Antragstellung, NOOTS (Datenabruf) und die zentrale Bezahlinfrastruktur des D-Stack. Sie werden von den Fachverfahren genutzt. Die Bezahlinfrastruktur wäre nur einzuzeichnen, wenn Zahlungsaufforderungen über die d-box zugestellt werden.
- Rechtliche und regulatorische Vorgaben, z. B. eIDAS, NIS2 (BSIG), IT-Grundschutz und ISO 27001: Sie sind keine Systeme und stehen in den [Pflichten](../pflichten.md).

## Offene Punkte

- Verschlüsselung: Nachrichten und Anhänge werden im Client (SDK) Ende-zu-Ende-verschlüsselt, das Backend speichert nur Chiffrat. Offen ist, welche Metadaten (Kommunikationsbeziehungen, Adressen, Profileinträge) unverschlüsselt bleiben.
- Adressierung: noch nicht entschieden. Mit pseudonymer Adresse je Bereich und föderiertem Adressregister (ZaPuK ADR-1105, ADR-1111) liegen Adressregister und Zuordnungsdienst innerhalb der d-box. Mit einem zentralen Verzeichnis mit Kennung, z. B. dem Melderegister, käme ein externes System hinzu.
- FIT-Connect: Online-Dienste können Anträge über FIT-Connect an Fachverfahren übermitteln, Bescheid und weitere Kommunikation laufen über die d-box (Rückkanal ins Postfach). Die d-box baut möglicherweise auf FIT-Connect-SDK und -SSP auf. Offen ist, wie ein über FIT-Connect eingegangener Antrag mit der Kommunikation in der d-box verknüpft wird, ob und wie sich ein Rückkanal von FIT-Connect davon abgrenzt und ob FIT-Connect als Nachbarsystem der Fachverfahren eingezeichnet werden soll. Offen ist auch, ob sich FIT-Connect und die d-box langfristig Transportinfrastruktur teilen.
