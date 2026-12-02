# Kontext (C4 Ebene 1)

```mermaid
C4Context
    title d-box: System Context

    Person(person, "Person")
    Person(org, "Organisation", "Unternehmen, Vereine")
    Person(behoerde, "Behörde")

    System_Boundary(webapp_b, "Web-App Client") {
        Container_Boundary(webapp_spa_b, "Single-Page-App (Browser)") {
            Component(webapp, "Oberfläche")
            Component(sdk_web, "Client SDK")
        }
    }

    System_Boundary(orgsw_b, "Fachverfahren / Organisationssoftware Client") {
        Container_Boundary(orgsw_app_b, "Fachanwendung") {
            Component(orgsw, "Oberfläche")
            Component(sdk_org, "Client SDK")
        }
    }

    System_Boundary(backend_b, "Backend") {
        Container(api, "API")
        Container(postfach, "d-box Postfach (Backend)")
    }

    System_Ext(idp, "ID-Provider", "z. B. eID, MUK, ELSTER")

    Boundary(fehlend_b, "Fehlende Elemente") {
        System(fehlend_verschl_ort, "Wo findet die Verschlüsselung statt")
        System(fehlend_verschl_daten, "Welche Daten werden in verschlüsselter Form übertragen")
    }

    Rel(person, webapp, "")
    Rel(org, orgsw, "")
    Rel(behoerde, orgsw, "")
    Rel(org, webapp, "")
    Rel(behoerde, webapp, "")
    Rel(webapp, sdk_web, "")
    Rel(orgsw, sdk_org, "")
    Rel(sdk_web, api, "")
    Rel(sdk_org, api, "")
    Rel(api, postfach, "")
    Rel(sdk_web, idp, "Holt Token")
    Rel(sdk_org, idp, "Holt Token")
    Rel(api, idp, "Prüft Token")
```
