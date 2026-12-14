# Kontext (C4 Ebene 1)

Verallgemeinerte Sicht auf Grundlage der [Komponentenübersicht](Komponentenuebersicht.md): die d-box als System, darum die Nutzergruppen, die infrastrukturnutzenden Systeme und die unterstützenden externen Systeme. Eingezeichnet ist, dass Sachbearbeiter:innen der Behörden Fachverfahren und Mitarbeiter:innen der Organisationen Organisationssoftware nutzen. Dass Privatpersonen Fachportale nutzen, ist aus Gründen der Übersichtlichkeit nicht eingezeichnet. Der Aufbau im Inneren folgt in [container.md](container.md).

## Betriebsvariante 1: Zentraler Betrieb

```mermaid
C4Context
    title d-box: System Context

    Person(org, "Mitarbeiter:in, Organisation", "Unternehmen, Vereine")
    Person(person, "Privatperson")
    Person(behoerde, "Sachbearbeiter:in, Behörde", "auch Justiz")

    System_Ext(orgsw, "Organisationssoftware", "z.B. ERP, Flottenverwaltung; nutzt das SDK")
    System(dbox, "d-box", "Web-App, SDK, API, Backend")
    System_Ext(fach, "Fachverfahren und Fachportale", "nutzen das SDK")

    System_Ext(idp, "ID-Provider", "BundID, MUK, eID, EUDI-Wallet, EBW")
    System_Ext(dienste, "Externe Dienste", "Zeitstempel, Push, E-Mail")
    System_Ext(fremd, "Fremd- und Altsysteme", "EGVP, ZBP")

    Rel(person, dbox, "nutzt")
    Rel(org, dbox, "nutzt")
    Rel(behoerde, dbox, "nutzt")
    Rel(behoerde, fach, "nutzt")
    Rel(org, orgsw, "nutzt")
    Rel(fach, dbox, "nutzen", "", "", $offsetX="-10", $offsetY="10")
    Rel(orgsw, dbox, "nutzt", "", "", $offsetX="-30", $offsetY="10")
    Rel(dbox, idp, "Authentisierung")
    Rel(dbox, dienste, "Quittung, Benachrichtigung")
    BiRel(dbox, fremd, "Konverter, Fassade")

    UpdateLayoutConfig($c4ShapeInRow="3", $c4BoundaryInRow="1")
```

## Betriebsvariante 2: Föderierte d-box

Statt eines einzelnen Systems besteht die d-box hier aus mehreren föderierten d-box-Systemen. Die d-box Gemeinschaftsinstanz enthält die Web-App und wird von Organisationssoftware und Privatpersonen genutzt. Behörden ohne eigene d-box schließen sich an die d-box Gemeinschaftsinstanz an (exemplarisch Behörde A und B): Ihr Fachverfahren spricht mit der d-box Gemeinschaftsinstanz. Behörden können alternativ eine eigene d-box hosten (exemplarisch Behörde C und D): Ihr Fachverfahren spricht dann mit dieser. Die Systeme tauschen Nachrichten über die Föderation aus (Server-Server), damit mehrere Behörden am selben Vorgang beteiligt sein können, auch wenn sie unterschiedliche d-box-Systeme nutzen. Alle d-box-Systeme sind an ID-Provider, externe Dienste sowie Fremd- und Altsysteme angebunden. Mitarbeiter:innen der Organisationen und Behörden können als Rückfallebene auch die Web-App der d-box Gemeinschaftsinstanz direkt nutzen; das ist aus Gründen der Übersichtlichkeit nicht eingezeichnet.

