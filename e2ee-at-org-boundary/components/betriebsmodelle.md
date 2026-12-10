# Betriebsmodelle (C4 Ebene 2)

Drei Varianten, die Backends der d-box zu schneiden, auf Grundlage des Überblicks in [container.md](container.md). Oben stehen die Nutzenden (Privatpersonen, Organisationen), unten Verwaltung und Justiz, in der Mitte der d-box Service mit den Backends. Ein d-box Backend fasst hier d-box API und d-box Backend aus [container.md](container.md) zusammen. Die d-box Web-App wird von d-box gehostet und liegt deshalb innerhalb der d-box-Grenze.

Betriebsmodell meint hier den Schnitt der zentralen Backends. ZaPuK verwendet den Begriff anders: Dort legt das Betriebsmodell fest, welche Komponenten eine Organisation selbst betreibt (Minimalanbindung, Teilbetrieb, souveräner Betrieb mit eigenem Backend, ADR-1103).

Das Client SDK wird von d-box als Produkt bereitgestellt und in jeden Client eingebunden: in die Web-App, ins Fachverfahren und in die Software der Organisation. Die Clients (🔐) ver- und entschlüsseln mit dem SDK Ende-zu-Ende und übertragen nur Chiffrat an die API.

Alle Varianten zeigen dieselben vier Behörden-Archetypen; es ändert sich nur der Schnitt der Backends:

- Innen- und Sozialverwaltung: Das Fachverfahren bindet das d-box Client SDK ein und spricht direkt mit dem Backend.
- Finanzverwaltung: Zwischen Fachverfahren und d-box liegt das Fachportal Mein ELSTER, weil Postfach und Fachlogik dort eng gekoppelt sind. Nachrichten entstehen in den Systemen der Finanzverwaltung und liegen dort unverschlüsselt vor. Eine Zustell-Bridge in der ELSTER-Domäne stellt die für Menschen bestimmten Datenarten (z.B. Steuerbescheide) als Matrix-Client verschlüsselt in der d-box zu; Klartext gibt es nur in der ELSTER-Infrastruktur, nicht auf den Servern der d-box. Maschinell verarbeitete Datenarten bleiben bei ELSTER, Mein ELSTER bleibt dauerhaft parallel in Betrieb. In einer zweiten Stufe bindet die Finanzverwaltung die d-box über das SDK direkt ein: Sachbearbeiter:innen schreiben selbst, automatisch erzeugte Bescheide laufen über technische Nutzer:innen.
- Justiz: Die Justiz bleibt ohne Anpassung ihrer Systeme bei EGVP und hat kein eigenes Fachverfahren an der d-box. Ein OSCI–Matrix-Protokollkonverter als Teil des Justiz-Backends vermittelt bidirektional zwischen OSCI-Intermediär und Matrix-Backend, ohne die Ende-zu-Ende-Verschlüsselung aufzubrechen. Dafür ver- und entschlüsselt die Web-App EGVP-Nachrichten selbst, mit den bestehenden Zertifikaten der Nutzenden (.p12-Datei). Justizbezogene Adressen von Privatpersonen setzen sich aus SAFE-ID und Domain ihres Backends zusammen (`@[SAFE-ID]:<domain>`). Der Protokollkonverter bildet sie aus der eingehenden Nachricht, ein zusätzliches Adressverzeichnis neben SAFE entfällt.

