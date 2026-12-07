# Komponentenübersicht der Zielarchitektur

Diese Übersicht listet die Komponenten der Zielarchitektur mit ihrer Rolle in ZaPuK und benennt wiederverwendbare Komponenten bzw. Open-Source-Lösungen. Sie fasst das [Architekturkonzept](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturkonzept/README.md) (Kap. 4.1, 4.2.3 und 5.2) und die [Architekturentscheidungen](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/) der ZaPuK v1.1.1 zusammen. Die Gliederung folgt der Applikationssicht des Architekturkonzepts. Komponenten, die nur für die Transition gebraucht werden, stehen in einem eigenen Abschnitt.

> [!note] Hinweis
> Die Spalte „Wiederverwendbare Komponente / Open Source“ unterscheidet zwei Arten von Angaben:
>
> - **(Konzept)**: im Architekturkonzept oder in einer ADR als Festlegung oder als Beispiel der gewählten Option genannt
> - **(Vorschlag)**: mögliche Ausgangsbasis, die das Konzept nicht festlegt. Diese Angaben sind nicht abgestimmt.
>
> Die meisten ADRs sind operativ entschieden. Ausnahmen: ADR-1121 und ADR-1122 sind in Arbeit, für ADR-1105, ADR-1106, ADR-1109 und ADR-1147 ist nur die Richtung entschieden.

## 1. Kerninfrastruktur