```mermaid
C4Context
    title d-box: System Context, föderiert

    Person(org, "Mitarbeiter:in, Organisation", "Unternehmen, Vereine")
    Person(person, "Privatperson")
    Person(behoerde_a, "Sachbearbeiter:in, Behörde A", "auch Justiz")
    Person(behoerde_b, "Sachbearbeiter:in, Behörde B", "auch Justiz")
    Person(behoerde_c, "Sachbearbeiter:in, Behörde C", "auch Justiz")
    Person(behoerde_d, "Sachbearbeiter:in, Behörde D", "auch Justiz")

    System_Ext(orgsw, "Organisationssoftware", "z.B. ERP, Flottenverwaltung; nutzt das SDK")
    System(platzhalter_1, " ")
    System_Ext(fach_a, "Fachverfahren in Behörde A", "nutzt das SDK")
    System_Ext(fach_b, "Fachverfahren in Behörde B", "nutzt das SDK")
    System_Ext(fach_c, "Fachverfahren in Behörde C", "nutzt das SDK")
    System_Ext(fach_d, "Fachverfahren in Behörde D", "nutzt das SDK")

    System(platzhalter_2, " ")
    System(platzhalter_3, " ")
    System(platzhalter_4, " ")
    System(platzhalter_5, " ")
    System(dbox_beh_c, "d-box Behörde C", "SDK, API, Backend")
    System(platzhalter_6, " ")

    System(platzhalter_7, " ")
    System(platzhalter_8, " ")
    System(platzhalter_9, " ")
    System(dbox_std, "d-box Gemeinschaftsinstanz", "Web-App, SDK, API, Backend")
    System(platzhalter_10, " ")
    System(dbox_beh_d, "d-box Behörde D", "SDK, API, Backend")

    System(platzhalter_11, " ")
    System(platzhalter_12, " ")
    System(platzhalter_13, " ")
    System(platzhalter_14, " ")
    System(platzhalter_15, " ")
    System(platzhalter_16, " ")

    System(platzhalter_17, " ")
    System(platzhalter_18, " ")
    System(platzhalter_19, " ")
    System_Ext(idp, "ID-Provider", "BundID, MUK, eID, EUDI-Wallet, EBW")
    System_Ext(dienste, "Externe Dienste", "Zeitstempel, Push, E-Mail")
    System_Ext(fremd, "Fremd- und Altsysteme", "EGVP, ZBP")

    Rel(org, orgsw, "nutzt")
    Rel(person, dbox_std, "nutzt")
    Rel(behoerde_a, fach_a, "nutzt")
    Rel(behoerde_b, fach_b, "nutzt")
    Rel(behoerde_c, fach_c, "nutzt")
    Rel(behoerde_d, fach_d, "nutzt")
    Rel(orgsw, dbox_std, "nutzt")
    Rel(fach_a, dbox_std, "nutzt")
    Rel(fach_b, dbox_std, "nutzt")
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
    UpdateElementStyle(behoerde_a, $bgColor="#8A3F12", $borderColor="#5C290B", $fontColor="white")
    UpdateElementStyle(behoerde_b, $bgColor="#8A3F12", $borderColor="#5C290B", $fontColor="white")
    UpdateElementStyle(behoerde_c, $bgColor="#8A3F12", $borderColor="#5C290B", $fontColor="white")
    UpdateElementStyle(behoerde_d, $bgColor="#8A3F12", $borderColor="#5C290B", $fontColor="white")
    UpdateElementStyle(fach_a, $bgColor="#C9733A", $borderColor="#9C5326", $fontColor="white")
    UpdateElementStyle(fach_b, $bgColor="#C9733A", $borderColor="#9C5326", $fontColor="white")
    UpdateElementStyle(fach_c, $bgColor="#C9733A", $borderColor="#9C5326", $fontColor="white")
    UpdateElementStyle(fach_d, $bgColor="#C9733A", $borderColor="#9C5326", $fontColor="white")

    UpdateElementStyle(platzhalter_1, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_2, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_3, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_4, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_5, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_6, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_7, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_8, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_9, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_10, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_11, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_12, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_13, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_14, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_15, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_16, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_17, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_18, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_19, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateLayoutConfig($c4ShapeInRow="6", $c4BoundaryInRow="1")
```

## Offene Punkte

- Verschlüsselung: Nachrichten und Anhänge werden im Client (SDK) Ende-zu-Ende-verschlüsselt, das Backend speichert nur Chiffrat. Offen ist, welche Metadaten (Kommunikationsbeziehungen, Adressen, Profileinträge) unverschlüsselt bleiben.
- Adressierung: noch nicht entschieden. Mit pseudonymer Adresse je Bereich und föderiertem Adressregister (ZaPuK ADR-1105, ADR-1111) liegen Adressregister und Zuordnungsdienst innerhalb der d-box. Mit einem zentralen Verzeichnis mit Kennung, z. B. dem Melderegister, käme ein externes System hinzu.
- Weitere externe Systeme aus der Komponentenübersicht sind hier zur Vereinfachung weggelassen: PKI, Siegeldienst, Wallet-Adapter/ZID, Malware-Scanner, FöPD.
