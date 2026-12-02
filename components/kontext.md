# Kontext (C4 Ebene 1)

```mermaid
C4Context
    title d-box: System Context

    Boundary(nutzende_b, "Nutzende") {
        Person(person, "Person")
        Person(org, "Organisation", "Unternehmen, Vereine")
        Person(behoerde, "Behörde")
    }

    Boundary(clients_b, "Clients") {
        System_Boundary(webapp_b, "Web-App Client") {
            System(webapp, "Web-App Client")
            System(sdk_web, "Client SDK")
        }

        System_Boundary(orgsw_b, "Fachverfahren / Organisationssoftware") {
            System(orgsw, "Fachverfahren / Organisationssoftware")
            System(sdk_org, "Client SDK")
        }
    }

    Boundary(backend_b, "Backend") {
        System(api, "API")
        System(postfach, "d-box Postfach (Backend)")
    }

    System_Ext(idp, "ID-Provider", "z. B. eID, MUK, ELSTER")

    Boundary(fehlend_b, "Fehlende Elemente") {
        System(fehlend_verschl_ort, "Wo findet die Verschlüsselung statt")
        System(fehlend_verschl_daten, "Welche Daten werden in verschlüsselter Form übertragen")
    }

    Rel(person, webapp, "Liest und schreibt Nachrichten", "Browser, HTTPS")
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

    UpdateLayoutConfig($c4ShapeInRow="3", $c4BoundaryInRow="1")
```