| Komponente | Rolle in ZaPuK | Wiederverwendbare Komponente / Open Source | ADRs |
| --- | --- | --- | --- |
| **Postfach-Backend** (Dienstebündel) | Speichert Nachrichten Ende-zu-Ende-verschlüsselt, föderiert mit anderen Backends zum Verbund, führt das Adressregister seiner Domain und stellt eine Administrationsoberfläche bereit. Es gibt vier zentrale Instanzen: Privatpersonen, private Organisationen, öffentliche Stellen und Organisationen der Justiz. Organisationen können ein Backend auch dezentral betreiben. | Basiert auf einer Open-Source-Implementierung des Matrix-Standards. Eine Referenzimplementierung wird zentral bereitgestellt, Drittimplementierungen sind zugelassen (Konzept). | 0004, 0006, 0007, 0011, 1103, 1104, 1105, 1114 |
| ↳ **Matrix-Homeserver** | Verwaltet Postfächer, speichert Nachrichten verschlüsselt und bildet über die Föderation den Verbund. Hält auch das serverseitige Key Backup. | **Synapse** (Vorschlag; laut ADR-0011 Basis des BundesMessengers, festgelegt ist es nicht). Alternativen wären Dendrite und Conduit/Tuwunel (Vorschlag). | 0006, 0011, 1147 |
| ↳ **Content Repository** | Speichert Dateianhänge als verschlüsselte Blobs. | Media-Repository des Homeservers plus S3-kompatibler Object Store (Vorschlag) | 0011, 1120 |
| ↳ **Quittungsdienst** | Erzeugt signierte Bereitstellungsbestätigungen und Löschquittungen, ohne Zugriff auf den Klartext der Nachrichten. Nach ADR-1122 (in Arbeit) auch die Benachrichtigungsbestätigung. Abruf- und Lesebestätigungen sendet der Client, der Quittungsdienst protokolliert sie nicht (ADR-1118). Ob er künftig den Abruf von Anhängen bestätigt, ist offen (ADR-1121, in Arbeit). | ZaPuK-spezifische Neuentwicklung. Zeitstempel kommen von einem externen qualifizierten Zeitstempeldienst (siehe Abschnitt 3). | 0018, 1122 |
| ↳ **Benachrichtigungsdienst** | Benachrichtigt bei neuen Nachrichten per E-Mail (SMTP) und Push (APNs/FCM). Relevant für Bekanntgabefristen. ADR-1122 ist noch in Arbeit. | Matrix-Push-Gateway **Sygnal**, E-Mail-Benachrichtigung über einen Pusher des Homeservers (Vorschlag) | 0011, 1122 |
| ↳ **Schnittstelle zur Adressregister-Abfrage** | Bildet Attribute wie Behördenkennzahl (BKZ) oder X.509-Fingerprint auf MXIDs ab. Die Einträge liegen signiert im Matrix-Profil. | Neuentwicklung (Konzept, Kap. 4.1.4) | 1104, 1105, 1111 |
| ↳ **Administrationsoberfläche** | Pflege der Postfachadressen und Funktionspostfächer, im Betriebsmodell A auch der Postfachmitgliedschaften. | Admin-API des Homeservers, ggf. *synapse-admin* als Ausgangsbasis (Vorschlag) | 1112 |
| **Self-Service-Portal (SSP)** | Registrierung und Onboarding von Organisationen und dezentralen Backends, Zustimmung zu den Anschlussbedingungen, Aufnahme in die Föderationsliste, Registrierung von Zertifikaten, Vergabe von Domains und Organisationspräfixen. | Weiterentwicklung des bestehenden **FIT-Connect-SSP** (Konzept) | 0008, 1111, 1145, 1148 |
| **Adressregister** | Ordnet organisationsbezogene Postfachadressen eindeutig Organisationsidentitäten zu. Logisch einheitlich, föderiert je Postfach-Backend. Für Privatpersonen gibt es kein Adressregister. | Neuentwicklung (Konzept). Für die Justiz wird das **SAFE-Verzeichnis** nachgenutzt (Konzept). | 1104, 1111 |
| **Zuordnungsdienst** | Ordnet die Kennungen der Authentisierungssysteme einer Privatperson (BundID, eID, EUDI-Wallet) ihrer pseudonymen Bereichs-MXID zu. Ob es einen Dienst je Bereich oder einen zentralen gibt, ist noch offen. Läuft er als Funktion des zentralen Postfach-Backends, darf dessen Betreiber nicht zugleich die BundID betreiben. Ein zentraler Zuordnungsdienst darf nicht vom Betreiber des Postfach-Backends betrieben werden. | Neuentwicklung. Als OIDC-Broker kämen Matrix Authentication Service (MAS) oder Keycloak in Frage (Vorschlag). | 1105 |
| **Nachweisstellen** (zentrale Nachweisstelle, Org-IdP-Adapter) | Wandeln Assertions von BundID, Org-Konto oder dem IdM einer Organisation in ZaPuK-konforme Identitätsnachweise um, die im verschlüsselten Kanal mitgeschickt werden. Die zugelassenen Nachweisstellen stehen in einer signierten Trust-Liste. | Neuentwicklung. Schlüssel werden in einem JWKS-kompatiblen Format bereitgestellt (Konzept). | 1106, 1107, 1108, 1144 |
| **Raum-Management-Service (RMS)** | Legt bei Anfragen an Funktionspostfächer Vorgangsräume an, lädt zuständige Personen ein und setzt Bearbeitungsgruppen und -vertretungen durch, mit oder ohne Teilnahme an der E2EE. | Neuentwicklung (Konzept, Kap. 4.1.4). Technisch als Matrix-Bot oder Application Service denkbar (Vorschlag). | 1101, 1102, 1109 |
| **Berechtigungsverzeichnis** | Pflege von Postfachmitgliedschaften, Rollen und Bearbeitungsvertretungen für Funktionspostfächer. Liefert dem RMS die Berechtigungsinformationen. | Im Betriebsmodell A Teil des zentralen Postfach-Backends, im Betriebsmodell B zentral oder organisationsintern, im Betriebsmodell C organisationsintern (Konzept). Organisationsintern z. B. über das IdM der Organisation, etwa LDAP/AD oder Keycloak (Vorschlag) | 1102, 1112 |
| **Föderationsliste und Trust-Liste** | Vertrauenslisten des Verbunds, jeweils unter einem eigenen Vertrauensanker signiert. Die Föderationsliste führt die zugelassenen Postfach-Backends; die Verbund-Governance nimmt sie nach der Registrierung im SSP manuell auf. Die Trust-Liste führt die zugelassenen Nachweisstellen mit Schlüsseln, Gültigkeitszeiträumen und Statushistorie. | Neuentwicklung. Schlüssel der Trust-Liste in einem JWKS-kompatiblen Format (Konzept) | 1108, 1144, 1145, 1148 |
| **Protokollkonverter** | Bindet Fremdsysteme an, z. B. den EGVP-Verbund der Justiz über OSCI, ohne die Ende-zu-Ende-Verschlüsselung aufzubrechen. Bridges, die Nachrichten entschlüsseln, sind ausgeschlossen. | Neuentwicklung. Frameworks für Matrix Application Services (z. B. mautrix) als Gerüst (Vorschlag) | 0010 |

