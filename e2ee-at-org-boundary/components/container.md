# Container (C4 Ebene 2)

Das Client SDK wird von d-box als Produkt bereitgestellt und in jeden Client eingebunden: in die Web-App, ins Fachverfahren und in die Software der Organisation. Die Clients (🔐) ver- und entschlüsseln mit dem SDK Ende-zu-Ende und übertragen nur Chiffrat an die API.

## 1. Überblick

```mermaid
C4Container
    title d-box: Container

    Person(person, "Privatperson")
    Person(org, "Mitarbeiter:in <br>in  Organisation", "z.B. Unternehmen, Verein, ...")
    Person(behoerde, "Sachbearbeiter:in <br>in Behörde")

    Container_Ext(platzhalter, " ")
    Container_Ext(orgsw, "Software der Organisation", "", "z.B. ERP, Flottenverwaltung<br><br>🔐 Nutzt das d-box Client SDK <br>zur Verschlüsselung.")
    Container_Ext(fv, "Fachverfahren", "", "🔐 Nutzt das d-box Client SDK <br>zur Verschlüsselung.")

    System_Boundary(d_box, "d-box Service (Open Source, gehostet)") {
        Container(webapp, "d-box Web-App", "", "Läuft in verbreiteten (auch mobilen) Web-Browsern.<br><br>Fall-Back für Organisationen und Behörden, wenn keine Software verfügbar ist <br>(hier nicht abgebildet).<br><br>🔐 Nutzt das d-box Client SDK <br>zur Verschlüsselung.")
        Container(platzhalter_web_1, " ")
        Container(platzhalter_web_2, " ")
        Container(platzhalter_api, " ")
        Container(api, "d-box API", "", "Öffentliche Schnittstelle<br><br>Stellt spezifizierte d-Box-Funktionalität kontrolliert für Clients bereit.")
        Container(platzhalter_backend, " ")
        Container(platzhalter_backend_2, " ")
        Container(backend, "d-box Backend","", "Implementierung der d-Box-Funktionalität <br>(Nachrichtenaustausch, Anhänge, Nachweise, ...)")
    }

    System_Boundary(d_box_sdk, "d-box SDK (Open Source Software)") {
        Container(sdk, "🔐 d-box Client SDK/Library", "", "Wird als OpenSource-Produkt von d-box angeboten <br>und in Clients eingebunden.<br><br>🔐 Verschlüsselt und entschlüsselt Ende-zu-Ende, verwaltet Schlüssel")
    }

    Rel(org, orgsw, "arbeitet mit")
    Rel(behoerde, fv, "bearbeitet Vorgänge in")

    Rel(person, webapp, "liest und schreibt <br>Klartext-Nachrichten", "HTTPS")

    Rel(orgsw, api, "authentifiziert und <br>überträgt Chiffrat", "HTTPS")
    Rel(fv, api, "authentifiziert und <br>überträgt Chiffrat", "HTTPS")
    Rel(webapp, api, "authentifiziert und <br>überträgt Chiffrat", "HTTPS")
    Rel(api, backend, "speichert und liest <br>Chiffrat")

    UpdateElementStyle(platzhalter, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_web_1, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_web_2, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_api, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_backend, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_backend_2, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(sdk, $bgColor="lightgreen", $borderColor="green", $fontColor="black")
    UpdateLayoutConfig($c4ShapeInRow="3")
```

## 2. Einbindung des Client SDK

```mermaid
C4Container
    title d-box: Container mit Einbindung des Client SDK

    Person(person, "Privatperson")
    Person(org, "Mitarbeiter:in <br>in  Organisation", "z.B. Unternehmen, Verein, ...")
    Person(behoerde, "Sachbearbeiter:in <br>in Behörde")

    Container_Ext(platzhalter, " ")
    Container_Ext(orgsw, "Software der Organisation", "", "z.B. ERP, Flottenverwaltung<br><br>🔐 Nutzt das d-box Client SDK <br>zur Verschlüsselung.")
    Container_Ext(fv, "Fachverfahren", "", "🔐 Nutzt das d-box Client SDK <br>zur Verschlüsselung.")

    System_Boundary(d_box, "d-box Service (Open Source, gehostet)") {
        Container(webapp, "d-box Web-App", "", "Läuft in verbreiteten (auch mobilen) Web-Browsern.<br><br>Fall-Back für Organisationen und Behörden, wenn keine Software verfügbar ist <br>(hier nicht abgebildet).<br><br>🔐 Nutzt das d-box Client SDK <br>zur Verschlüsselung.")
        Container(platzhalter_web_1, " ")
        Container(platzhalter_web_2, " ")
        Container(platzhalter_api, " ")
        Container(api, "d-box API", "", "Öffentliche Schnittstelle<br><br>Stellt spezifizierte d-Box-Funktionalität kontrolliert für Clients bereit.")
        Container(platzhalter_backend, " ")
        Container(platzhalter_backend_2, " ")
        Container(backend, "d-box Backend","", "Implementierung der d-Box-Funktionalität <br>(Nachrichtenaustausch, Anhänge, Nachweise, ...)")
    }

    System_Boundary(d_box_sdk, "d-box SDK (Open Source Software)") {
        Container(sdk, "🔐 d-box Client SDK/Library", "", "Wird als OpenSource-Produkt von d-box angeboten <br>und in Clients eingebunden.<br><br>🔐 Verschlüsselt und entschlüsselt Ende-zu-Ende, verwaltet Schlüssel")
    }

    Rel(org, orgsw, "arbeitet mit")
    Rel(behoerde, fv, "bearbeitet Vorgänge in")

    Rel(person, webapp, "liest und schreibt <br>Klartext-Nachrichten", "HTTPS")

    Rel(orgsw, api, "authentifiziert und <br>überträgt Chiffrat", "HTTPS")
    Rel(fv, api, "authentifiziert und <br>überträgt Chiffrat", "HTTPS")
    Rel(webapp, api, "authentifiziert und <br>überträgt Chiffrat", "HTTPS")
    Rel(api, backend, "speichert und liest <br>Chiffrat")

    Rel(orgsw, sdk, "bindet im Code ein")
    Rel(fv, sdk, "bindet im Code ein")
    Rel(webapp, sdk, "bindet im Code ein")

    UpdateElementStyle(platzhalter, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_web_1, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_web_2, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_api, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_backend, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_backend_2, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(sdk, $bgColor="lightgreen", $borderColor="green", $fontColor="black")
    UpdateRelStyle(orgsw, sdk, $lineColor="lightgreen", $textColor="lightgreen")
    UpdateRelStyle(fv, sdk, $lineColor="lightgreen", $textColor="lightgreen")
    UpdateRelStyle(webapp, sdk, $lineColor="lightgreen", $textColor="lightgreen")
    UpdateLayoutConfig($c4ShapeInRow="3")
```