Quellen für Finanzverwaltung und Justiz: [Übergreifende Transitionsstrategie](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Transitionen/README.md) (v1.1, Anlage zu B-2026/43-IT, Abschnitte 5.2 und 5.4), Entwurf des [Transitionsplans Mein Justizpostfach](../../sources/ZaPuK/quellen/architektur-technik/fitko_zapuk-transition-b-mein-justizpostfach_v1.1-entwurf_2026-11-13.md) (Abschnitt 2), Entwürfe von [TADR-MEIN-ELSTER-001](../../sources/ZaPuK/quellen/architektur-technik/fitko_zapuk-tadr-mein-elster-001-zuordnung-von-elster-datenarten-zum-zentralen-zapuk-postfach_v1.1-entwurf_2026-11-13.md) und [TADR-MEIN-ELSTER-002](../../sources/ZaPuK/quellen/architektur-technik/fitko_zapuk-tadr-mein-elster-002-technisches-anbindungsmodell-mein-elster-postfach-an-zapuk_v1.1-entwurf_2026-11-13.md) (Status „operativ entschieden“, im Text als Empfehlung der Optionen C und D formuliert; nicht in v1.1.1 enthalten). Den dauerhaften Parallelbetrieb von Mein ELSTER nennt die Transitionsstrategie (Abschnitt 5.4); TADR-MEIN-ELSTER-002 führt dagegen „kein dauerhafter Parallelbetrieb“ als Entscheidungstreiber. Sie beschreiben die ZaPuK; die Anbindung von Mein ELSTER und EGVP wird hier für alle Varianten übernommen. In den Diagrammen fasst der Kasten ELSTER Fachverfahren und Portal der Finanzverwaltung zusammen, der Kasten EGVP den EGVP-Verbund aus Fachanwendungen der Justiz und OSCI-Intermediär.

## Variante A: ein Backend je Teilnehmendengruppe (ZaPuK, Neo)

Vier Backends nach Teilnehmendengruppe: Privatpersonen, private Organisationen, öffentliche Stellen, Justiz (ZaPuK ADR-1114, löst die Phase-1-Entscheidung für ein Backend in ADR-0006 ab). Das Backend der Privatpersonen hat einen anderen Betreiber als die Backends der Organisationen; laut ZaPuK v1.1 und den Folien zur 51. Sitzung des IT-Planungsrats (25.11.2026) betreibt das BMDS die Web-App und das Backend der Privatpersonen, die FITKO die drei übrigen Backends (Empfehlung, nicht beschlossen). Der Neo-Pilot hat getrennte Homeserver für Verwaltung und Privatpersonen umgesetzt. Clients sprechen die Matrix Client-Server API, die Backends föderieren über die Matrix Server-Server API. Organisationen können nach ADR-1103 auch eigene Backends betreiben; das Diagramm zeigt nur die zentralen Backends.

Privatpersonen und Organisationen nutzen eine gemeinsame Web-App, den zentralen Postfach-Zugang im Bundesportal und perspektivisch in der Deutschland-App. Welches Backend sie erreichen, hängt von der Anmeldung ab: BundID, eID oder EUDI-Wallet für Privatpersonen, Mein Unternehmenskonto (MUK) oder X.509-Zertifikat für Organisationen (ADR-0016; die EUDI-Wallet perspektivisch, die European Business Wallet betrachtet ZaPuK nicht). Innen-, Sozial- und Finanzverwaltung erreichen das Backend der öffentlichen Stellen, Fachverfahren werden dafür mit SDK und Self-Service-Portal von FIT-Connect angebunden. Die Justiz erreicht über EGVP und den Protokollkonverter das Backend der Justiz; Konverter und Justiz-Backend betreibt FIT-Connect (FITKO). Das Diagramm zeigt den Zielzustand; übergangsweise bleibt etwa die ZBP-API über eine ZBP-Matrix-Bridge erhalten.

Im Diagramm sind die Backends in Kundenbackends (Privatpersonen, Organisationen) und Behördenbackends (öffentliche Stellen, Justiz) gruppiert, um die Kommunikationsbeziehungen zu zeigen. Gezeigt wird nur die Föderation zwischen einem Kunden- und einem Behördenbackend; laut ADR-1114 können alle Teilnehmendengruppen über die Föderation miteinander kommunizieren, Kommunikation zwischen Behörden (G2G) sieht ZaPuK ab Phase 5 vor. Den Betrieb trennt ZaPuK anders als die Gruppierung im Diagramm, zwischen Privatpersonen und allen Organisationen (private Organisationen, öffentliche Stellen, Justiz); die Daten liegen in allen vier Backends getrennt. Gegenüber Behörden verschiedener Bereiche nutzt eine Privatperson verschiedene pseudonyme Adressen, die sich nicht verketten lassen (Bereichs-MXID, ADR-1105). Justizbezogene Adressen von Privatpersonen tragen die Domain des Backends der Privatpersonen. Details und Quellen in [ZaPuK-Zusammenfassung.md](../../sources/ZaPuK/ZaPuK-Zusammenfassung.md) und [Neo-ADR-Umsetzung.md](../../sources/ZaPuK/Neo-ADR-Umsetzung.md).

