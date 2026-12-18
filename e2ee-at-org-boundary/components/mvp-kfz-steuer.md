# MVP-Scope: Kfz-Steuerbescheid

> [!warning]
> **Verworfen** (Stand: 16.12.2026). Dieser MVP wird nicht weiterverfolgt. Die Datei bleibt wegen der Recherche zum [Fachverfahren KraftSt](#fachverfahren-kraftst) erhalten.

Diese Datei hält fest, welche Komponenten der [Komponentenübersicht](Komponentenuebersicht.md) im MVP enthalten sind. Ziel des MVP: Kfz-Steuerbescheide werden digital statt auf Papier zugestellt. Der MVP soll vor allem Organisationen Vorteile bringen und bald live gehen können, deshalb ist der Scope radikal minimiert.

Der MVP ist unabhängig von einem bestimmten Protokoll oder Produkt beschrieben. Er kann auf ZaPuK aufbauen, muss es aber nicht. Wo die Komponentenübersicht ZaPuK-spezifische Namen verwendet, steht der ZaPuK-Begriff in Klammern.

> [!note]
> Erster Entwurf, nicht abgestimmt. Die Annahmen unten sind zu bestätigen.

## Annahmen

- **Absender:** der Zoll, der die Kfz-Steuer verwaltet, mit seinem Fachverfahren KraftSt (siehe [Fachverfahren KraftSt](#fachverfahren-kraftst)).
- **Empfänger:** nur Organisationen, also Unternehmen mit Fahrzeugflotte, Vereine und Einzelunternehmen mit Org-Konto. Privatpersonen erhalten weiter Papier. Damit entfallen BundID, Zuordnungsdienst und Pseudonymisierung.
- **Zugang der Organisationen:** über die Web-App oder mit eigener Software über das SDK. Mit eigener Software liest, empfängt und sendet die Organisation Post automatisiert.
- **Richtung:** Behörde an Organisation und Antworten der Organisation im bestehenden Kanal, auch Einsprüche. Erstkontakt durch die Organisation folgt später.
- **Rechtsgrundlage:** Bekanntgabe durch Bereitstellung zum Datenabruf nach § 122a AO. Daraus folgt vermutlich eine Einwilligung der Organisation (Opt-in). Annahme für den MVP: Benachrichtigungen über die Bereitstellung werden nicht benötigt. Für Antworten muss der Zoll den Zugang nach § 87a AO eröffnen; Einsprüche sind nach § 357 AO elektronisch möglich. Rechtlich zu prüfen; davon hängt ab, welche Quittungen nötig sind.

## Fachverfahren KraftSt

Stand der Recherche: 07.12.2026. Evidenzstufen wie in `AGENTS.md`: unmarkiert = Primärquelle im Volltext geprüft, `[Indiz]` = Sekundärquelle, Eigenangabe, veraltete Angabe, Schluss aus einer Primärquelle oder Fehlanzeige nach gezielter Suche, `[Annahme]` = ohne Beleg.

**Datenlage insgesamt:** Name, Herkunft, Datenzufluss und Rechtsgrundlage sind gut belegt. Zum heutigen Betrieb (Druckdienstleister, Output-Management, Nutzung des Postkorbs) ist sie dünn: Die Angaben stammen aus einer undatierten Seite des ITZBund und aus dem Bericht des Bundesrechnungshofs von 2016. Zu Schnittstellen, Nachfolgeplänen und elektronischer Bekanntgabe in größerem Umfang gibt es keine öffentlichen Belege. Diese Punkte sind bei der GZD oder beim ITZBund zu erfragen.

### Hauptquellen

| Kürzel | Quelle | Stufe |
| --- | --- | --- |
| DRS21 | BT-Drs. 21/2672, Gesetzentwurf 8. KraftStÄndG, 07.11.2025, S. 2, 11: <https://dserver.bundestag.de/btd/21/026/2102672.pdf> | 3 |
| BRH16 | Bundesrechnungshof, Bericht nach § 88 Abs. 2 BHO zur Übernahme der Verwaltung der Kraftfahrzeugsteuer durch die Zollverwaltung, 29.02.2016: <https://epflicht.ulb.uni-bonn.de/download/pdf/355505> | 3 (Stand 2016, für den heutigen Betrieb veraltet) |
| ITZB | ITZBund, Fachverfahren KraftSt: <https://www.itzbund.de/DE/itloesungen/fachverfahren/kraftst/kraftst.html> | 3 (Eigenangabe des Betreibers, ohne Datum) |
| ZOLL | zoll.de, Online-Dienstleistung Kraftfahrzeugsteuer: <https://www.zoll.de/DE/Fachthemen/Steuern/Verkehrsteuern/Kraftfahrzeugsteuer/ODL-Kraftfahrzeugsteuer/odl-kraftfahrzeugsteuer_node.html>; Betrugswarnung: <https://www.zoll.de/DE/Kontakt/Warnung-vor-Betrugsversuchen/Gefaelschte-Kfz-Steuer-Zahlungsaufforderungen/gefaelschte-kfz-steuer-zahlungsaufforderungen_node.html>; Zoll-Portal: <https://www.zoll.de/DE/Privatpersonen/Zoll-Portal/zoll-portal_node.html> | 3 |
| BDZ | Stellungnahme BDZ zum 7. KraftStÄndG, 11.09.2020, S. 2–4: <https://www.bundestag.de/resource/blob/791862/a7757783b411bafcfcba2b7ebde4dc5a/02-BDZ.pdf> | 2 (Gewerkschaft, Sekundärquelle) |
| GZD16 | Pressemeldung der GZD vom 09.12.2016, wiedergegeben bei L-IZ: <https://www.l-iz.de/melder/wortmelder/2016/12/weltklasse-100-millionen-kfz-daten-beim-zoll-foto-generalzolldirektion-161177> | 2 (Presse, veraltet) |
| RECHT | § 122a AO: <https://www.gesetze-im-internet.de/ao_1977/__122a.html>; § 63 FZV: <https://www.gesetze-im-internet.de/fzv_2023/__63.html>; § 5 KraftStDV: <https://www.gesetze-im-internet.de/kraftstdv_2017/__5.html> | 3 |

### Nachweise

| Thema | Aussage | Quellen | Stufe |
| --- | --- | --- | --- |
| Name | Das Fachverfahren heißt „IT-Verfahren KraftSt“. | DRS21, BRH16, ITZB, BDZ | 3 |
| Herkunft | Das BMF hat es ab Juli 2010 im „Projekt KraftSt Zoll“ neu entwickelt; Übernahme von den Ländern zum 01.07.2014, IT-Ausgaben rund 75 Mio. Euro. Dass ein Länderverfahren weiterbetrieben wird, ist nicht belegt. | BRH16 | 3 |
| Betrieb | Die GZD erstellt die fachlichen Anforderungen, das ITZBund setzt technisch um und betreibt das Verfahren. | ITZB, BDZ | 3 (Rollenteilung GZD/ITZBund nur BDZ: 2) |
| Anpassungen | Änderungen erfolgen über externe Dienstleistungen, zuletzt 715.000 Euro für das 8. KraftStÄndG (2025–2026). | DRS21 | 3 |
| Volumen | Steuer für 63,7 Mio. Fahrzeuge und Anhänger von rund 40 Mio. Steuerpflichtigen; rund zwei Millionen Dokumente pro Monat auf Papier. | ITZB | 3 (Seite ohne Datum) |
| Automatisierung | Über 95 % der Bescheide werden automatisiert erstellt (BRH16), laut BDZ etwa 98 %. | BRH16, BDZ | 3, 98 %: 2 |
| Datenzufluss | Zulassungsbehörden übermitteln Fahrzeug- und Kontodaten über das KBA, das nur weiterleitet; Anbindung an i-Kfz nicht belegt. | RECHT, BRH16 | 3, i-Kfz: 2 (Fehlanzeige) |
| Zahlungen | Zahlungseingänge überwacht ein getrenntes IT-Verfahren (BRH16), laut GZD-Pressemeldung das Zahlungsüberwachungsverfahren (ZÜV) beim KKR Bonn. Adressdaten werden zwischen beiden nur einmal jährlich abgeglichen (Stand 2016). | BRH16, GZD16 | 3, Name und Stelle: 2 |
| Output | KraftSt erzeugt PDFs; sie gehen über das zentrale Output-Management des ITZBund an einen externen Druckdienstleister, der per Post versendet; Druck in der Regel binnen drei bis fünf Tagen. 2016 druckte die Druckerei der Bundesagentur für Arbeit. Der heutige Dienstleister ist nicht belegt. | ITZB, BRH16 | 3, Dienstleister: 2 |
| Elektronische Bekanntgabe | Bescheide können schon heute im Postkorb des Zoll-Portals zum Abruf bereitgestellt werden; Login für Unternehmen mit ELSTER-Organisationszertifikat; über 680.000 Nutzerkonten im Zoll-Portal insgesamt. Nutzungszahlen und Einwilligungstext nicht gefunden. | ZOLL | 3, Nutzung: 2 (Fehlanzeige) |
| Grenzen des Postkorbs | Für 1,7 Mio. Änderungsbescheide 2026 ist „keine elektronische Bekanntgabe der Bescheide möglich“. Für Massenbescheide nutzt der Zoll den Postkorb also offenbar nicht; Grund unbekannt. | DRS21 | 3, Deutung: 2 |
| Rechtsgrundlage | § 122a AO: Bekanntgabe am vierten Tag nach Bereitstellung (Abs. 4); Bereitstellung im Postfach eines OZG-Nutzerkontos ausdrücklich zulässig (Abs. 5). Die Soll-Regel des Abs. 1 S. 2 greift kaum, weil die Kfz-Steuer ohne Steuererklärung festgesetzt wird. | RECHT | 3, Soll-Regel: 2 (Schluss) |
| Weiterentwicklung | Kein Nachfolgeverfahren und kein Modernisierungsprojekt für KraftSt gefunden; MoeVe Zoll betrifft nach Suchtreffern andere Steuern. | – | 2 (Fehlanzeige) |

### Offene Fragen an GZD und ITZBund

- Warum ist für Massenbescheide keine elektronische Bekanntgabe möglich, und wie viele Bescheide gehen heute über den Postkorb?
- Wie ist das Output-Management angebunden, und wo ließe sich ein zweiter Ausgabekanal (MVP-Postfach) einhängen?
- Wer ist heute Druckdienstleister, und was kostet ein Bescheid in Druck und Versand?
- Sind Änderungen an KraftSt geplant, in die sich die Anbindung einplanen lässt?

## 1. Kerninfrastruktur

| Komponente | MVP | Begründung / Ersatz |
| --- | --- | --- |
| **Postfach-Backend** | Ja, eingeschränkt | Eine zentrale Instanz für Zoll und Organisationen. Keine Föderation, keine dezentralen Backends. Bewusste Abweichung von der Zielarchitektur (in ZaPuK: ADR-1114). |
| ↳ **Nachrichtenserver** (in ZaPuK: Matrix-Homeserver) | Ja | Kern: verwaltet Postfächer und speichert Nachrichten verschlüsselt |
| ↳ **Anhangspeicher** (in ZaPuK: Content Repository) | Ja | Bescheid als PDF-Anhang |
| ↳ **Quittungsdienst** | Ja, minimal, als Funktion des Nachrichtenservers | Eingangsquittungen können exportiert werden, z. B. für E-Akte. |
| ↳ **Benachrichtigungsdienst** | Nein | Annahme: für den MVP nicht benötigt (siehe Annahmen). Der Zoll ruft Antworten mit seinem Fachverfahren selbst ab. |
| ↳ **Schnittstelle zur Adressregister-Abfrage** | Nein | Der Zoll erfährt die Postfachadresse beim Opt-in (siehe Adressregister). |
| ↳ **Administrationsoberfläche** | Nein | Postfächer entstehen beim ersten Login, für den Betrieb reicht die Administrationsschnittstelle des Nachrichtenservers. |
| **Self-Service-Portal (SSP)** | Nein | Der Zoll ist der einzige Absender und wird manuell angebunden. Organisationen registrieren sich im Postfach-Zugang per Org-Konto und stimmen dort den Nutzungsbedingungen zu. |
| **Adressregister** | Nein | Ersatz: Beim Opt-in nennt die Organisation dem Zoll ihre Postfachadresse, verknüpft mit ihrem Kfz-Steuer-Aktenzeichen. |
| **Zuordnungsdienst** | Nein | Nur für Privatpersonen nötig |
| **Nachweisstellen** | Nein | Ersatz: Der Client markiert die Absenderadresse des Zolls fest als „verifiziert“ (Allowlist). Kein Identitätsnachweis pro Nachricht. Antworten ordnet der Zoll über den Kanal der Organisation zu, der beim Opt-in mit dem Aktenzeichen verknüpft wurde. |
| **Vorgangsverwaltung** (in ZaPuK: Raum-Management-Service, RMS) | Nein | Ein Kanal je Organisation mit dem Zoll. Weitere Mitarbeitende lädt die Organisation im Client ein. |
| **Berechtigungsverzeichnis** | Nein | Siehe Vorgangsverwaltung |
| **Föderationsliste und Trust-Liste** | Nein | Ohne Föderation und Nachweisstellen nicht nötig |
| **Protokollkonverter** | Nein | – |

## 2. Infrastrukturnutzende Systeme (Postfach-Zugänge)

| Komponente | MVP | Begründung / Ersatz |
| --- | --- | --- |
| **Zentraler Postfach-Zugang** | Ja, nur Web | Eine bestehende Web-App kann als Basis dienen. Login mit Org-Konto, Bescheide lesen und herunterladen, Antworten und Einsprüche mit PDF-Anhang senden, Mitarbeitende einladen. |
| **Software Development Kit (SDK)** | Ja | Ende-zu-Ende-Verschlüsselung in Web-App, Zoll-Fachverfahren und Software der Organisationen, ohne Erweiterungen. Eine Schlüsselsicherung (Key Backup, in ZaPuK: ADR-1147) muss enthalten sein. |
| **Fachportale** | Nein | – |
| **Fachverfahren und Unternehmensanwendungen** | Ja | Zoll: Das Fachverfahren sendet und empfängt automatisiert über einen technischen Nutzer und leitet Antworten an die Sachbearbeitung weiter. Organisationen: Eigene Software, z. B. Flotten- oder ERP-Software, liest, empfängt und sendet Post über das SDK. |
| **Weitere Client-Applikationen** | Nein | – |

## 3. Unterstützende externe Systeme

| Komponente | MVP | Begründung / Ersatz |
| --- | --- | --- |
| **Org-Konto (Mein Unternehmenskonto)** | Ja | Einziger Login für Organisationen |
| **BundID** | Nein | Privatpersonen nicht im Scope |
| **eID-Server** | Nein | Privatpersonen nicht im Scope |
| **EUDI-Wallet / European Business Wallet** | Nein | – |
| **Wallet-Adapter / Zentraler Issuer-Dienst (ZID)** | Nein | – |
| **Qualifizierter Zeitstempeldienst** | Nein | Quittungen werden mit eigenem Schlüssel signiert und tragen die Serverzeit. Rechtlich zu prüfen, ob das genügt. |
| **Siegeldienst** | Nein | Der Bescheid-PDF bleibt wie heute. |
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
- **Posteingang beim Zoll:** Antworten erreichen die zuständige Sachbearbeitung und werden zur Akte genommen, wie heute Briefe und ELSTER-Nachrichten.

## Risiken des radikalen Schnitts

- **Eine Instanz statt getrennter Backends** und **Allowlist statt Nachweisstellen** sind Abkürzungen, die später zurückgebaut werden müssen. Datenmodell und Adressen deshalb schon so anlegen, wie es die Zielarchitektur vorsieht, z. B. mit föderierbaren Postfachadressen (in ZaPuK: Domain-Struktur nach ADR-1104).
- **Neue Mitarbeitende im Kanal** sehen ältere Bescheide nur, wenn die Schlüssel weitergegeben werden. Das muss im MVP gelöst sein, sonst ist das Organisationspostfach praktisch unbrauchbar.
- **Wer für die Organisation antworten darf**, bleibt offen: Ohne Berechtigungsverzeichnis kann jede eingeladene Person im Kanal einen Einspruch einlegen. Der Zoll sieht nur das Nutzerkonto, nicht die Vertretungsberechtigung.
