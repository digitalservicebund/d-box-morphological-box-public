# Container (C4 Ebene 2)

Oberfläche bzw. Anwendung und Client SDK liegen im selben Container; die Oberfläche nutzt das SDK. Diese Beziehung ist zur Übersicht nicht eingezeichnet.

```mermaid
C4Container
    title d-box: Container

    Person(person, "Person")
    Person(org, "Organisation", "Unternehmen, Vereine")
    Person(behoerde, "Behörde")

    System_Boundary(webapp_b, "Web-App Client") {
        Container_Boundary(webapp_spa_b, "Single-Page-App (Browser)") {
            Component(webapp, "Oberfläche")
            Component(sdk_web, "Client SDK")
        }
    }

    System_Boundary(orgsw_b, "Unternehmenssoftware Client") {
        Container_Boundary(orgsw_app_b, "Eigene Software der Organisation") {
            Component(orgsw, "Anwendung", "z. B. ERP, Flottenverwaltung")
            Component(sdk_org, "Client SDK", "Ver- und Entschlüsselung")
        }
    }

    System_Boundary(fv_b, "Fachverfahren Client") {
        Container_Boundary(fv_app_b, "Fachverfahren der Behörde") {
            Component(fv, "Fachanwendung")
            Component(sdk_fv, "Client SDK", "Ver- und Entschlüsselung")
        }
    }

    System_Boundary(backend_b, "Backend") {
        Container(api, "API")
        Container(postfach, "d-box Postfach (Backend)")
    }

    Boundary(extern_b, "Externe Systeme") {
        System_Ext(idp, "ID-Provider", "z. B. eID, MUK, ELSTER")
    }

    Rel(person, webapp, "")
    Rel(org, webapp, "")
    Rel(behoerde, webapp, "")
    Rel(org, orgsw, "liest, empfängt, sendet Post", "P6")
    Rel(behoerde, fv, "")
    Rel(sdk_web, idp, "Holt Token")
    Rel(sdk_org, idp, "Holt Token")
    Rel(sdk_fv, idp, "Holt Token")
    Rel(sdk_web, api, "")
    Rel(sdk_org, api, "empfängt und sendet verschlüsselt", "P6")
    Rel(sdk_fv, api, "", "B1")
    Rel(api, idp, "Prüft Token")
    Rel(api, postfach, "")

    UpdateLayoutConfig($c4ShapeInRow="3", $c4BoundaryInRow="3")
```

## Fehlende Elemente

- Wo findet die Verschlüsselung statt?
- Welche Daten werden in verschlüsselter Form übertragen?