```mermaid
C4Container
    title Variante A: ein Backend je Teilnehmendengruppe (ZaPuK, Neo)

    Boundary(nutzende, "Privatpersonen und Organisationen", " ") {
        Container(platzhalter_n1, " ")
        Person(person, "Privatperson")
        Person(org, "Mitarbeiter:in <br>in Organisation", "z.B. Unternehmen, Verein, ...")
        Container_Ext(orgsw, "Software der Organisation", "", "z.B. ERP, Flottenverwaltung<br><br>🔐 Nutzt das d-box Client SDK <br>zur Verschlüsselung.")
    }

    System_Boundary(zugang, "Zentraler Postfach-Zugang (Open Source, gehostet)") {
        Container(platzhalter_z1, " ")
        Container(webapp, "d-box Web-App", "", "Läuft in verbreiteten (auch mobilen) Web-Browsern.<br><br>🔐 Nutzt das d-box Client SDK, <br>für die Justiz zusätzlich OSCI.<br><br>Betrieb: BMDS")
        Container(platzhalter_z2, " ")
        Container(platzhalter_z3, " ")
    }

    System_Boundary(kunden, "d-box Kundenbackends (Open Source, gehostet)") {
        Container(platzhalter_k1, " ")
        Container(be_priv, "d-box Backend <br>Privatpersonen", "", "API und Backend<br><br>Betrieb: BMDS")
        Container(be_org, "d-box Backend <br>private Organisationen", "", "API und Backend<br><br>Betrieb: FITKO")
        Container(platzhalter_k2, " ")
    }

    System_Boundary(behoerden, "d-box Behördenbackends (Open Source, gehostet)") {
        Container(platzhalter_b1, " ")
        Container(be_oeff, "d-box Backend <br>öffentliche Stellen", "", "API und Backend<br><br>Betrieb: FITKO")
        Container(platzhalter_b2, " ")
        Container(be_justiz, "d-box Backend <br>Justiz", "", "API und Backend<br><br>Betrieb: FITKO")
        Container(platzhalter_b3, " ")
        Container(platzhalter_b4, " ")
        Container(platzhalter_b5, " ")
        Container(konverter, "Protokollkonverter", "", "Teil des Backends der Justiz.<br>Übersetzt OSCI und Matrix, <br>ohne zu entschlüsseln.")
    }

    Boundary(verwaltung, "Verwaltung und Justiz", " ") {
        Container_Ext(fv_innen, "Fachverfahren <br>Innenverwaltung", "", "🔐 Nutzt das d-box Client SDK <br>zur Verschlüsselung.")
        Container_Ext(fv_sozial, "Fachverfahren <br>Sozialverwaltung", "", "🔐 Nutzt das d-box Client SDK <br>zur Verschlüsselung.")
        Container_Ext(elster, "ELSTER", "", "Fachverfahren und Mein ELSTER, <br>Klartext nur in der ELSTER-Domäne.<br><br>🔐 Zustell-Bridge nutzt das <br>d-box Client SDK.")
        Container_Ext(egvp, "EGVP", "", "Fachanwendungen der Justiz <br>und OSCI-Intermediär.<br><br>🔐 Ver- und entschlüsselt <br>per OSCI.")
        Person(p_innen, "Sachbearbeiter:in <br>in Innenverwaltung")
        Person(p_sozial, "Sachbearbeiter:in <br>in Sozialverwaltung")
        Person(p_finanz, "Sachbearbeiter:in <br>in Finanzverwaltung")
        Person(p_justiz, "Mitarbeiter:in <br>in Justiz", "z.B. Gericht, Staatsanwaltschaft")
    }

    Rel(person, webapp, "liest und schreibt <br>Klartext-Nachrichten", "HTTPS")
    Rel(org, webapp, "liest und schreibt <br>Klartext-Nachrichten", "HTTPS")
    Rel(org, orgsw, "arbeitet mit")

    Rel(webapp, be_priv, "authentifiziert per BundID/eID/EUDI <br>und überträgt Chiffrat", "Matrix Client-Server API")
    Rel(webapp, be_org, "authentifiziert per MUK <br>und überträgt Chiffrat", "Matrix Client-Server API")
    Rel(orgsw, be_org, "authentifiziert per MUK oder X.509 <br>und überträgt Chiffrat", "Matrix Client-Server API")

    BiRel(be_priv, be_oeff, "Föderation", "Matrix Server-Server API")
    BiRel(be_priv, be_justiz, "")
    BiRel(be_org, be_oeff, "")
    BiRel(be_org, be_justiz, "Föderation", "Matrix Server-Server API")

    Rel(fv_innen, be_oeff, "")
    Rel(fv_sozial, be_oeff, "authentifiziert als Behörde <br>und überträgt Chiffrat", "Matrix Client-Server API")
    Rel(elster, be_oeff, "")
    Rel(konverter, be_justiz, "authentifiziert als Justiz <br>und überträgt Chiffrat", "Matrix Client-Server API")
    BiRel(egvp, konverter, "überträgt Chiffrat", "OSCI")

    Rel(p_innen, fv_innen, "bearbeitet Vorgänge in")
    Rel(p_sozial, fv_sozial, "bearbeitet Vorgänge in")
    Rel(p_finanz, elster, "bearbeitet Vorgänge in")
    Rel(p_justiz, egvp, "bearbeitet Vorgänge in")

    UpdateElementStyle(platzhalter_n1, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_z1, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_z2, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_z3, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_k1, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_k2, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_b1, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_b2, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_b3, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_b4, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_b5, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateRelStyle(webapp, be_org, $offsetX="40", $offsetY="-50")
    UpdateRelStyle(fv_sozial, be_oeff, $offsetY="-140")
    UpdateLayoutConfig($c4ShapeInRow="4", $c4BoundaryInRow="1")
```