## 3. Wahlweise Nutzung der Web-App

```mermaid
C4Container
    title d-box: Container mit wahlweiser Nutzung der Web-App

    Person(person, "Privatperson")
    Person(org, "Mitarbeiter:in <br>in  Organisation", "z.B. Unternehmen, Verein, ...")
    Person(behoerde, "Sachbearbeiter:in <br>in Behörde")

    Container_Ext(platzhalter, " ")
    Container_Ext(orgsw, "Software der Organisation", "", "z.B. ERP, Flottenverwaltung<br><br>🔐 Nutzt das d-box Client SDK <br>zur Verschlüsselung.")
    Container_Ext(fv, "Fachverfahren", "", "🔐 Nutzt das d-box Client SDK <br>zur Verschlüsselung.")

    System_Boundary(d_box, "d-box Service (Open Source, gehostet)") {
        Container(webapp, "d-box Web-App", "", "Läuft in verbreiteten (auch mobilen) Web-Browsern.<br><br>Fall-Back für Organisationen und Behörden, wenn keine Software verfügbar ist.<br><br>🔐 Nutzt das d-box Client SDK <br>zur Verschlüsselung.")
        Container(platzhalter_web_1, " ")
        Container(platzhalter_web_2, " ")
        Container(platzhalter_api, " ")
        Container(api, "d-box API", "", "Öffentliche Schnittstelle<br><br>Stellt spezifizierte d-Box-Funktionalität kontrolliert für Clients bereit.")
        Container(platzhalter_backend, " ")
        Container(platzhalter_backend_2, " ")
        Container(backend, "d-box Backend","", "Implementierung der d-Box-Funktionalität <br>(Nachrichtenaustausch, Anhänge, Nachweise, ...)")
    }

    System_Boundary(d_box_sdk, "d-box SDK (Open Source Software)") {
        Container(sdk, "🔐 d-box Client SDK/Library", "", "Wird als OpenSource-Produkt von d-box angeboten <br>und in Clients eingebunden.<br><br>🔐 Verschlüsselt und entschlüsselt Ende-zu-Ende, verwaltet Schlüssel")
    }

    Rel(org, orgsw, "arbeitet mit")
    Rel(behoerde, fv, "bearbeitet Vorgänge in")

    Rel(person, webapp, "liest und schreibt <br>Klartext-Nachrichten", "HTTPS")
    Rel(org, webapp, "nutzt wahlweise auch")
    Rel(behoerde, webapp, "nutzt wahlweise auch")

    Rel(orgsw, api, "authentifiziert und <br>überträgt Chiffrat", "HTTPS")
    Rel(fv, api, "authentifiziert und <br>überträgt Chiffrat", "HTTPS")
    Rel(webapp, api, "authentifiziert und <br>überträgt Chiffrat", "HTTPS")
    Rel(api, backend, "speichert und liest <br>Chiffrat")

    UpdateElementStyle(platzhalter, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_web_1, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_web_2, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_api, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_backend, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_backend_2, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(sdk, $bgColor="lightgreen", $borderColor="green", $fontColor="black")
    UpdateRelStyle(org, webapp, $lineColor="lightblue", $textColor="lightblue", $offsetY="-180")
    UpdateRelStyle(behoerde, webapp, $lineColor="lightblue", $textColor="lightblue", $offsetY="-180", $offsetX="100")
    UpdateLayoutConfig($c4ShapeInRow="3")
```

## Legende

| Darstellung | Bedeutung |
|---|---|
| Dunkelblaue Personen | Nutzer:innen der d-box-Funktionalität
| Grauer Container | Extern, nicht von d-box bereitgestellt |
| Blauer Container | Intern, von d-box bereitgestellt |
| 🔐 | Ver- und entschlüsselt mit dem d-box Client SDK. Terminiert die Ende-zu-Ende-Verschlüsselung |
| Hellgrüner Container | Das d-box Client SDK betreffend, von d-box bereitgestellt. |
| Gestrichelter Rahmen | Systemgrenze |
