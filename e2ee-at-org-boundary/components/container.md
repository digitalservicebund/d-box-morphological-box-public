# Container (C4 Ebene 2)

Oberfläche bzw. Anwendung und Client SDK liegen im selben Container; die Oberfläche nutzt das SDK. Diese Beziehung ist zur Übersicht nicht eingezeichnet.

```mermaid
C4Container
    title d-box: Container

    Person(org, "Mitarbeiter:in, Organisation", "Unternehmen, Vereine")
    Person(behoerde, "Sachbearbeiter:in, Behörde")
    Person(person, "Privatperson")
    
    Container_Ext(orgsw, "Eigene Software der Organisation", "z. B. ERP, Flottenverwaltung")
    Container_Ext(fv, "Fachverfahren der Behörde")

    System_Boundary(d_box, "d-box") {
        Container(api, "API")
        Container(sdk, "Client SDK")
        Container(webapp, "Single-Page-App (Browser)")
        Container(postfach, "d-box Postfach (Nachrichtenserver, Anhangspeicher, Quittungsdienst)")
    }

    Rel(org, orgsw, "verwendet")
    Rel(behoerde, fv, "bearbeitet Vorgänge", "", "", $offsetX="-110")

    Rel(person, webapp, "liest / schreibt Nachrichten", "", "", $offsetX="10", $offsetY="40")
    Rel(behoerde, webapp, "liest / schreibt Nachrichten", "", "", $offsetX="0", $offsetY="40")
    Rel(org, webapp, "liest / schreibt Nachrichten", "", "", $offsetX="-5", $offsetY="37")

    Rel(orgsw, sdk, "bindet ein", "", "", $offsetX="-35", $offsetY="-15")
    Rel(fv, sdk, "bindet ein", "", "", $offsetX="-60")

    Rel(sdk, api, "ruft auf", "", "", $offsetX="-20", $offsetY="10")
    Rel(webapp, sdk, "bindet ein", "", "", $offsetX="-20", $offsetY="10")
    Rel(api, postfach, "speichert, liest verschlüsselt")

    UpdateLayoutConfig($c4ShapeInRow="3")
```

## Fehlende Elemente

- Wo findet die Verschlüsselung statt?
- Welche Daten werden in verschlüsselter Form übertragen?