## Variante B: ein Backend je Verwaltungsbereich

Vier Backends nach Verwaltungsbereich: Innen-, Sozial- und Finanzverwaltung sowie Justiz. Eine Behörde erreicht nur das Backend ihres Bereichs, die Finanzverwaltung über Mein ELSTER, die Justiz über EGVP und den Protokollkonverter am Backend der Justiz. Privatpersonen und Organisationen haben ein Postfach in jedem Bereich, mit dem sie kommunizieren; justizbezogene Adressen tragen die Domain des Backends der Justiz. Web-App und Software der Organisation verbinden sich deshalb mit bis zu vier Backends. ZaPuK sieht dagegen vor, dass Postfach-Zugänge und Fachverfahren nur an ein Backend angebunden werden (ADR-0002, ADR-1114), und trennt die Bereiche auf Ebene der Adressen: Eine Privatperson hat je Bereich eine pseudonyme Adresse im selben Backend (Bereichs-MXID, ADR-1105). Wer die Backends betreibt, ist offen. Die Backends laufen eigenständig, ohne Föderation: Bürger:in bzw. Organisation und Behörde liegen im selben Backend. Föderation wäre erst für Kommunikation zwischen Behörden verschiedener Bereiche (G2G) oder für Weiterleitungen über Bereichsgrenzen nötig; G2G plant auch ZaPuK erst in Phase 5.