## 2. Infrastrukturnutzende Systeme (Postfach-Zugänge)

| Komponente | Rolle in ZaPuK | Wiederverwendbare Komponente / Open Source | ADRs |
| --- | --- | --- | --- |
| **Zentraler Postfach-Zugang** (Web und App) | Frontend für alle Teilnehmendengruppen. Führt die Postfächer einer Person aus verschiedenen Bereichen zusammen, stellt Abholscheine für die EUDI-Wallet dar. Er wird modular entwickelt, damit er in bestehende Frontends eingebettet werden kann, z. B. ins Bundesportal und perspektivisch in die Deutschland-App. | Artefakte aus dem Vorhaben **„Neo“** (Web-App, iOS-App) werden übernommen (Konzept). Element Web und Element X als Referenz-Clients (Vorschlag). | 0005, 1105, 1146 |
| **Software Development Kit (SDK)** | Kapselt die Ende-zu-Ende-Verschlüsselung (Schlüsselmanagement, Ver- und Entschlüsselung), Identitätsnachweise und Key Backup. Auch die zentralen Frontends sollen es nutzen. | Matrix-SDK, integriert in das **FIT-Connect-SDK** (Konzept, Kap. 4.1.2). Als Matrix-SDK käme das **Matrix-Rust-SDK** in Frage (Vorschlag). | 0009, 1147 |
| **Fachportale** (z. B. ELSTER, Justizportale) | Dezentrale Zugänge für einen Verwaltungsbereich. Sie sehen nur die Bereichs-MXID dieses Bereichs. | Anbindung über das SDK oder die Matrix-Client-Server-API | 0003, 1105 |
| **Fachverfahren und Unternehmensanwendungen** | Versenden und empfangen interaktiv oder automatisiert (M2M) über technische Nutzer:innen mit Client Credentials. | SDK | 0003, 0009, 1119 |
| **Weitere Client-Applikationen** | Desktop- und Mobile-Clients von Drittanbietern | SDK, offene API | 0003 |

## 3. Unterstützende externe Systeme

Diese Systeme gehören nicht zur Infrastruktur und werden nicht im Programm umgesetzt. Die Zielarchitektur definiert nur die Schnittstellen zu ihnen.

