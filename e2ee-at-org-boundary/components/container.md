# Container (C4 Ebene 2)

Oberfläche bzw. Anwendung und Client SDK liegen im selben Container; die Oberfläche nutzt das SDK. Diese Beziehung ist zur Übersicht nicht eingezeichnet.

```mermaid
C4Container
    title d-box: Container

    Person(org, "Organisation", "Unternehmen, Vereine")
    Person(behoerde, "Behörde")
    Person(person, "Person")
    
    Container_Ext(orgsw, "Eigene Software der Organisation", "z. B. ERP, Flottenverwaltung")
    Container_Ext(fv, "Fachverfahren der Behörde")

    System_Boundary(d_box, "d-box") {
        Container(api, "API")
        Container(sdk, "Client SDK")
        Container(webapp, "Single-Page-App (Browser)")
        Container(postfach, "d-box Postfach (Nachrichtenserver, Anhangspeicher, Quittungsdienst)")
    }

    Rel(webapp, sdk, "bindet ein")
    
    Rel(person, webapp, "liest, sendet Nachrichten")
    Rel(org, webapp, "liest, sendet Nachrichten")
    Rel(behoerde, webapp, "liest, sendet Nachrichten")

    Rel(behoerde, fv, "bearbeitet Vorgänge")
    Rel(org, orgsw, "verwendet")
    
    Rel(orgsw, sdk, "bindet ein")
    
    Rel(fv, sdk, "bindet ein")
    Rel(api, postfach, "speichert, liest verschlüsselt")
    
    Rel(sdk, api, "ruft auf")

    UpdateLayoutConfig($c4ShapeInRow="3")
```

## Fehlende Elemente

- Wo findet die Verschlüsselung statt?
- Welche Daten werden in verschlüsselter Form übertragen?