```mermaid
C4Container
    title Variante B: ein Backend je Verwaltungsbereich

    Boundary(nutzende, "Privatpersonen und Organisationen", " ") {
        Container(platzhalter_n1, " ")
        Person(person, "Privatperson")
        Person(org, "Mitarbeiter:in <br>in Organisation", "z.B. Unternehmen, Verein, ...")
        Container_Ext(orgsw, "Software der Organisation", "", "z.B. ERP, Flottenverwaltung<br><br>🔐 Nutzt das d-box Client SDK <br>zur Verschlüsselung.")
    }

    System_Boundary(d_box, "d-box Service (Open Source, gehostet)") {
        Container(platzhalter_d1, " ")
        Container(webapp_n, "d-box Web-App", "", "Läuft in verbreiteten (auch mobilen) Web-Browsern.<br><br>🔐 Nutzt das d-box Client SDK, <br>für die Justiz zusätzlich OSCI.")
        Container(platzhalter_d2, " ")
        Container(platzhalter_d3, " ")
        Container(be_innen, "d-box Backend <br>Innenverwaltung", "", "API und Backend<br><br>z.B. Meldewesen, Ausweise, Ausländerbehörde")
        Container(be_sozial, "d-box Backend <br>Sozialverwaltung", "", "API und Backend<br><br>z.B. Jobcenter, Rentenversicherung, Elterngeld")
        Container(be_finanz, "d-box Backend <br>Finanzverwaltung", "", "API und Backend<br><br>z.B. Finanzamt, Zoll")
        Container(be_justiz, "d-box Backend <br>Justiz", "", "API und Backend<br><br>z.B. Gerichte, Staatsanwaltschaften")
        Container(platzhalter_d4, " ")
        Container(platzhalter_d5, " ")
        Container(platzhalter_d6, " ")
        Container(konverter, "Protokollkonverter", "", "Teil des Backends der Justiz.<br>Übersetzt OSCI und Matrix, <br>ohne zu entschlüsseln.")
    }

    Boundary(verwaltung, "Verwaltung und Justiz", " ") {
        Container_Ext(fv_innen, "Fachverfahren <br>Innenverwaltung", "", "🔐 Nutzt das d-box Client SDK <br>zur Verschlüsselung.")
        Container_Ext(fv_sozial, "Fachverfahren <br>Sozialverwaltung", "", "🔐 Nutzt das d-box Client SDK <br>zur Verschlüsselung.")
        Container_Ext(elster, "ELSTER", "", "Fachverfahren und Mein ELSTER, <br>Klartext nur in der ELSTER-Domäne.<br><br>🔐 Zustell-Bridge nutzt das <br>d-box Client SDK.")
        Container_Ext(egvp, "EGVP", "", "Fachanwendungen der Justiz <br>und OSCI-Intermediär.<br><br>🔐 Ver- und entschlüsselt <br>per OSCI.")
        Person(p_innen, "Sachbearbeiter:in <br>in Innenverwaltung")
        Person(p_sozial, "Sachbearbeiter:in <br>in Sozialverwaltung")
        Person(p_finanz, "Sachbearbeiter:in <br>in Finanzverwaltung")
        Person(p_justiz, "Mitarbeiter:in <br>in Justiz", "z.B. Gericht, Staatsanwaltschaft")
    }

    Rel(person, webapp_n, "liest und schreibt <br>Klartext-Nachrichten", "HTTPS")
    Rel(org, webapp_n, "liest und schreibt <br>Klartext-Nachrichten", "HTTPS")
    Rel(org, orgsw, "arbeitet mit")

    Rel(webapp_n, be_innen, "authentifiziert je Bereich <br>und überträgt Chiffrat", "Matrix Client-Server API")
    Rel(webapp_n, be_sozial, "")
    Rel(webapp_n, be_finanz, "")
    Rel(webapp_n, be_justiz, "")
    Rel(orgsw, be_innen, "")
    Rel(orgsw, be_sozial, "")
    Rel(orgsw, be_finanz, "")
    Rel(orgsw, be_justiz, "authentifiziert je Bereich <br>und überträgt Chiffrat", "Matrix Client-Server API")

    Rel(fv_innen, be_innen, "authentifiziert als Innenverwaltung <br>und überträgt Chiffrat", "Matrix Client-Server API")
    Rel(fv_sozial, be_sozial, "authentifiziert als Sozialverwaltung <br>und überträgt Chiffrat", "Matrix Client-Server API")
    Rel(elster, be_finanz, "authentifiziert als Finanzverwaltung <br>und überträgt Chiffrat", "Matrix Client-Server API")
    Rel(konverter, be_justiz, "authentifiziert als Justiz <br>und überträgt Chiffrat", "Matrix Client-Server API")
    BiRel(egvp, konverter, "überträgt Chiffrat", "OSCI")

    Rel(p_innen, fv_innen, "bearbeitet Vorgänge in")
    Rel(p_sozial, fv_sozial, "bearbeitet Vorgänge in")
    Rel(p_finanz, elster, "bearbeitet Vorgänge in")
    Rel(p_justiz, egvp, "bearbeitet Vorgänge in")

    UpdateElementStyle(platzhalter_n1, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_d1, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_d2, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_d3, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_d4, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_d5, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_d6, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateRelStyle(fv_innen, be_innen, $offsetY="-140")
    UpdateRelStyle(fv_sozial, be_sozial, $offsetY="-140")
    UpdateLayoutConfig($c4ShapeInRow="4", $c4BoundaryInRow="1")
```

