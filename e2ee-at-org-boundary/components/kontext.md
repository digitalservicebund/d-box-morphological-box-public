# Kontext (C4 Ebene 1)

Verallgemeinerte Sicht auf Grundlage der [Komponentenübersicht](Komponentenuebersicht.md): die d-box als ein System, darum die Nutzergruppen, die infrastrukturnutzenden Systeme und die unterstützenden externen Systeme. Eingezeichnet ist, dass Sachbearbeiter:innen der Behörden Fachverfahren und Mitarbeiter:innen der Organisationen Organisationssoftware nutzen. Dass Privatpersonen Fachportale nutzen, ist aus Gründen der Übersichtlichkeit nicht eingezeichnet. Der Aufbau im Inneren folgt in [container.md](container.md).

```mermaid
C4Context
    title d-box: System Context

    Person(org, "Mitarbeiter:in, Organisation", "Unternehmen, Vereine")
    Person(person, "Privatperson")
    Person(behoerde, "Sachbearbeiter:in, Behörde", "auch Justiz")

    System_Ext(orgsw, "Organisationssoftware", "z.B. ERP, Flottenverwaltung; nutzt das SDK")
    System(dbox, "d-box", "Web-App, SDK, API, Backend")
    System_Ext(fach, "Fachverfahren und Fachportale", "nutzen das SDK")

    System_Ext(idp, "ID-Provider", "BundID, MUK, eID")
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

## Föderierte d-box

Erweiterung der Kontextsicht: Statt eines einzelnen Systems besteht die d-box aus mehreren föderierten d-box-Elementen, darunter zwei d-box-Elemente von Behörden. Das Fachverfahren in Behörde A spricht mit der d-box Behörde A, das Fachverfahren in Behörde B mit der d-box Behörde B; Organisationssoftware A und B sowie Privatpersonen nutzen die d-box Service. Ein eigenes d-box-Element für Organisationen gibt es nicht. Die Elemente tauschen Nachrichten über die Föderation aus (Server-Server). Alle d-box-Elemente sind an ID-Provider, externe Dienste sowie Fremd- und Altsysteme angebunden. Mitarbeiter:innen der Organisationen und Behörden können als Rückfallebene auch die d-box Web-App (d-box Service) direkt nutzen; das ist aus Gründen der Übersichtlichkeit nicht eingezeichnet.

```mermaid
C4Context
    title d-box: System Context, föderiert

    Person(org_a, "Mitarbeiter:in, Organisation A", "Unternehmen, Vereine")
    Person(org_b, "Mitarbeiter:in, Organisation B", "Unternehmen, Vereine")
    Person(person, "Privatperson")
    Person(behoerde_a, "Sachbearbeiter:in, Behörde A", "auch Justiz")
    Person(behoerde_b, "Sachbearbeiter:in, Behörde B", "auch Justiz")

    System_Ext(orgsw_a, "Organisationssoftware A", "z.B. ERP, Flottenverwaltung; nutzt das SDK")
    System_Ext(orgsw_b, "Organisationssoftware B", "z.B. ERP, Flottenverwaltung; nutzt das SDK")
    System(platzhalter_1, " ")
    System_Ext(fach_a, "Fachverfahren in Behörde A", "nutzt das SDK")
    System_Ext(fach_b, "Fachverfahren in Behörde B", "nutzt das SDK")

    System(platzhalter_2, " ")
    System(platzhalter_3, " ")
    System(platzhalter_4, " ")
    System(dbox_beh_a, "d-box Behörde A", "SDK, API, Backend")
    System(platzhalter_5, " ")
    System(platzhalter_6, " ")
    System(platzhalter_7, " ")
    System(dbox_service, "d-box Service", "Web-App, SDK, API, Backend")
    System(platzhalter_8, " ")
    System(dbox_beh_b, "d-box Behörde B", "SDK, API, Backend")

    
    System(platzhalter_9, " ")
    System(platzhalter_10, " ")
    System(platzhalter_11, " ")
    
    System(platzhalter_12, " ")
    System(platzhalter_13, " ")


    System(platzhalter_14, " ")
    System(platzhalter_15, " ")
    %% System(platzhalter_16, " ")
    %% System(platzhalter_17, " ")
    %% System(platzhalter_18, " ")
    System_Ext(idp, "ID-Provider", "BundID, MUK, eID")
    System_Ext(dienste, "Externe Dienste", "Zeitstempel, Push, E-Mail")
    System_Ext(fremd, "Fremd- und Altsysteme", "EGVP, ZBP")

    Rel(org_a, orgsw_a, "nutzt")
    Rel(org_b, orgsw_b, "nutzt")
    Rel(person, dbox_service, "nutzt")
    Rel(behoerde_a, fach_a, "nutzt")
    Rel(behoerde_b, fach_b, "nutzt")
    Rel(orgsw_a, dbox_service, "nutzt")
    Rel(orgsw_b, dbox_service, "nutzt")
    Rel(fach_a, dbox_beh_a, "nutzt")
    Rel(fach_b, dbox_beh_b, "nutzt")

    BiRel(dbox_beh_a, dbox_beh_b, "Föderation", "Server-Server")
    BiRel(dbox_service, dbox_beh_a, "Föderation", "Server-Server")
    BiRel(dbox_service, dbox_beh_b, "Föderation", "Server-Server")

    Rel(dbox_service, idp, "Authentisierung")
    Rel(dbox_service, dienste, "Quittung, Benachrichtigung")
    BiRel(dbox_service, fremd, "Konverter, Fassade")
    
    Rel(dbox_beh_a, idp, "Authentisierung")
    Rel(dbox_beh_a, dienste, "Quittung, Benachrichtigung")
    BiRel(dbox_beh_a, fremd, "Konverter, Fassade")
    
    Rel(dbox_beh_b, idp, "Authentisierung")
    Rel(dbox_beh_b, dienste, "Quittung, Benachrichtigung")
    BiRel(dbox_beh_b, fremd, "Konverter, Fassade")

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
    %% UpdateElementStyle(platzhalter_16, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    %% UpdateElementStyle(platzhalter_17, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    %% UpdateElementStyle(platzhalter_18, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateLayoutConfig($c4ShapeInRow="5", $c4BoundaryInRow="1")
```

## Offene Punkte

- Verschlüsselung: Nachrichten und Anhänge werden im Client (SDK) Ende-zu-Ende-verschlüsselt, das Backend speichert nur Chiffrat. Offen ist, welche Metadaten (Kommunikationsbeziehungen, Adressen, Profileinträge) unverschlüsselt bleiben.
- Weitere externe Systeme aus der Komponentenübersicht sind hier zur Vereinfachung weggelassen: PKI, Siegeldienst, Wallet-Adapter/ZID, Malware-Scanner, FöPD.
