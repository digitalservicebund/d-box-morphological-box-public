# Container (C4 Ebene 2)

Oberfläche bzw. Anwendung und Client SDK liegen im selben Container; die Oberfläche nutzt das SDK. Diese Beziehung ist zur Übersicht nicht eingezeichnet.

```mermaid
C4Container
    title d-box: Container

    Person(org, "Mitarbeiter:in <br>in  Organisation", "z.B. Unternehmen, Verein, ...")
    Person(behoerde, "Sachbearbeiter:in <br>in Behörde")
    Person(person, "Privatperson")
    
    Container_Ext(orgsw, "Software der Organisation", "", "z.B. ERP, Flottenverwaltung")
    Container_Ext(fv, "Fachverfahren")

    System_Boundary(d_box, "d-box") {
        Container(api, "d-box API", "", "Öffentliche Schnittstelle<br><br>Stellt spezifizierte d-Box-Funktionalität kontrolliert für Clients bereit.")
        Container(sdk, "🔐 d-box Client SDK/Library", "", "Wird als OpenSource-Produkt von d-box angeboten.<br><br>Läuft im Client <br>(Web-App, Fachverfahren, Organisationssoftware).<br><br>Verschlüsselt und entschlüsselt Ende-zu-Ende, verwaltet Schlüssel")

        Container(webapp, "d-box Web-App", "", "Läuft in verbreiteten (auch mobilen) Web-Browsern.<br><br>Fall-Back für Organisationen und Behörden, wenn keine Software verfügbar ist.")
        Container(postfach, "d-box Server","", "Implementierung der d-Box-Funktionalität <br>(Nachrichtenaustausch, Anhänge, Nachweise, ...)")
    }

    Rel(org, orgsw, "arbeitet mit", $offsetX="-35")
    Rel(behoerde, fv, "bearbeitet Vorgänge in", "", "", $offsetX="-55")

    Rel(person, webapp, "liest und schreibt <br>Klartext-Nachrichten", "HTTPS", "", $offsetX="10", $offsetY="40")
    Rel(behoerde, webapp, "liest und schreibt <br>Klartext-Nachrichten", "HTTPS", "", $offsetX="0", $offsetY="40")
    Rel(org, webapp, "liest und schreibt <br>Klartext-Nachrichten", "HTTPS", "", $offsetX="-5", $offsetY="37")

    Rel(orgsw, sdk, "bindet ein <br>und stellt Funktionen in <br>der Software zur Verfügung",$offsetX="-110", $offsetY="-15")
    Rel(fv, sdk, "bindet ein <br>und stellt Funktionen im <br>Fachverfahren zur Verfügung", $offsetX="-80", $offsetY="-10")

    Rel(sdk, api, "überträgt <br>Chiffrat", "HTTPS", "", $offsetX="-20", $offsetY="10")
    Rel(webapp, sdk, "bindet ein <br>und nutzt", $offsetX="-20", $offsetY="10")
    Rel(api, postfach, "speichert und liest <br>Chiffrat")

    UpdateLayoutConfig($c4ShapeInRow="3")
```

## Fehlende Elemente

- Wo findet die Verschlüsselung statt?
- Welche Daten werden in verschlüsselter Form übertragen?