## Variante C: ein zentrales Backend für alle

Ein Backend für alle Teilnehmenden: Privatpersonen, Organisationen, Verwaltung und Justiz. Jede Behörde erreicht dasselbe Backend wie die Privatpersonen und Organisationen, die Finanzverwaltung über Mein ELSTER, die Justiz über EGVP und den Protokollkonverter. Ein Postfach je Teilnehmenden genügt, Föderation ist nicht nötig. Damit liegen alle Nachrichten (als Chiffrat) und alle Kommunikationsbeziehungen bei einem Betreiber. Justizbezogene Adressen tragen die Domain des zentralen Backends. Wer das Backend betreibt, ist offen. Die Variante entspricht der Phase-1-Entscheidung von ZaPuK (ADR-0006, Option 3) und Option A in ADR-1114; ZaPuK hat sie in Phase 2 verworfen, weil ein Betreiber dann die Verbindungsdaten aller Nutzenden einsehen könnte.

```mermaid
C4Container
    title Variante C: ein zentrales Backend für alle

    Boundary(nutzende, "Privatpersonen und Organisationen", " ") {
        Container(platzhalter_n1, " ")
        Person(person, "Privatperson")
        Person(org, "Mitarbeiter:in <br>in Organisation", "z.B. Unternehmen, Verein, ...")
        Container_Ext(orgsw, "Software der Organisation", "", "z.B. ERP, Flottenverwaltung<br><br>🔐 Nutzt das d-box Client SDK <br>zur Verschlüsselung.")
    }

    System_Boundary(d_box, "d-box Service (Open Source, gehostet)") {
        Container(platzhalter_d1, " ")
        Container(webapp_n, "d-box Web-App", "", "Läuft in verbreiteten (auch mobilen) Web-Browsern.<br><br>🔐 Nutzt das d-box Client SDK, <br>für die Justiz zusätzlich OSCI.")
        Container(platzhalter_d2, " ")
        Container(platzhalter_d3, " ")
        Container(platzhalter_d4, " ")
        Container(be_zentral, "d-box Backend", "", "API und Backend<br><br>für alle Teilnehmenden")
        Container(platzhalter_d5, " ")
        Container(konverter, "Protokollkonverter", "", "Teil des zentralen Backends.<br>Übersetzt OSCI und Matrix, <br>ohne zu entschlüsseln.")
    }

    Boundary(verwaltung, "Verwaltung und Justiz", " ") {
        Container_Ext(fv_innen, "Fachverfahren <br>Innenverwaltung", "", "🔐 Nutzt das d-box Client SDK <br>zur Verschlüsselung.")
        Container_Ext(fv_sozial, "Fachverfahren <br>Sozialverwaltung", "", "🔐 Nutzt das d-box Client SDK <br>zur Verschlüsselung.")
        Container_Ext(elster, "ELSTER", "", "Fachverfahren und Mein ELSTER, <br>Klartext nur in der ELSTER-Domäne.<br><br>🔐 Zustell-Bridge nutzt das <br>d-box Client SDK.")
        Container_Ext(egvp, "EGVP", "", "Fachanwendungen der Justiz <br>und OSCI-Intermediär.<br><br>🔐 Ver- und entschlüsselt <br>per OSCI.")
        Person(p_innen, "Sachbearbeiter:in <br>in Innenverwaltung")
        Person(p_sozial, "Sachbearbeiter:in <br>in Sozialverwaltung")
        Person(p_finanz, "Sachbearbeiter:in <br>in Finanzverwaltung")
        Person(p_justiz, "Mitarbeiter:in <br>in Justiz", "z.B. Gericht, Staatsanwaltschaft")
    }

    Rel(person, webapp_n, "liest und schreibt <br>Klartext-Nachrichten", "HTTPS")
    Rel(org, webapp_n, "liest und schreibt <br>Klartext-Nachrichten", "HTTPS")
    Rel(org, orgsw, "arbeitet mit")

    Rel(webapp_n, be_zentral, "authentifiziert <br>und überträgt Chiffrat", "Matrix Client-Server API")
    Rel(orgsw, be_zentral, "authentifiziert als Organisation <br>und überträgt Chiffrat", "Matrix Client-Server API")

    Rel(fv_innen, be_zentral, "")
    Rel(fv_sozial, be_zentral, "authentifiziert als Behörde <br>und überträgt Chiffrat", "Matrix Client-Server API")
    Rel(elster, be_zentral, "")
    Rel(konverter, be_zentral, "authentifiziert als Justiz <br>und überträgt Chiffrat", "Matrix Client-Server API")
    BiRel(egvp, konverter, "überträgt Chiffrat", "OSCI")

    Rel(p_innen, fv_innen, "bearbeitet Vorgänge in")
    Rel(p_sozial, fv_sozial, "bearbeitet Vorgänge in")
    Rel(p_finanz, elster, "bearbeitet Vorgänge in")
    Rel(p_justiz, egvp, "bearbeitet Vorgänge in")

    UpdateElementStyle(platzhalter_n1, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_d1, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_d2, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_d3, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_d4, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(platzhalter_d5, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateRelStyle(fv_sozial, be_zentral, $offsetY="-60")
    UpdateLayoutConfig($c4ShapeInRow="4", $c4BoundaryInRow="1")
```

