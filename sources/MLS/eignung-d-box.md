# Eignung von MLS (RFC 9420 / RFC 9750) für die d-box

> [!note]
> Erster Entwurf, fachlich nicht abgestimmt. Belegstufen: ohne Marker = Primärquelle im Volltext geprüft; `[Indiz]` = Sekundärquelle oder Schlussfolgerung; `[Annahme]` = ohne Beleg, zu prüfen. Die RFC-Texte wurden am 15.12.2026 von rfc-editor.org abgerufen. Kürzel der Quellen stehen in der Tabelle [Hauptquellen](#hauptquellen).

## Kurzfazit

MLS passt als Verschlüsselungsschicht gut zu den Varianten V2-B1 und V2-B2, wenn die Gruppe klein bleibt (Bürger:in und Gateway der Organisation) und die Organisation den Klartext an der Grenze selbst verteilt. Die Stärken liegen bei Asynchronität, Standardisierung und Mehrgerätefähigkeit. Die eigentlichen Risiken liegen nicht im Protokoll, sondern in Betriebsfragen, die MLS offenlässt: Wer betreibt den Authentication Service, wie kommt eine Bürger:in an Schlüsselmaterial, bevor sie erstmals Nachrichten erhält, und wie werden Schlüssel nach Geräteverlust wiederhergestellt. Für die Föderation (V2-B2) ist die Standardisierung noch nicht belegt. Empfehlung: MLS als Zielschicht beibehalten (wie ZaPuK), die offenen Punkte klären und die Wahl hinter einer austauschbaren SDK-Schnittstelle halten (siehe [Empfehlung](#empfehlung-für-weitere-klärung)).

## 1. Anforderungen aus dem Repo

| Nr. | Anforderung | Beleg |
|---|---|---|
| A1 | Betreiber hat keinen Klartextzugriff. Nachrichten und Anhänge werden im Client-SDK Ende-zu-Ende verschlüsselt, das Backend speichert nur Chiffrat. | [README.md](../../e2ee-at-org-boundary/README.md), [container.md](../../e2ee-at-org-boundary/components/container.md) |
| A2 | E2EE endet bei Behörden an der Organisationsgrenze (intern verteilt die Organisation selbst), bei Bürger:innen am Endgerät. | [README.md](../../e2ee-at-org-boundary/README.md#gemeinsame-annahme-wo-die-verschlüsselung-endet) |
| A3 | Zwei Varianten: ein staatlicher Betreiber (V2-B1, empfohlen) und staatlich-föderierter Verbund (V2-B2). Beide müssen E2EE über Betreibergrenzen hinweg tragen. | [empfehlung-v2-b1.md](../../e2ee-at-org-boundary/rationale/empfehlung-v2-b1.md), [kontext.md](../../e2ee-at-org-boundary/components/kontext.md) |
| A4 | Clients: Web-App (auch für Privatpersonen, Fallback für Organisationen), D-App, Fachverfahren und Organisationssoftware über das Client SDK. | [container.md](../../e2ee-at-org-boundary/components/container.md) |
| A5 | Offen: welche Metadaten (Kommunikationsbeziehungen, Adressen, Profileinträge) unverschlüsselt bleiben. | [kontext.md](../../e2ee-at-org-boundary/components/kontext.md#offene-punkte) |
| A6 | Pflichten: E2EE und Metadatenminimierung von Beginn an, keine eigene Kryptografie, unabhängiges Krypto-Audit, Krypto-Agilität und hybride Post-Quanten-Verfahren nach TR-02102 von Beginn an, NIS2-Risikomanagement mit Dokumentation zu Kryptografie, Lieferkette und MFA. | [pflichten.md](../../e2ee-at-org-boundary/pflichten.md#pflichten) |
| A7 | Integrität „sehr hoch“, Quittungen müssen vor Gericht beweisen. Qualifiziertes Siegel der Behörde auf Bescheiden, qualifizierter Zeitstempel auf Quittungen. | [pflichten.md](../../e2ee-at-org-boundary/pflichten.md#einstufung) |
| A8 | Die d-box ist Übermittlungsweg, nicht Akte: Nachrichten werden in die E-Akte übernommen und Archiven angeboten. | [pflichten.md](../../e2ee-at-org-boundary/pflichten.md#pflichten) (Abschnitt Aufbewahrung) |
| A9 | Regeln für Vertretung und Lebenszyklus, Service-Desk besonders bei Schlüsselverlust. | [pflichten.md](../../e2ee-at-org-boundary/pflichten.md#pflichten) (Abschnitte Lebenszyklus, Betrieb) |
| A10 | Zielarchitektur ZaPuK: MLS ist Zielschicht, übergangsweise Olm/Megolm. | [ADR-0012](../ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-0012-Ende-zu-Ende-Verschlüsselungsschicht.md) |
| A11 | ZaPuK verlangt Perfect Forward Secrecy, Post-Compromise Security und Plausible Deniability (SIC_VER_ÜBE_029), Krypto-Agilität (SIC_VER_ÜBE_031) und kein Brechen oder Umgehen durch Betreiber oder Dritte (SIC_VER_ÜBE_032). | [ADR-0012](../ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-0012-Ende-zu-Ende-Verschlüsselungsschicht.md) |

## 2. Relevante MLS-Eigenschaften

| Nr. | Eigenschaft | Beleg |
|---|---|---|
| M1 | MLS ist ein Standards-Track-Protokoll der IETF für asynchrone Gruppen-Schlüsselvereinbarung mit Forward Secrecy und Post-Compromise Security, Gruppengröße von zwei bis tausende. RFC 9750 (Architektur) ist informational. | [R9420] Abstract, [R9750] Status |
| M2 | Der Delivery Service (DS) verteilt Nachrichten und dient als Verzeichnis für Anfangsschlüsselmaterial (KeyPackages), damit Nachrichten auch an Offline-Teilnehmende gehen. Ein bösartiger DS kann sich nicht selbst in Gruppen aufnehmen und den Gruppenschlüssel nicht gewinnen. | [R9750] Abschnitt 5 |
| M3 | Endpunkt-Authentisierung und damit die Vertraulichkeit des Gruppenschlüssels hängen vom korrekten Verhalten des Authentication Service (AS) ab. Der AS ist in der Spezifikation abstrakt, z. B. eine PKI (X.509) oder Fingerprint-Prüfung. | [R9750] Abschnitte 4 und 5, [R9420] Credential-Typen |
| M4 | Mitglieder ändern sich über Add-, Remove- und Update-Proposals, die ein Commit in eine neue Epoche überführt. Neue Mitglieder werden per Welcome-Nachricht aufgenommen. Gruppenmitgliedschaft ist kryptografisch gesichert und für alle Mitglieder einheitlich. | [R9750] Abschnitte 3.6 und 6.1, [R9420] |
| M5 | Ein neues Gerät ist ein neuer Client und erhält keine Historie. MLS unterstützt keine Wiederherstellung der Historie, Anwendungen können dies außerhalb von MLS lösen, was die FS- und PCS-Garantien abschwächen kann. | [R9750] Abschnitt 6.7 |
| M6 | Ein Client mit verlorenem Zustand kann der Gruppe als neues Mitglied erneut beitreten. Anwendungen können dafür einen Nachweis früherer Mitgliedschaft verlangen. Während des Zustandsverlusts versandte Nachrichten sind nicht entschlüsselbar. | [R9750] Abschnitt 6.6 |
| M7 | Der DS braucht eine Ordnung der Handshake-Nachrichten je Gruppe. Die meisten DS arbeiten stark konsistent. Ein bösartiger DS kann Nachrichten umsortieren oder Teilnehmende partitionieren, erkennbar nur durch Abgleich außerhalb des Protokolls. | [R9750] Abschnitt 5.2 |
| M8 | Nachrichten tragen im unverschlüsselten Kopf `group_id`, Epoche und Nachrichtentyp. Anwendungsnachrichten sind immer verschlüsselt. Handshake-Nachrichten (Proposal, Commit) sollen als `PrivateMessage` verschlüsselt werden (SHOULD), dürfen aber als `PublicMessage` laufen. Metadatenvertraulichkeit gegenüber Netzbeobachtern wird dem Transport (TLS, QUIC) überlassen. Der DS braucht Zustelladressen. | [R9420] Abschnitt 6, [R9750] Abschnitte 8.1 und 8.1.2 |
| M9 | Nachrichten sind vom Absender signiert. Deniability ist kein Designziel, sie kann durch Architekturentscheidungen teilweise erreicht werden. | [R9750] Abschnitt 8.2.3, [ADR-0012](../ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-0012-Ende-zu-Ende-Verschlüsselungsschicht.md) |
| M10 | Die Arbeitsgruppe MIMI (IETF) erarbeitet Bausteine für interoperable Messaging-Dienste mit MLS: Identität über Dienste hinweg (z. B. X.509 oder Verifiable Credentials), föderierter Delivery Service samt Transport zwischen Domänen, Einführungsproblem (Kontaktaufnahme über Dienstgrenzen), Inhaltsformat unter E2EE. Die Charta nennt, dass MLS die Ordnung der Handshake-Nachrichten verlangt. | [MIMI] Charta |
| M11 | ZaPuK-Bewertung: MLS wurde für zentralisierte Systeme entworfen und ist in dezentralen Systemen nicht trivial einsetzbar, Vorarbeiten existieren. MLS enthält nach ZaPuK (Stand der ADR, April 2025) keine Post-Quanten-Verfahren, Ansätze werden diskutiert. | [ADR-0012](../ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-0012-Ende-zu-Ende-Verschlüsselungsschicht.md) |

## 3. Bewertung je Kriterium

Die Bewertung ist eigene Einschätzung auf Grundlage von Abschnitt 1 und 2. Skala: passt, passt mit Auflagen, offen, passt nicht.

### 3.1 Asynchronität (Bürger:in offline, Fachverfahren)

**passt.** MLS ist für asynchrone Gruppen ausgelegt (M1, M2). Ein Fachverfahren kann an eine offline befindliche Bürger:in eine Gruppe mit Welcome senden, sofern deren KeyPackage beim DS liegt.

Auflage: Das Verfahren funktioniert nur, wenn die Empfänger:in vorher Schlüsselmaterial hinterlegt hat (M2). Für eine Bürger:in, die sich noch nie angemeldet hat, existiert kein KeyPackage. Damit ist offen, wie eine Behörde ihr eine erste verschlüsselte Nachricht zustellt (siehe [Offene Fragen](#offene-fragen)). Das Problem betrifft Olm/Megolm in Neo ebenso [Indiz]. Gegenrichtung: Die Behörde muss ihre KeyPackages über das Gateway laufend nachliefern, auch „Last-Resort“-KeyPackages sind mit Vorsicht zu handhaben [R9750 Abschnitt 5.1].

### 3.2 Gruppen: Funktionspostfach, Organisation, 1:1-Kanal

**passt, mit Entlastung durch V2.** Weil E2EE bei Behörden an der Organisationsgrenze endet, besteht die MLS-Gruppe je Vorgang nur aus Bürger:in (ggf. mehrere Geräte) und einem Gateway-Client der Organisation. Das entspricht ZaPuK ADR-1101 Option C, ein technischer Nutzer mit Klartextzugriff an der Grenze [ADR-1101](../ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1101-Mehrbenutzer-Kommunikation-Festlegung-E2EE-Endpunkte.md). Die Mehrbenutzer-Fähigkeit von MLS (M4) wird dann nicht für Sachbearbeiter:innen gebraucht. Die Komplexität großer Gruppen entfällt.

Auflagen: Das Gateway hält für sehr viele Gruppen (eine je Vorgang und Bürger:in, wie in Neo je Vorgang ein Raum, siehe [Neo-ADR-Umsetzung](../ZaPuK/Neo-ADR-Umsetzung.md)) kryptografischen Zustand. Ob das bei Millionen Gruppen sinnvoll skaliert, ist nicht belegt [Annahme]. Weiter: Das Gateway ist ein zentraler Schlüsselhalter der Organisation und braucht Härtung (ADR-1101, Risiken zu Option B).

Zur Variante „Mitglieder bis ins Fachverfahren“ (ADR-1101 Option B): ZaPuK nennt als Risiko, dass mit MLS ein technischer Nutzer ohne Schlüssel (schlüsselloser FP-Bot, [ADR-1109](../ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1109-Raumtopologie-Funktionspostfaecher.md) Option C) nicht mehr verfügbar sein kann, weil Gruppenzugehörigkeit kryptografisch gesichert ist. Für die d-box-Varianten mit Org-Gateway ist das kein Hindernis.

### 3.3 Mehrgeräte

**passt mit Auflagen.** Jedes Gerät ist ein eigener MLS-Client (M5). Das ist für Bürger:innen mit Smartphone, Browser und ggf. zweitem Gerät sauber, vermeidet aber keinen Aufwand: Jedes neue Gerät sieht ältere Nachrichten nicht, ohne dass eine Anwendungslösung die Historie überträgt. Das entspricht dem von ZaPuK beschriebenen Risiko, dass nach Re-Authentisierung vorherige Nachrichten nur nach erneuter Schlüsselweitergabe lesbar sind ([ADR-1147](../ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1147-Schluesselwiederherstellung.md)). Je zusätzlichem Gerät wächst die Mitgliederzahl der Gruppe, und jedes Gerät muss ein AS-Credential bekommen.

### 3.4 Geräteverlust, Key-Backup, Recovery

**offen, größte Lücke.** MLS selbst bietet keine Historienwiederherstellung (M5, M6). Der Neustart nach Zustandsverlust bedeutet Wiedereintritt als neuer Client. ZaPuK beschreibt Key Backup mit Wiederherstellungsschlüssel (Option A) und Re-Authentisierung (Option B, nachrangig) und hält fest, dass beides mit dem Wechsel auf MLS neu zu bewerten ist ([ADR-1147](../ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1147-Schluesselwiederherstellung.md)). Ein MLS-Äquivalent zum Matrix-Key-Backup gibt es im RFC nicht, eine Anwendungslösung muss entworfen und auditiert werden (A6: keine eigene Kryptografie). Die Querschnittsthemen des Repos ([vertraulichkeit_querschnittsthemen.csv](../../vertraulichkeit/vertraulichkeit_querschnittsthemen.csv)) beschreiben Key Backup und Wiederherstellung per neuer Identität als Matrix-Verfahren. Eine Sperrung verlorener Geräte ist in ADR-1147 als offener Punkt genannt. Bei MLS entspräche sie einem Remove-Commit des alten Clients, was einen Client voraussetzt, der committen kann (M4).

Wichtig für den Betrieb: Die Pflichten verlangen Service-Desk-Prozesse für Schlüsselverlust (A9). Mit einer Bürger:in als alleinigem Mitglied je Vorgang gibt es keinen zweiten Teilnehmer, der die Gruppe retten könnte, außer dem Org-Gateway.

### 3.5 Vertretung und Sachbearbeiterwechsel

**passt gut, weil außerhalb von MLS.** Durch das Ende der Verschlüsselung an der Organisationsgrenze sind Vertretung, Sachbearbeiterwechsel, Rollen und Rechte Sache der Organisation (A2), und die MLS-Gruppe ändert sich dabei nicht. Das ist der wesentliche Gewinn des V2-Ansatzes gegenüber Ende-zu-Ende bis Sachbearbeiter:in (V3, siehe [bewertung-3x3-matrix.md](../../e2ee-at-org-boundary/rationale/bewertung-3x3-matrix.md)). Würde man dagegen Sachbearbeiter:innen als eigene MLS-Mitglieder führen, müssten bei jedem Wechsel Add- und Remove-Commits laufen. Neue Mitglieder sehen dann ältere Nachrichten nicht (M5 gilt für Geräte, für neue Mitglieder folgt es aus dem Epochenmodell [Indiz]). Das widerspräche der Forderung nach Weiterarbeit bei Vertretung.

### 3.6 Archivierung, Revisionssicherheit, Aktenführung

**passt mit Auflagen, Spannung bei Beweiswert.** Klartext entsteht am Gateway der Organisation, dort kann sie in die E-Akte übernehmen und archivieren, so wie ZaPuK es in ADR-1135 Option C vorsieht ([ADR-1135](../ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1135-Veraktung-und-Aufbewahrung.md)). MLS ändert daran nichts, die Schicht ist neutral.

Spannung: Die Pflichten verlangen beweiswerterhaltende Quittungen, Siegel und Zeitstempel (A7). Die Signatur der MLS-Nachricht ist keine qualifizierte Signatur oder ein qualifiziertes Siegel und bindet an ein Gruppen-Credential (M9). Beweiskraft muss daher auf Anwendungsebene entstehen, etwa durch Siegel der Behörde auf dem Dokument vor der Verschlüsselung. Zugleich fordert ZaPuK Plausible Deniability auf Protokollebene (A11), die MLS nach ADR-0012 nicht bietet, die ZaPuK aber als vertretbar bewertet. Beide Forderungen schließen sich nicht aus, wenn Nachweise über Siegel und Quittungen laufen und nicht über die Protokollsignatur. Das ist eine Anforderungsklärung, keine MLS-Eigenschaft [Indiz].

### 3.7 Malware-Scanning

**neutral.** Prüfung ist nur dort möglich, wo Klartext vorliegt. Nach ZaPuK ADR-1130 prüft die Organisation am E2EE-Endpunkt (technischer Nutzer, Option C und E), Privatpersonen am Endgerät, Anhänge an Privatpersonen prüft die Organisation vor dem Versand ([ADR-1130](../ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1130-Malware-Prüfung.md)). Das Org-Gateway aus 3.2 ist dafür der natürliche Ort, der Betreiber scannt nichts. MLS bringt weder Vor- noch Nachteile gegenüber Megolm.

### 3.8 Authentisierung: BundID, Organisationskonto, Zertifikate

**passt mit Auflagen, kritischster Punkt für „Betreiber ohne Klartextzugriff“.** MLS überlässt die Identität dem AS (M3). Er stellt Credentials aus, die Identitäten an Signaturschlüssel binden. Für Organisationen liegt X.509 über die PKI nahe (Komponente PKI in [kontext.md](../../e2ee-at-org-boundary/components/kontext.md#nicht-eingezeichnet)). Für Bürger:innen müsste ein AS aus der BundID-Anmeldung (substanziell, [pflichten.md](../../e2ee-at-org-boundary/pflichten.md#einstufung)) ein Credential auf ein bereichsspezifisches Pseudonym ausstellen (Adressierung pseudonym je Bereich nach ZaPuK ADR-1105, noch nicht entschieden, [kontext.md](../../e2ee-at-org-boundary/components/kontext.md#offene-punkte)).

Risiko: Wer den AS kontrolliert, kann Credentials für beliebige Identitäten ausstellen und sich damit in Gruppen einfügen (M3, [R9750] Abschnitte 4 und 8.4.3 nennen bösartige AS und Gegenmaßnahmen als Erkennung, nicht als Verhinderung). Betreibt der d-box-Betreiber den AS, ist „Betreiber ohne Klartextzugriff“ (A1) nicht mehr durch das Protokoll garantiert, sondern durch Organisation und Kontrolle. ZaPuK kennt dasselbe Muster für die Nachweisstelle: Ein gemeinsamer Betreiber von Backend und Nachweisstelle kann eine neue kryptografische Identität erzeugen und mitlesen (ADR-1147, Risiken). Die Trennung von AS und DS ist damit eine harte Anforderung, in V2-B2 zusätzlich eine Frage der Vertrauensdomänen.

### 3.9 Metadaten beim Delivery Service

**passt mit Auflagen, im Vergleich zu Matrix eher besser, aber nicht gelöst.** Das MLS-Protokoll hält die unverschlüsselten Kopffelder klein (M8). Der DS braucht dennoch Zustelladressen, kennt Gruppen-IDs, Epochen und KeyPackage-Abrufe und damit Kommunikationsbeziehungen. Werden Handshakes als `PublicMessage` übertragen, sieht der DS zudem Mitglieder und Credentials ([R9750] Abschnitte 5.1 und 8.1.2 warnen, öffentlicher Gruppenzustand kann datenschutzrelevante Informationen enthalten). Für Neo/Matrix führt das Repo auf, dass Raummitgliedschaften, MXIDs, Geräte-IDs und Zeitpunkte beim Betreiber sichtbar sind ([vertraulichkeit_stufen.csv](../../vertraulichkeit/vertraulichkeit_stufen.csv)). Eine MLS-Lösung kann hier weniger preisgeben (nur `PrivateMessage` für Handshakes, keine Klartext-Gruppeninfo), muss es aber bewusst so bauen. Sender-Anonymität oder Schutz der Zustelladresse liefert MLS nicht (M8). Das Repo hat Metadatenminimierung als Pflicht (A6) und die Frage als offen (A5), die Entscheidung gehört in das SDK-Design, nicht in das Protokoll [Indiz].

### 3.10 Föderation im Verbund (V2-B2, MIMI)

**offen.** MLS verlangt je Gruppe eine einheitliche Ordnung der Handshake-Nachrichten (M7). Zwischen mehreren Betreibern braucht man dafür ein Verfahren (ein Hub-DS je Gruppe oder ein föderiertes Ordnungsverfahren). Genau dafür ist die Arbeitsgruppe MIMI eingerichtet (M10). ZaPuK weist darauf hin, dass MLS für zentralisierte Systeme entworfen wurde (M11). Ob MIMI-Spezifikationen für den Einsatz in einer Behörden-Föderation reif genug sind, wurde nicht geprüft, es wurden nur die Charta und keine Entwürfe gelesen [Annahme]. Für V2-B1 ist die Frage ohne Belang, weil ein DS genügt. Das stützt die Empfehlung V2-B1 zusätzlich: Die Komplexität „E2EE über Betreibergrenzen“ ([empfehlung-v2-b1.md](../../e2ee-at-org-boundary/rationale/empfehlung-v2-b1.md), Grund 3) trifft MLS besonders. In V2-B2 mit einer zentralen Bürger-Instanz und Behörden-Instanzen könnte der DS der Bürger-Instanz die Gruppenordnung übernehmen [Annahme], das ist zu klären.

### 3.11 Einmalnutzung ohne App (Web-App, Browser)

**offen.** Bürger:innen nutzen die Web-App, auch einmalig ([container.md](../../e2ee-at-org-boundary/components/container.md)). Für MLS braucht jeder Browser-Client Signatur- und Init-Schlüssel, ein AS-Credential und persistenten Zustand (Ratchet-Baum, Epochenschlüssel). Im Repo ist nicht beschrieben, wo dieser Zustand im Browser liegt (z. B. IndexedDB) und wie er bei gelöschten Browserdaten wiederhergestellt wird [Annahme]. Neo nutzt im Web matrix-rust-sdk mit WASM ([Neo-ADR-Umsetzung](../ZaPuK/Neo-ADR-Umsetzung.md)), dort liegt Erfahrung zu Browser-Schlüsseln vor. Für MLS wäre eine Rust-Bibliothek wie OpenMLS denkbar (nur als Vorschlag in [Komponentenuebersicht.md](../../e2ee-at-org-boundary/components/Komponentenuebersicht.md)), ob ein WASM-Build produktionsreif ist, ist nicht geprüft [Annahme]. Grundsätzliches Risiko jeder Web-App-E2EE: Der Betreiber liefert den Code aus und könnte manipulierten Code ausliefern [Annahme]. Das schwächt A1 für Web-Nutzende, unabhängig vom Protokoll, und ist in der Anforderungsklärung zu benennen.

## 4. Vergleich mit Alternativen

| Aspekt | MLS | Olm/Megolm (Matrix, Neo) | OSCI/EGVP | S/MIME, OpenPGP |
|---|---|---|---|---|
| Asynchron | ja [ADR-0012] | ja [ADR-0012] | ja [ADR-0012] | ja [ADR-0012] |
| Gruppen, Mehrgeräte | vorgesehen, skaliert über Baum [ADR-0012] | vorgesehen [ADR-0012] | nur 1:1, Gruppen und Mehrgeräte nur mit Zusatzmaßnahmen [ADR-0012] | vorgesehen [ADR-0012] |
| Post-Quanten | nicht im RFC, Ansätze [ADR-0012] | nicht, Ansätze [ADR-0012] | nicht [ADR-0012] | nicht [ADR-0012] |
| Standardisierung | IETF RFC 9420 [R9420] | Matrix Foundation, nicht IETF [ADR-0012] | deutscher Standard, EGVP als Bestandssystem | IETF und weitere [ADR-0012] |
| Reife im Repo-Kontext | in Neo nicht umgesetzt, Arminius/Segimer plant MLS [Indiz] [ARM] | in Neo produktionsnah im Pilot [NEO-UMS] | Bestand, Konverter laut [kontext.md](../../e2ee-at-org-boundary/components/kontext.md) | Bestand |
| Ordnung/Föderation | zentraler DS, MIMI in Arbeit [R9750] [MIMI] | für dezentrale Systeme konzipiert [ADR-0012] | Intermediäre | Transport-unabhängig |

Einordnung:

- **Matrix/Megolm (Neo):** Neo nutzt Megolm und weicht damit von ADR-0012 ab ([Neo-ADR-Umsetzung](../ZaPuK/Neo-ADR-Umsetzung.md)). ADR-0012 nennt Megolm als Übergang und rät zum Umstieg, sobald das Matrix-Ökosystem folgt. Das Matrix-Ökosystem ist laut ADR-0012 an MLS-Integration noch dran (MSCs). Ein Wechsel später ist machbar, wenn das SDK die Verschlüsselung kapselt (A6, Krypto-Agilität) und die Nachrichtenformate nicht vom Protokoll abhängen. Die Mehrnutzer-Risiken zu MLS (3.2) und Key Backup (3.4) sind in ZaPuK bereits angelegt.
- **OSCI/EGVP:** ZaPuK verwirft OSCI-Transport als E2EE-Schicht, weil nur Zweiparteienkommunikation vorgesehen ist und Gruppen und Mehrgeräte zusätzliche Maßnahmen brauchen ([ADR-0012](../ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-0012-Ende-zu-Ende-Verschlüsselungsschicht.md)). OSCI/EGVP bleibt als Fremd- und Altsystem hinter einem Konverter ([kontext.md](../../e2ee-at-org-boundary/components/kontext.md)). Rechtliche Einbettung (Laufzettel, Nachweise) ist dort etabliert, bei MLS entsteht sie auf Anwendungsebene [Annahme].
- **S/MIME/OpenPGP:** Nutzbar asynchron und mit mehreren Empfängern, aber nach ADR-0012 ohne die kryptografischen Eigenschaften von MLS (FS/PCS) und ohne Post-Quanten-Verfahren. Vorteil sind etablierte Zertifikate und Signaturen mit Rechtswirkung [Annahme, nicht im Repo untersucht]. Für Nachrichtenschutz mit FS passt MLS besser, für Dokumentensiegel könnten Signaturstandards auf Anwendungsebene ergänzend bleiben (siehe 3.6).

## 5. Gesamteinschätzung

### Stärken

- Standard der IETF mit asynchroner Gruppenschlüsselvereinbarung, FS und PCS (M1). Entspricht der Zielschicht von ZaPuK und der Krypto-Agilität (A10, A11).
- Passt zum V2-Modell: kleine Gruppen, Verteilung in der Organisation außerhalb des Protokolls, Vertretung und Sachbearbeiterwechsel ohne Gruppenänderung (3.2, 3.5).
- Ein DS mit klarer Rolle als Verzeichnis und Router, ohne Möglichkeit, den Gruppenschlüssel zu gewinnen (M2). Passt zu A1 für den Betreiber, sofern der AS getrennt ist.
- Mögliche Synergien (Interoperabilität, Prüfung, Bibliotheken) laut ADR-0012. Der Nutzen ist in ZaPuK als Ziel genannt, nicht belegt.

### Risiken

- AS-Betreiber als Vertrauensanker: Fällt AS und DS beim Betreiber zusammen, ist der Klartextausschluss nicht mehr kryptografisch garantiert (3.8).
- Key Backup und Recovery sind in MLS nicht vorgesehen und für Bürger:innen mit nur einem Gerät riskant (3.4, A9).
- Erstzustellung an Bürger:innen ohne KeyPackage (3.1) berührt Bekanntgabe und Fristen.
- Föderation in V2-B2: Standardisierung (MIMI) und Ordnung der Handshakes nicht belegt (3.10).
- Post-Quanten-Pflicht (A6) trifft MLS laut ADR-0012 ungelöst, aktueller Stand ist nicht geprüft [Annahme]. Eignung der MLS-Cipher-Suites nach TR-02102 ist nicht geprüft [Annahme].
- Reifegrad: In Neo nicht umgesetzt (Megolm), Plan der BWI/Famedly-Linie noch ohne Release ([Referenzen-Arminius.md](../Referenzen-Arminius.md), Zeile Ü2) [Indiz].
- Tendenzielle Zielkonflikte: Plausible Deniability (A11) und Beweiswert (A7).

### Offene Fragen

1. Wer betreibt den AS, wie wird er vom Betreiber des DS getrennt, und wie ist die Credential-Ausstellung an BundID und das Org-Konto gekoppelt? (3.8)
2. Wie bekommt eine Bürger:in Schlüsselmaterial, bevor die erste Behörden-Nachricht eintrifft, und was gilt für die Bekanntgabe in der Zwischenzeit? (3.1)
3. Welches Backup- und Recovery-Verfahren gilt bei MLS, und wie wird ein verlorenes Gerät gesperrt? (3.4)
4. Welche Metadaten sieht der DS, und werden Handshakes als `PrivateMessage` geführt? (3.9, A5)
5. Wie gehen Web-App-Nutzende mit Browser-Zustand, Löschung der Browserdaten und der Code-Auslieferung durch den Betreiber um? (3.11)
6. Wie werden Beweiswert und Plausible Deniability zusammengebracht? (3.6)
7. Sind die MLS-Cipher-Suites und das Post-Quanten-Vorgehen mit TR-02102 und der PQC-Leitlinie vereinbar ([pflichten.md](../../e2ee-at-org-boundary/pflichten.md#referenzen))?
8. Welche MLS-Bibliothek ist auditierbar, für Rust, Java (Fachverfahren) und WASM verfügbar und wartbar (A6: unabhängiges Krypto-Audit)?
9. Was liefert MIMI für eine Föderation der V2-B2, und ist es rechtzeitig stabil?

### Empfehlung für weitere Klärung

1. MLS als Zielschicht beibehalten (wie ZaPuK) und die Verschlüsselung im SDK so kapseln, dass Megolm (Neo) als Übergang und ein späterer Wechsel möglich sind. Nachrichtenformat und Adressierung nicht an ein Protokoll koppeln.
2. Vorab zwei Entwurfsfragen klären, bevor eine Bibliothek gewählt wird: AS-Betrieb und Trennung vom DS (Frage 1) und Erstzustellung ohne KeyPackage (Frage 2). Beide entscheiden über A1 und die Bekanntgabe.
3. Recovery-Konzept mit ZaPuK ADR-1147 abgleichen und als eigene Entscheidung für MLS fortschreiben (Frage 3).
4. Kleinen Machbarkeitstest planen: Bürger-Browser-Client und Org-Gateway, eine MLS-Gruppe je Vorgang, KeyPackage-Lebenszyklus, Wiedereintritt nach Zustandsverlust, Last mit vielen Gruppen im Gateway (3.2, 3.11).
5. Für V2-B2 MIMI-Entwürfe prüfen, bevor die Föderation auf MLS aufbaut. Solange das nicht belegt ist, V2-B1 als Grundlage (3.10).
6. Mit BSI klären: Zulässigkeit der MLS-Cipher-Suites, PQC-Plan, Audit der Bibliothek (Frage 7, 8).

## Hauptquellen

| Kürzel | Quelle | Stufe | Link |
|---|---|---|---|
| R9420 | RFC 9420, The Messaging Layer Security (MLS) Protocol, Juli 2023, Standards Track | 3 (Abstract, Framing, Credentials geprüft, nicht vollständig gelesen) | <https://www.rfc-editor.org/rfc/rfc9420> |
| R9750 | RFC 9750, The Messaging Layer Security (MLS) Architecture, informational | 3 (Abschnitte 3 bis 8 gezielt gelesen) | <https://www.rfc-editor.org/rfc/rfc9750> |
| MIMI | IETF-Arbeitsgruppe More Instant Messaging Interoperability, Charta | 3 für die Charta, Entwürfe nicht gelesen | <https://datatracker.ietf.org/wg/mimi/about/> |
| ADR-0012 | ZaPuK ADR-0012 Ende-zu-Ende-Verschlüsselungsschicht (v1.1.1) | 3 | [ADR-0012](../ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-0012-Ende-zu-Ende-Verschlüsselungsschicht.md) |
| ADR-1101 | ZaPuK ADR-1101 Mehrbenutzer-Kommunikation, Festlegung E2EE-Endpunkte | 3 | [ADR-1101](../ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1101-Mehrbenutzer-Kommunikation-Festlegung-E2EE-Endpunkte.md) |
| ADR-1147 | ZaPuK ADR-1147 Schlüsselwiederherstellung | 3 | [ADR-1147](../ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1147-Schluesselwiederherstellung.md) |
| ADR-1130 | ZaPuK ADR-1130 Malware-Prüfung | 3 | [ADR-1130](../ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1130-Malware-Prüfung.md) |
| ADR-1135 | ZaPuK ADR-1135 Veraktung und Aufbewahrung | 3 | [ADR-1135](../ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1135-Veraktung-und-Aufbewahrung.md) |
| ADR-1109 | ZaPuK ADR-1109 Raumtopologie Funktionspostfächer | 3 | [ADR-1109](../ZaPuK/quellen/zapuk-v1.1.1/Zielarchitektur/Architekturentscheidungen/ADR-1109-Raumtopologie-Funktionspostfaecher.md) |
| NEO-UMS | Neo: Umsetzung der ZaPuK-ADRs im Zeitverlauf (Megolm statt MLS, Web-Client mit WASM) | 3 (Git-Auswertung mit Stichproben) | [Neo-ADR-Umsetzung.md](../ZaPuK/Neo-ADR-Umsetzung.md) |
| ARM | Referenzen Arminius (MLS-Pläne der BWI, Segimer) | 2, Herstellerankündigung | [Referenzen-Arminius.md](../Referenzen-Arminius.md) |
| REPO | Anforderungen der d-box: README, Kontext, Container, Pflichten, Rationale | 3 (eigene Dokumente, Pflichten als Entwurf) | [README.md](../../e2ee-at-org-boundary/README.md), [kontext.md](../../e2ee-at-org-boundary/components/kontext.md), [container.md](../../e2ee-at-org-boundary/components/container.md), [pflichten.md](../../e2ee-at-org-boundary/pflichten.md), [empfehlung-v2-b1.md](../../e2ee-at-org-boundary/rationale/empfehlung-v2-b1.md), [bewertung-3x3-matrix.md](../../e2ee-at-org-boundary/rationale/bewertung-3x3-matrix.md) |