| Komponente | Rolle in ZaPuK | Wiederverwendbare Komponente / Open Source | ADRs |
| --- | --- | --- | --- |
| **BundID** | Identitätsanbieter für Privatpersonen | Bestandssystem | 0014, 1105 |
| **Org-Konto (Mein Unternehmenskonto)** | Identitätsanbieter für private Organisationen und öffentliche Stellen | Bestandssystem | 0015, 0016 |
| **eID-Server** | Authentisierung von Privatpersonen mit der eID | Bestandssysteme | 0014, 1105, 1106 |
| **EUDI-Wallet / European Business Wallet** | Künftiges Authentisierungsmittel, Abholung von Nachweisen über Abholscheine | – | 0014, 0015, 0016, 1146 |
| **Wallet-Adapter / Zentraler Issuer-Dienst (ZID)** | Ausstellung von Nachweisen in die EUDI-Wallet | – | 1146 |
| **PKI (V-PKI / ELSTER), Zertifizierungsstelle des Verbunds, öffentliche PKI** | Zertifikate für Systeme der Organisationen, für die Server-Server-API und für die Client-Server-API der Postfach-Backends | Bestandssysteme bzw. Zielbild D-Stack | 1144 |
| **Qualifizierter Zeitstempeldienst** | Qualifizierte Zeitstempel für Bereitstellungsbestätigungen. Er erhält nur einen Hashwert. | Qualifizierter Vertrauensdiensteanbieter | 0018, 1144 |
| **Siegeldienst** | Qualifiziertes elektronisches Siegeln von Dokumenten vor dem Versand | Zentraler Dienst des Bundes | 0017 |
| **Malware-Scanner** | Prüfung empfangener Nachrichten im Machtbereich des E2EE-Endpunkts | **ClamAV** als Beispiel für den Scandienst der Organisation (Konzept). Ein zentraler Malware-Scanner wie der Matrix Content Scanner ist ausgeschlossen (ADR-1130, Option D). | 1130 |
| **Föderale API-Autorisierungsinfrastruktur (FöPD)** | Autorisierung von System-zu-System-Zugriffen (Authorization Server, Client-Registrierung, Policy Decision Points) | – | – |
| **EGVP-Verbund** (OSCI-Intermediär, SAFE-Verzeichnis) | Bestehende Kommunikationsinfrastruktur der Justiz, angebunden über den Protokollkonverter. Das SAFE-Verzeichnis wird für das Adressregister der Justiz nachgenutzt. Im Konzept nicht in Tabelle 12 aufgeführt, aber in Kap. 4.2.3.2 und 5.2.2.7 beschrieben. | Bestandssystem, betrieben von der BLK Justiz | 0010 |
| **IdM der Organisation** | Organisationsinternes Identitätsmanagement. Quelle für den Org-IdP-Adapter und, in den Betriebsmodellen B und C, für das Berechtigungsverzeichnis. Im Konzept nicht in Tabelle 12 aufgeführt. | Bestandssysteme der Organisationen | 1108, 1112 |

## 4. Komponenten für die Transition

Diese Komponenten werden nur übergangsweise gebraucht und sind nicht Teil der Zielarchitektur im engeren Sinn.

| Komponente | Rolle in ZaPuK | Wiederverwendbare Komponente / Open Source | ADRs |
| --- | --- | --- | --- |
| **Legacy-Fassade ZBP** | Die bestehende API des Zentralen Bürgerpostfachs (ZBP) bleibt für bereits angebundene Systeme bestehen und leitet Nachrichten an das Matrix-basierte Backend weiter. | Neuentwicklung für die Transition (Konzept, Kap. 4.2.3.1) | – |
| **Bridges der Transition** | Nehmen Nachrichten entgegen, die in der Bestandslösung nicht Ende-zu-Ende-verschlüsselt vorliegen. Davon zu unterscheiden sind Bridges, die verschlüsselte Nachrichten entschlüsseln; diese sind ausgeschlossen. | Konzept, Kap. 5.2.2.7 | 0010 |

## Hinweis zur Verschlüsselungsschicht

Laut [ADR-0012](../../sources/ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-0012-Ende-zu-Ende-Verschlüsselungsschicht.md) ist **Messaging Layer Security (MLS)** die Zielschicht für die Ende-zu-Ende-Verschlüsselung, nicht Olm/Megolm. Bibliotheken wie vodozemac, die heute in Matrix-Clients eingesetzt werden, entsprechen damit nur dem aktuellen Stand und nicht dem Zielbild. Für MLS käme z. B. OpenMLS in Frage (Vorschlag).