## Unterschiede

| | Variante A: je Teilnehmendengruppe | Variante B: je Verwaltungsbereich | Variante C: zentral |
| --- | --- | --- | --- |
| Backend der Nachricht Bürger:in–Behörde | zwei Backends, Nachricht läuft über die Föderation | ein Backend, keine Föderation nötig | ein Backend, keine Föderation nötig |
| Postfächer einer Privatperson | eines, im Backend der Privatpersonen, mit einer pseudonymen Adresse je Bereich | eines je Bereich, mit dem sie kommuniziert | eines, im zentralen Backend |
| Backends je Client | eines | bis zu vier (Web-App, Software der Organisation) | eines |
| Trennung nach | Rolle der Teilnehmenden | Fachlichkeit der Verwaltung | keine |
| Kommunikationsbeziehungen sichtbar für | Betreiber des Backends der Privatpersonen sieht alle Beziehungen der Privatpersonen, Betreiber der Organisations-Backends die ihrer Gruppen | Betreiber eines Bereichs sieht die Beziehungen in seinem Bereich | ein Betreiber sieht alle |
| Betrieb | BMDS (Web-App, Privatpersonen), FITKO (übrige), laut ZaPuK v1.1 | offen, z.B. durch die Ressorts oder ihre IT-Dienstleister | offen, ein Betreiber für alle |

## Offene Punkte

- Variante B: Wie findet der Client die Postfächer einer Person in den vier Bereichen, und wie fasst die Oberfläche sie zusammen?
- Variante B: Wo liegt eine Nachricht, die mehrere Bereiche betrifft (z.B. Weiterleitung vom Jobcenter an das Finanzamt)?
- Alle: Wer stellt Privatpersonen neue Zertifikate für die Kommunikation mit der Justiz aus? Offener Punkt im Transitionsplan MJP.
- Alle: Wie kommunizieren Organisationen über die d-box mit der Justiz? Der Transitionsplan MJP beschreibt nur Privatpersonen.
- Alle: Wie wird die ELSTER-Identität einer Person ihrer d-box-Adresse zugeordnet (BundID, eID, EUDI-Wallet)? Laut TADR-MEIN-ELSTER-002 eine Folgeentscheidung.
- Alle: Welche Metadaten sieht welcher Betreiber im Einzelnen (Raummitgliedschaften, Adressen, Zeitpunkte)? Die Tabelle oben zeigt nur die Kommunikationsbeziehungen.

## Legende

| Darstellung | Bedeutung |
|---|---|
| Dunkelblaue Personen | Nutzer:innen der d-box-Funktionalität |
| Grauer Container | Extern, nicht von d-box bereitgestellt |
| Blauer Container | Intern, von d-box bereitgestellt |
| 🔐 | Ver- und entschlüsselt mit dem d-box Client SDK, bei EGVP per OSCI. Terminiert die Ende-zu-Ende-Verschlüsselung |
| Gestrichelter Rahmen | Systemgrenze bzw. Gruppierung |
