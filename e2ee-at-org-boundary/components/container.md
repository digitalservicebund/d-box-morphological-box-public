# Container (C4 Ebene 2)

Das Client SDK wird von d-box als Produkt bereitgestellt und in jeden Client eingebunden: in die Web-App, ins Fachverfahren und in die Software der Organisation. Die Clients (🔐) ver- und entschlüsseln mit dem SDK Ende-zu-Ende und übertragen nur Chiffrat an die API.

```mermaid
C4Container
    title d-box: Container

    Person(person, "Privatperson")
    Person(org, "Mitarbeiter:in <br>in  Organisation", "z.B. Unternehmen, Verein, ...")
    Person(behoerde, "Sachbearbeiter:in <br>in Behörde")

    Container_Ext(platzhalter, " ")
    Container_Ext(orgsw, "Software der Organisation", "", "z.B. ERP, Flottenverwaltung<br><br>🔐 Nutzt das d-box Client SDK.")
    Container_Ext(fv, "Fachverfahren", "", "🔐 Nutzt das d-box Client SDK.")

    System_Boundary(d_box, "d-box Server (Open Source, gehostet)") {
        Container(webapp, "d-box Web-App", "", "Läuft in verbreiteten (auch mobilen) Web-Browsern.<br><br>Fall-Back für Organisationen und Behörden, wenn keine Software verfügbar ist <br>(hier nicht abgebildet).<br><br>🔐 Nutzt das d-box Client SDK.")
        Container(api, "d-box API", "", "Öffentliche Schnittstelle<br><br>Stellt spezifizierte d-Box-Funktionalität kontrolliert für Clients bereit.")
        Container(backend, "d-box Backend","", "Implementierung der d-Box-Funktionalität <br>(Nachrichtenaustausch, Anhänge, Nachweise, ...)")
    }

    System_Boundary(d_box_sdk, "d-box SDK (Open Source Software)") {
        Container(sdk, "d-box Client SDK/Library", "", "Wird als OpenSource-Produkt von d-box angeboten <br>und in Clients eingebunden.<br><br>Verschlüsselt und entschlüsselt Ende-zu-Ende, verwaltet Schlüssel")
    }

    Rel(org, orgsw, "arbeitet mit")
    Rel(behoerde, fv, "bearbeitet Vorgänge in")

    Rel(person, webapp, "liest und schreibt <br>Klartext-Nachrichten", "HTTPS")

    Rel(orgsw, api, "authentifiziert und <br>überträgt Chiffrat", "HTTPS", "", $offsetY="-40")
    Rel(fv, api, "authentifiziert und <br>überträgt Chiffrat", "HTTPS", "", $offsetY="-40")
    Rel(webapp, api, "authentifiziert und <br>überträgt Chiffrat", "HTTPS", "", $offsetX="-40")
    Rel(api, backend, "speichert und liest <br>Chiffrat", "", "", $offsetX="-40")

    UpdateElementStyle(platzhalter, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateLayoutConfig($c4ShapeInRow="3")
```
