# MVP-Scope: Kfz-Steuerbescheid

Diese Datei hält fest, welche Komponenten der [Komponentenübersicht](Komponentenuebersicht.md) im MVP enthalten sind. Ziel des MVP: Kfz-Steuerbescheide werden digital statt auf Papier zugestellt. Der MVP soll vor allem Organisationen Vorteile bringen und bald live gehen können, deshalb ist der Scope radikal minimiert.

> [!note] Stand
> Erster Entwurf, nicht abgestimmt. Die Annahmen unten sind zu bestätigen.

## Annahmen

- **Absender:** der Zoll, der die Kfz-Steuer verwaltet, mit seinem Fachverfahren.
- **Empfänger:** nur Organisationen, also Unternehmen mit Fahrzeugflotte, Vereine und Einzelunternehmen mit Org-Konto. Privatpersonen erhalten weiter Papier. Damit entfallen BundID, Zuordnungsdienst und Pseudonymisierung.
- **Richtung:** nur Behörde an Organisation. Antworten, Einsprüche und Erstkontakt folgen später.
- **Rechtsgrundlage:** Bekanntgabe durch Bereitstellung zum Datenabruf nach § 122a AO. Daraus folgen vermutlich Einwilligung der Organisation (Opt-in), Benachrichtigung über die Bereitstellung und eine Bekanntgabefiktion ab dem Absenden der Benachrichtigung. Rechtlich zu prüfen; davon hängt ab, welche Quittungen nötig sind.

## 1. Kerninfrastruktur

| Komponente | MVP | Begründung / Ersatz |
| --- | --- | --- |
| **Postfach-Backend** | Ja, eingeschränkt | Eine zentrale Instanz für Zoll und Organisationen. Keine Föderation, keine dezentralen Backends. Bewusste Abweichung von ADR-1114. |
| ↳ **Matrix-Homeserver** | Ja | Kern |
| ↳ **Content Repository** | Ja | Bescheid als PDF-Anhang |
| ↳ **Quittungsdienst** | Ja, minimal | Signierte Bereitstellungsbestätigung und Bestätigung der Benachrichtigung als Nachweis für die Bekanntgabe. Keine Löschquittung. |
| ↳ **Benachrichtigungsdienst** | Ja, nur E-Mail | Rechtlich nötig. Ohne App kein Push. |
| ↳ **Schnittstelle zur Adressregister-Abfrage** | Nein | Der Zoll erfährt die Postfachadresse beim Opt-in (siehe Adressregister). |
| ↳ **Administrationsoberfläche** | Nein | Postfächer entstehen beim ersten Login, für den Betrieb reicht die Admin-API. |
| **Self-Service-Portal (SSP)** | Nein | Der Zoll ist der einzige Absender und wird manuell angebunden. Organisationen registrieren sich im Postfach-Zugang per Org-Konto und stimmen dort den Nutzungsbedingungen zu. |
| **Adressregister** | Nein | Ersatz: Beim Opt-in nennt die Organisation dem Zoll ihre Postfachadresse, verknüpft mit ihrem Kfz-Steuer-Aktenzeichen. |
| **Zuordnungsdienst** | Nein | Nur für Privatpersonen nötig |
| **Nachweisstellen** | Nein | Ersatz: Der Client markiert die Absenderadresse des Zolls fest als „verifiziert“ (Allowlist). Kein Identitätsnachweis pro Nachricht. |
| **Raum-Management-Service (RMS)** | Nein | Ein Raum je Organisation mit dem Zoll. Weitere Mitarbeitende lädt die Organisation im Client ein (Matrix-Standard). |
| **Berechtigungsverzeichnis** | Nein | Siehe RMS |
| **Föderationsliste und Trust-Liste** | Nein | Ohne Föderation und Nachweisstellen nicht nötig |
| **Protokollkonverter** | Nein | – |

## 2. Infrastrukturnutzende Systeme (Postfach-Zugänge)

| Komponente | MVP | Begründung / Ersatz |
| --- | --- | --- |
| **Zentraler Postfach-Zugang** | Ja, nur Web | Neo-Web-App als Basis. Login mit Org-Konto, Bescheide lesen und herunterladen, Mitarbeitende einladen, E-Mail-Adresse für Benachrichtigungen angeben. |
| **Software Development Kit (SDK)** | Ja | Ende-zu-Ende-Verschlüsselung in Web-App und Zoll-Fachverfahren, ohne Erweiterungen. Key Backup (ADR-1147) muss enthalten sein. |
| **Fachportale** | Nein | – |
| **Fachverfahren und Unternehmensanwendungen** | Ja, nur Zoll | Das Fachverfahren sendet automatisiert über einen technischen Nutzer. Automatisierter Empfang (M2M) in Flotten- oder ERP-Software erst nach dem MVP, obwohl er Organisationen den größten Vorteil bringt. Als erste Erweiterung einplanen. |
| **Weitere Client-Applikationen** | Nein | – |

## 3. Unterstützende externe Systeme

| Komponente | MVP | Begründung / Ersatz |
| --- | --- | --- |
| **Org-Konto (Mein Unternehmenskonto)** | Ja | Einziger Login für Organisationen |
| **BundID** | Nein | Privatpersonen nicht im Scope |
| **eID-Server** | Nein | Privatpersonen nicht im Scope |
| **EUDI-Wallet / European Business Wallet** | Nein | – |
| **Wallet-Adapter / Zentraler Issuer-Dienst (ZID)** | Nein | – |
| **PKI** | Teilweise | Nur öffentliche PKI für TLS. Keine Zertifizierungsstelle des Verbunds, da keine Föderation. |
| **Qualifizierter Zeitstempeldienst** | Nein | Quittungen werden mit eigenem Schlüssel signiert und tragen die Serverzeit. Rechtlich zu prüfen, ob das genügt. |
| **Siegeldienst** | Nein | Der Bescheid-PDF bleibt wie heute. |
| **Malware-Scanner** | Nein | Einziger Absender ist der Zoll mit selbst erzeugten PDFs. Anhänge auf PDF beschränken; beim Empfänger schützt die Endpoint-Protection. |
| **Föderale API-Autorisierungsinfrastruktur (FöPD)** | Nein | Das Zoll-Fachverfahren meldet sich mit Client Credentials direkt am Backend an. |
| **EGVP-Verbund** | Nein | – |
| **IdM der Organisation** | Nein | – |

## 4. Komponenten für die Transition

| Komponente | MVP | Begründung / Ersatz |
| --- | --- | --- |
| **Legacy-Fassade ZBP** | Nein | – |
| **Bridges der Transition** | Nein | – |

## Zusätzlich nötig, nicht in der Komponentenübersicht

- **Opt-in-Prozess beim Zoll:** Die Organisation willigt ein und nennt ihre Postfachadresse; das Fachverfahren stellt für diese Organisation von Papier auf digital um. Ohne diesen Prozess wird kein Brief eingespart.
- **Rückfall auf Papier:** Verhalten bei gelöschtem Postfach oder widerrufener Einwilligung.

## Risiken des radikalen Schnitts

- **Eine Instanz statt getrennter Backends** und **Allowlist statt Nachweisstellen** sind Abkürzungen, die später zurückgebaut werden müssen. Datenmodell und Adressen deshalb schon so anlegen, wie es die Zielarchitektur vorsieht, z. B. mit der Domain-Struktur nach ADR-1104.
- **Neue Mitarbeitende im Raum** sehen ältere Bescheide nur, wenn die Schlüssel weitergegeben werden. Das muss im MVP gelöst sein, sonst ist das Organisationspostfach praktisch unbrauchbar.
