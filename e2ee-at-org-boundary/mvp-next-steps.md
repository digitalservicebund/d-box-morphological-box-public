# MVP für V2-B1: Was es braucht

Die d-box ist ein geplantes zentrales, bidirektionales Verwaltungspostfach für die deutsche öffentliche Verwaltung und Teil des Deutschland-Stacks. Diese Datei listet auf, was nötig wäre, um einen MVP der d-box nach der Empfehlung [V2-B1](rationale/empfehlung-v2-b1.md) (ein staatlicher Betreiber, E2EE bis Organisationsgrenze bzw. Endgerät) zu bauen. Der Schwerpunkt liegt auf dem Engineering-Team. Weitere Bedarfe stehen als Stichworte dahinter.

> [!note]
> Erster Entwurf, nicht abgestimmt.

## Annahmen zum MVP-Scope

- **Ein Betreiber, ein Backend** für alle Beteiligten. **Betrieb durch einen externen, zertifizierten Betreiber** (Empfehlung, siehe [Betrieb](#betrieb)). Das Engineering-Team betreibt das Produkt nicht selbst.
- **Absenderseite:** eine Behörde einer Kommune mit **mehreren Fachverfahren**, die über das SDK an die d-box angebunden werden. Die Fachverfahren bleiben abstrakt, es gibt kein bestimmtes Verfahren als Vorbild.
- **Empfängerseite:** eine Organisation, die **mehrere Software-Produkte** nutzt, um mit den Ämtern zu kommunizieren. Sie bindet diese direkt über das SDK an die d-box an. Die Organisationsgrenze liegt bei beiden Seiten am jeweiligen Software-Produkt, das das SDK einbindet. Intern verteilt die Organisation mit eigener Software.
- **Bürger:innen** sind im MVP nicht im Scope (Annahme, abzustimmen). Damit entfallen zunächst Endgerät-E2EE für Privatpersonen, BundID-Anbindung und Zuordnung von Personen.
- **Richtung:** Behörde an Organisation und Antworten im selben Raum/Kanal. Erstkontakt durch die Organisation und förmliche Zustellung (QERDS) können später folgen.
- **Der Betreiber sieht nur Chiffrat.** Metadaten bleiben sichtbar und sind streng zu schützen (siehe [Empfehlung](rationale/empfehlung-v2-b1.md#anforderungen-v2-b1)).

Eine Abgrenzung der Komponenten für einen konkreten Fall steht beispielhaft in [components/mvp-kfz-steuer.md](components/mvp-kfz-steuer.md). Sie ist hier nicht Maßstab.

## Engineering-Team

### Benötigte Skills

- **Produkt- und Verwaltungskenntnis:** Fachverfahrensrealität, Release-Zyklen der Hersteller, Posteingang und Akte, Priorisierung
- **Architektur:** verteilte Systeme, Messaging, offene versionierte Client-APIs, ADRs
- **Kryptografie und Sicherheit:** Schlüsselverwaltung, Key Backup und Recovery, hybride und quantensichere Verfahren, Threat Modeling, BSI TR-02102, Review geprüfter Bibliotheken. Keine eigene Kryptografie schreiben
- **Backend:** Nachrichten- und Postfachdienste, Anhänge, Quittungen, Metadatenminimierung, Löschfristen
- **SDK und Clients:** Mehrplattform (Web und eine Plattform für Fachverfahren, z. B. JVM oder .NET), Browser-Kryptografie, API-Design, Doku und Beispielcode
- **Web-Frontend und Barrierefreiheit:** TypeScript, BITV 2.0, Schlüssel-UX (Geräteverlust, Vertretung, Einladung)
- **Integration:** Adapter zu Fachverfahren und Unternehmenssoftware, Onboarding externer Anbieter, Sandbox
- **Plattform und Release-Engineering:** CI/CD, signierte Builds, SBOM, betreibbare Auslieferung, Betriebs- und Notfallhandbuch, Zusammenarbeit mit dem Betreiber
- **Qualitätssicherung:** Testautomatisierung, Interoperabilität zwischen SDK-Versionen, Last- und Ausfalltests
- **Informationssicherheit und Datenschutz:** IT-Grundschutz, ISMS, NIS2, DSGVO, Datenschutz-Folgenabschätzung. Kann teils aus Fachstellen kommen

### Engpässe bei den Skills

- **Kryptografie:** knapp und für Schutzbedarf „sehr hoch“ nicht verhandelbar. Entscheidend ist, geprüfte Bibliotheken zu verwenden und sauber zu integrieren. Ein unabhängiges Krypto-Audit ist eingeplant.
- **Fachverfahrenskenntnis:** selten. Muss das Engineering-Team sich erarbeiten oder über eine feste Kooperation einbringen (Kooperationsaufwand).
- **Betrieb mit 24/7-Anspruch:** Geo-Redundanz, gestufte Releases und ein SOC (Security Operations Center) sind in der Empfehlung das Gegenmittel gegen den Ausfall einzelner Komponenten (reduziert den Blast Radius). Das Engineering-Team leistet das nicht selbst, sondern vergibt es an einen externen, zertifizierten Betreiber. Skills werden dann für Übergabe, Abnahme und Steuerung des Betreibers gebraucht.

### Themenblöcke (Engineering)

- **Architektur und Grundlagen:** Entscheidungen zu Protokoll bzw. technischer Basis für Nachrichtenaustausch und E2EE, Adressierung, Metadatenmodell und Schlüsselverwaltung.- **Postfach-Backend und Identität:** Postfächer, Nachrichten, Anhänge, minimale Quittungen, Löschfristen, Administrationsschnittstelle, Anmeldung der Organisation, technische Nutzer für Fachverfahren, Vertretungsberechtigung in Minimalform.
- **Client-SDK und offene APIs:** SDK mit E2EE, das die Fachverfahren der Behörde und die Software-Produkte der Organisation direkt einbinden. Umsetzung der Schlüsselverwaltung im SDK mit Key Backup und Recovery, Mehrgeräte- und Mehrpersonen-Szenarien sowie über mehrere Fachverfahren bzw. Produkte derselben Organisation hinweg. Versionierte Schnittstelle mit Dokumentation, Beispielcode, Sandbox und Konformitätstests für Dritte.
- **Web-App:** Lesen, Antworten, Einladen von Mitarbeitenden, Anzeige von Absender und Status, barrierefrei.
- **Auslieferung, Betreiberanbindung und Rückfall:** Umgebungen, CI/CD, signierte Builds, SBOM, Betriebs- und Notfallhandbuch, Übergabe und Abnahme mit dem Betreiber, Monitoring-Anbindung, Verhalten bei Ausfall, gelöschtem Postfach oder Rückfall auf Papier.
- **Sicherheitsnachweise:** Threat Model, Pentest, unabhängiges Krypto-Audit, Härtung, Schwachstellenmanagement.

## Betrieb

Wir empfehlen, den Produktivbetrieb einem **externen, zertifizierten Betreiber** zu übertragen und nicht im Engineering-Team aufzubauen. Das passt zu V2-B1 (ein Betreiber) und zu den Betriebsanforderungen der Empfehlung (Geo-Redundanz, gestufte Releases, 24/7-SOC).

- **Anforderungen an den Betreiber (Entwurf):** Zertifizierung (z. B. ISO 27001 auf Basis IT-Grundschutz), Betrieb in der EU, Eignung für Schutzbedarf „sehr hoch“, SOC, Vorfallmeldung (NIS2/BSIG), Mitwirkung beim Sicherheitskonzept, Verpflichtung auf Steuer-, Sozial- und Privatgeheimnis, Exit- und Übergabeklauseln.
- **Aufgabenteilung:** Das Engineering-Team liefert betreibbare Software, Betriebs- und Notfallhandbuch. Der Betreiber betreibt, überwacht und härtet die Plattform und liefert Betriebsnachweise. Wer den Support leistet, ist zu klären (siehe unten).
- **Zu klären:** Vergabeweg, Verträge und Service-Level, Aufteilung von Support (Stufe 1 und 2) und Service-Desk für Behörden und Organisationen (z. B. bei Schlüsselverlust) zwischen Betreiber, Auftraggeber und Engineering-Team, Lock-in-Risiko (offene Protokolle, Open Source, dokumentierte Auslieferung), Umgang mit Metadaten beim Betreiber (Zugriff und Protokollierung).

## Weitere Bedarfe

### Offene Entscheidungen

- **Scope bestätigen:** Bürger:innen im MVP ausgeschlossen? Welche Nachrichtenarten (nur Bescheide, auch Antworten und Anträge)?
- **Pilotpartner:** welche Kommune und Behörde, welche Fachverfahren, welche Organisation und welche Software-Produkte der Organisation.
- **Technologiebasis:** Eigenentwicklung oder Aufbau auf einem Open-Source-Protokoll bzw. -Server. Betrifft Lizenzen, Reife, Auditierbarkeit und Abhängigkeit von einem Dienstleister.
- **Verschlüsselungsverfahren und Rollen im Schlüsselmanagement:** wer verwaltet Identitäten und Schlüsselbeglaubigung, damit „Betreiber ohne Klartextzugriff“ tatsächlich kryptografisch gilt. Key Backup und Recovery: Wie viel Komfort bei vertretbarem Risiko?
- **Adressierung:** pseudonyme Adressen mit eigenem Verzeichnis oder externe Kennung.
- **Metadaten:** welche bleiben im Klartext, welche Zugriffs- und Protokollierungsregeln gelten.
- **Betreiber:** Auswahl des externen, zertifizierten Betreibers (Kriterien, z. B. ISO 27001 auf Basis IT-Grundschutz, Betrieb in der EU, Eignung für Schutzbedarf „sehr hoch“), Hosting und Cloud-Anteil, Verfahren der Vergabe.
- **Echtheit des Absenders:** Woran erkennt die Organisation im MVP, dass eine Nachricht von der Behörde stammt? Mögliche Ansätze reichen von einer festen Liste bekannter Absender bis zu Identitätsnachweisen pro Nachricht über Nachweisstellen (siehe [Komponentenübersicht](components/Komponentenuebersicht.md)).
- **Quittungen und Zeitstempel:** welche im MVP ausreichen. QERDS kann später folgen (siehe [Pflichten](pflichten.md), „Vertrauensdienste (eIDAS)“).
- **Governance:** Rolle des BMDS als Auftraggeber und Verantwortlicher, Einbindung der Länder und Kommunen, Rolle von IT-Planungsrat und FITKO.
- **Offene Schnittstellen und Standards:** Standardisierung selbst treiben oder an bestehende Standards (z. B. Deutschland-Stack, FIT-Connect) anschließen.
- **Wie wird der Opt-in der Organisation abgebildet** (Einwilligung, Widerruf) und wer hält den Nachweis?
- **Qualitätssicherung:** eigener Themenblock oder Teil der übrigen Blöcke (Testautomatisierung, Interoperabilität zwischen SDK-Versionen, Last- und Ausfalltests)?

### Rechtsfragen

- **Rechtsgrundlage für die Bekanntgabe** durch Bereitstellung und die Zugangseröffnung für Antworten (z. B. VwVfG, AO, SGB je nach Fachrecht). Wirkt die Einwilligung der Organisation pro Fachverfahren oder pro Behörde?
- **Schriftformersatz und Beweiswert** der Quittungen ohne qualifizierte Zeitstempel.
- **Gesetzliche Grundlage und Verantwortlichkeit nach DSGVO** (Art. 26 oder 28), Datenschutz-Folgenabschätzung, Auftragsverarbeitung.
- **Geheimnisschutz** (Steuer-, Sozial-, Privatgeheimnis) beim Betreiber und seinem Personal, trotz E2EE wegen sichtbarer Metadaten.
- **NIS2 und BSIG:** Einordnung des Betreibers (Bund, Land, Kommune, privat), Meldewege.
- **Kompetenzfragen** Bund, Länder, Kommunen (Art. 91c GG), kein Nutzungszwang für Länder und Kommunen.
- **Vergaberecht** für Entwicklung, Betrieb und Audit.
- **Barrierefreiheit** (BITV 2.0) und Pflichten aus dem OZG und der OZSV (Anwendbarkeit prüfen).

### Fachverfahren, Software-Anbieter und Pilotpartner

- **Fachverfahrenshersteller der Behörde:** Bereitschaft und Kapazität, das SDK direkt einzubinden. Release-Zyklen, Vertragslage, Kosten für Anpassung.
- **Schlüssel und Identität bei mehreren Fachverfahren:** Jedes Fachverfahren bzw. Software-Produkt bindet das SDK selbst ein. Wie werden Schlüssel und Identität der Organisation über mehrere Produkte hinweg verwaltet und getrennt, z. B. nach Berechtigung und Aktenzeichen? Wer pflegt die Konfiguration bei der Behörde (Behörde, kommunaler IT-Dienstleister, d-box-Projektteam)?
- **Software-Anbieter der Organisation:** ERP, Buchhaltung, Dokumentenmanagement, Steuer- und Flottensoftware usw. Welche Produkte, welche Schnittstellen, welche Rolle haben die Hersteller bei der Anbindung?
- **Eintrittsbarriere für Dritte:** offene Dokumentation, Sandbox, Test- und Konformitätsverfahren, Support, Entwickler-Community.
- **Pilotbehörde und Pilotorganisation:** Ansprechpartner, Zielbild, Erfolgskriterien, Einverständnis zur Auswertung.
- **Eingliederung in die Posteingangs- und Aktenprozesse der Behörde** (E-Akte, Sachbearbeitung).

### Sicherheit und Nachweise

- Schutzbedarfsfeststellung nach BSI-Standard 200-2 und Sicherheitskonzept vor dem Produktivbetrieb.
- Unabhängiges Krypto-Audit und Pentest, Dokumentation der Ergebnisse.
- Post-Quanten-Krypto-Agilität von Beginn an (hybride Verfahren, Krypto-Kataster).
- Betriebs- und Notfallhandbuch (nach BSI-Standard 200-4), Meldeprozess für Vorfälle.
- Verfahren für Schlüsselverlust im Service-Desk.

### Organisation und Finanzierung

- **Auftraggeber und Mandat:** formaler Auftrag, Budget für mindestens die Dauer bis zum Pilotbetrieb, Entscheidungsgremium.
- **Beschaffung:** Personal, Dienstleister, externe Audits, Hosting.
- **Betriebsorganisation:** Service-Desk, Support für Behörden und Organisationen, Onboarding-Prozess, Verträge und Nutzungsbedingungen.
- **Kommunikation und Politik:** Befürchtung von Machtkonzentration beim Bund, Verhältnis zu bestehenden Länder- und Fachpostfächern, Abgrenzung zu bestehenden Lösungen.
- **Evaluation:** Messgrößen für den MVP (Zahl angebundener Verfahren, Zustellquote, Ausfallzeiten, Aufwand der Anbindung).

## Harte Abhängigkeiten

Eigene Einschätzung, mit dem d-box-Projektteam zu prüfen.

- **Pilotpartner und Fachverfahrenshersteller:** blockieren echte Integration und Pilot, langer Vorlauf. Sofort starten, bis dahin Testadapter und Referenz-Client.
- **Externer Betreiber (Vergabe):** blockiert Produktivbetrieb mit Echtdaten, langer Vorlauf. Sofort starten, Entwicklung läuft auf eigener Testumgebung.
- **Rechtsgrundlage und Datenschutz-Folgenabschätzung:** blockieren Echtdaten, nicht die Entwicklung. Früh klären.
- **Technologiebasis und Verschlüsselungsverfahren:** blockiert SDK, Backend-Datenmodell, Audit und alle Integrationen. Zuerst entscheiden. SDK-Schnittstelle abstrakt halten.
- **Schlüsselmodell der Organisation** (mehrere Produkte, Mehrpersonen-Zugriff, Key Backup): größtes technisches Risiko, blockiert SDK-API und Web-App-Abläufe. Früh im Schlüsselmodell-Spike klären.
- **Sicherheitskonzept, Krypto-Audit, Pentest:** blockieren die Freigabe für Echtdaten. Audit-Termin früh buchen, das Audit braucht eingefrorenes Design.
- **Anmeldung der Organisation (z. B. Org-Konto):** blockiert nur den Pilot. Bis dahin Testnutzer.
- **Nicht blockierend:** QERDS (kann später folgen), Bürger:innen und Benachrichtigungen (Annahme).

## Vertikale Schnitte

Jeder Schnitt geht quer durch mehrere [Themenblöcke](#themenblöcke-engineering) (insbesondere SDK, Backend und Auslieferung) und ist vorführbar. S0 bis S2 brauchen weder Pilotpartner noch Betreiber noch Rechtsklärung.

- **S0 Walking Skeleton:** Referenz-Client sendet verschlüsselt an ein minimales Backend, ein zweiter Client entschlüsselt. Backend hält nur Chiffrat. Pipeline und Testumgebung stehen.
- **S1 Zustellung:** Dokument von „Behörde“ an „Organisation“, Abruf, minimale Quittung, Anzeige in der Web-App.
- **S2 Antwort:** Organisation antwortet im selben Raum/Kanal.
- **S3 Fachverfahren per SDK:** Testverfahren bindet das SDK direkt ein. Sandbox und Beispielcode für Dritte.
- **S4 Zwei Produkte, eine Organisation:** bestätigt das Schlüsselmodell aus dem Schlüsselmodell-Spike im echten SDK.
- **S5 Mitarbeiterwechsel und Recovery:** neue Person liest ältere Nachrichten, Geräteverlust.
- **S6 Pilot mit Echtdaten:** Betreiber, Audit, Pentest und Rechtsgrundlage stehen.

Zusätzlich, **kein Schnitt:** Der **Schlüsselmodell-Spike** ist ein Wegwerf-Prototyp und läuft parallel zu S0 bis S2. Zwei Produkte und mehrere Personen einer Organisation, Key Backup und Recovery. Er klärt das Schlüsselmodell früh, der Code geht nicht in das Produkt.

Bewusste Abkürzungen, später zurückzubauen: minimale Quittung ohne qualifizierten Zeitstempel, keine Benachrichtigungen, einfache Anmeldung für Tests.

## Reihenfolge

- **Sofort parallel:** Pilotpartner und Hersteller gewinnen, Betreiber-Vergabe, Rechtsklärung, Audit-Termin.
- **Kurz entscheiden:** Technologiebasis, Verschlüsselungsverfahren, Scope.
- **Dann bauen:** S0 bis S2, parallel der Schlüsselmodell-Spike, danach S3 bis S5, dann Audit und S6.
