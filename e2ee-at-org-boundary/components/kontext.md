# Kontext (C4 Ebene 1)

Verallgemeinerte Sicht auf Grundlage der [Komponentenübersicht](Komponentenuebersicht.md): die d-box als System, darum die Nutzergruppen, die infrastrukturnutzenden Systeme und die unterstützenden externen Systeme. Eingezeichnet ist, dass Sachbearbeiter:innen der Behörden Fachverfahren oder die d-box Web-App und Mitarbeiter:innen der Organisationen Organisationssoftware oder die d-box Web-App nutzen. Privatpersonen nutzen die d-box über die Web-App oder über weitere Clients wie die D-App oder Portale, in die der Postfach-Zugang eingebunden wird.

## Betriebsvariante 1: Zentraler Betrieb
Es gibt nur ein zentrales Backend. Alle Clients interagieren mit diesem zentralen Backend und alle angeschlossenen Parteien, inklusive aller angeschlossenen öffentlichen Stellen, sind mit diesem zentralen Backend-System verbunden.
Hinweis: Das Vorhandensein eines einzigen zentralen Backend-Systems sagt nichts über die Anzahl der tatsächlichen IT-Systeme aus, aus denen das zentrale Backend besteht (z.B. kann das Backend immer noch aus 12 einzelnen Servern bestehen, die in 3 verschiedenen Rechenzentren betrieben werden).
Exemplarisch sind zwei Behörden eingezeichnet: Behörde A nutzt die d-box direkt über die Web-App, Behörde B nutzt ein Fachverfahren, das mit dem zentralen Backend spricht.

```mermaid
C4Context
    title d-box: System Context

    Boundary(b_org, "Organisation", "Machtbereich") {
        Person(org, "Mitarbeiter:in", "Unternehmen, Vereine")
        System_Ext(orgsw, "Organisationssoftware", "z. B. ERP, Flottenverwaltung<br><br>🔐 Nutzt das d-box Client SDK <br>zur Verschlüsselung.")
    }

    Boundary(b_beh_a, "Behörde A", "Machtbereich") {
        Person(behoerde_a, "Sachbearbeiter:in", "auch Justiz")
    }
    Boundary(b_beh_b, "Behörde B", "Machtbereich") {
        Person(behoerde_b, "Sachbearbeiter:in", "auch Justiz")
        System_Ext(fach_b, "Fachverfahren", "🔐 Nutzt das d-box Client SDK <br>zur Verschlüsselung.")
    }

    Boundary(b_privat, " ", " ") {
        Person(person, "Privatperson")
        System_Ext(dapp, "Weitere Clients", "z. B. D-App, Bundesportal, Kommunalportal<br><br>🔐 Nutzt das d-box Client SDK <br>zur Verschlüsselung.")
    }

    System_Boundary(b_dbox, "d-box Service") {
        System(webapp, "d-box Web-App", "vom Betreiber ausgeliefert, läuft im Browser<br><br>🔐 Nutzt das d-box Client SDK <br>zur Verschlüsselung.")
        System(dbox, "d-box Backend", "API; vermittelt und speichert nur Chiffrat von strukturierten und unstrukturierten Daten")
    }

    Boundary(b_leer_1, " ", " ") {
        System(leer_1, " ")
    }

    Boundary(b_ext_1, " ", " ") {
        System_Ext(idp, "ID-Provider", "z. B. BundID, MUK, eID, EUDI-Wallet, EBW")
    }

    Boundary(b_ext_2, " ", " ") {
        System_Ext(dienste, "Externe Dienste", "z. B. Push, E-Mail")
    }

    Boundary(b_ext_3, " ", " ") {
        System_Ext(fremd, "Fremd- und Altsysteme", "z. B. EGVP, ZBP")
    }

    Rel(person, dapp, "nutzt")
    Rel(person, webapp, "nutzt")
    Rel(behoerde_a, webapp, "nutzt")
    Rel(org, orgsw, "nutzt")
    Rel(org, webapp, "nutzt")
    Rel(behoerde_b, fach_b, "nutzt")
    Rel(webapp, dbox, "nutzt")
    Rel(dapp, dbox, "nutzen")
    Rel(orgsw, dbox, "nutzt")
    Rel(fach_b, dbox, "nutzt")
    Rel(dbox, idp, "Authentisierung")
    Rel(dbox, dienste, "Quittung, Benachrichtigung")
    BiRel(dbox, fremd, "Konverter, Fassade")

    %% Farben: Privatpersonen und Organisationen grün, Verwaltung orange
    UpdateElementStyle(org, $bgColor="#1E6B3A", $borderColor="#124527", $fontColor="white")
    UpdateElementStyle(person, $bgColor="#1E6B3A", $borderColor="#124527", $fontColor="white")
    UpdateElementStyle(orgsw, $bgColor="#4E9A68", $borderColor="#2F7049", $fontColor="white")
    UpdateElementStyle(behoerde_a, $bgColor="#8A3F12", $borderColor="#5C290B", $fontColor="white")
    UpdateElementStyle(behoerde_b, $bgColor="#8A3F12", $borderColor="#5C290B", $fontColor="white")
    UpdateElementStyle(fach_b, $bgColor="#C9733A", $borderColor="#9C5326", $fontColor="white")

    %% unsichtbare Rahmen nur für die Anordnung
    UpdateElementStyle(b_privat, $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(b_ext_1, $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(b_ext_2, $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(b_ext_3, $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(b_leer_1, $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(leer_1, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateLayoutConfig($c4ShapeInRow="1", $c4BoundaryInRow="3")
```

### Vorteile
- **Geringerer Aufwand:**
    - Zentralisierung vermeidet Redundanzen im Einsatz von Ressourcen (Geld, Personal, Aufmerksamkeit) und Strukturen (Prozesse, Wissen, Methoden) in Entwicklung, Bereitstellung und Betrieb.
    - Komplexität im Betrieb und der Governance sinkt, zum Beispiel ist weniger Abstimmungsbedarf beim Rollout neuer Versionen notwendig. Wartbarkeit ist in einer zentralisierten Umgebung vergleichsweise hoch.
- **Geringere technische Komplexität:**
    - Erfodert keine Interoperabilität und sorgt damit für geringere technische Komplexität auf der Ebene der Backend-Systeme.
    - Reduktion der Anbindungskomplexität, d. h. die Reduzierung der Anzahl verschiedener APIs, mit denen Clients und Fachverfahren interagieren müssen.
- **Höhere Qualität:** Gewährleistet durch die hohe Kompetenzbündelung einfacher eine hohe Qualität des angebotenen Dienstes.

### Neutral
- **Konsolidierung:** Es muss eine große Zahl bestehender Lösungen konsolidiert und schließlich abgeschaltet werden (enorme einmalige Transformationskosten, aber auch große Kosteneinsparungen in der Zukunft).
- **Single Point of Failure:** Es entsteht ein Single Point of Failure hinsichtlich der Verfügbarkeit (dieses Risiko kann jedoch durch den Einsatz von Cloud-Technologien erheblich reduziert werden).
- **Nötige Rechtsänderung:** Dieser Ansatz macht aufgrund der in den jeweiligen Rechtsgrundlagen der Bestandssysteme definierten heterogenen Betriebsverantwortung (Postfach eines Nutzerkontos gemäß § 2 Abs. 7 S. 2 OZG, besonderes elektronisches Anwaltspostfach gemäß § 31a BRAO, ELSTER-Verfahren nach § 87a AO, etc.) eine Anpassung des bestehenden rechtlichen Rahmen erforderlich.
- **Trennung der Basiskomponenten:** Bündelung der Postfach- und Kommunikationsfunktionalitäten in einem Backend-System führt natürlicherweise eine Trennung zwischen Basiskomponenten für Kommunikation und Identifizierung herbei.

### Nachteile
- **Souveränitätsansprüche:** Teilnehmende müssen sich in diesem Ansatz vollständig auf das zentral bereitgestellte Backend-System verlassen und damit ein gewisses Maß an Souveränität über ihre eigene Infrastruktur aufgeben. Damit geht u.a. auch Möglichkeit verloren, die Umsetzung der Gewaltenteilung zwischen Exekutive und Legislative vollständig mit technischen Mitteln zu gewährleisten (mindestens kann beispielsweise immer die Verfügbarkeit beeinträchtigt werden).
- **Zentrale Metadaten:** Ggf. ist zentraler Zugriff auf die Verbindungsdaten aller Nutzenden bei einem Betreiber möglich, was die Vertraulichkeit der Kommunikationsbeziehungen insgesamt schwächt.
- **Deanonymisierung:** Durch die Möglichkeit der zeitlichen Korrelation der Verbindungsdaten in Verbindung mit dem Wissen über verwendete Konten ist eine effektive Umsetzung von Pseudonymisierung bzw. anonymer Nutzung unmöglich.


## Betriebsvariante 2: Föderierte d-box

Statt eines einzelnen Systems besteht die d-box hier aus mehreren föderierten d-box-Systemen. Die d-box Gemeinschaftsinstanz ist das Standard-Backend. Sie enthält die Web-App und wird von Organisationssoftware und Privatpersonen genutzt, von Privatpersonen direkt oder über weitere Clients wie die D-App. Behörden ohne eigene d-box schließen sich an die d-box Gemeinschaftsinstanz an (exemplarisch Behörde A und B): Behörde A nutzt deren Web-App direkt, Behörde B nutzt ein Fachverfahren, das mit der d-box Gemeinschaftsinstanz spricht. Behörden können alternativ ein eigenes d-box-Backend in ihrem Machtbereich betreiben (exemplarisch Behörde C und D): Ihr Fachverfahren spricht dann mit diesem. Die Systeme tauschen Nachrichten über die Föderation aus (Server-Server), damit mehrere Behörden am selben Vorgang beteiligt sein können, auch wenn sie unterschiedliche d-box-Systeme nutzen. Alle d-box-Systeme sind an ID-Provider, externe Dienste sowie Fremd- und Altsysteme angebunden. Mitarbeiter:innen der Organisationen können die Web-App der d-box Gemeinschaftsinstanz ebenfalls direkt nutzen. Alle Clients, auch die Fachverfahren von Behörde C und D, binden dasselbe d-box Client SDK ein.

```mermaid
C4Context
    title d-box: System Context, föderiert

    Boundary(b_org, "Organisation", "Machtbereich") {
        Person(org, "Mitarbeiter:in", "Unternehmen, Vereine")
        System_Ext(orgsw, "Organisationssoftware", "z. B. ERP, Flottenverwaltung<br><br>🔐 Nutzt das d-box Client SDK <br>zur Verschlüsselung.")
    }

    Boundary(b_beh_a, "Behörde A", "Machtbereich") {
        Person(behoerde_a, "Sachbearbeiter:in", "auch Justiz")
    }

    Boundary(b_beh_b, "Behörde B", "Machtbereich") {
        Person(behoerde_b, "Sachbearbeiter:in", "auch Justiz")
        System_Ext(fach_b, "Fachverfahren", "🔐 Nutzt das d-box Client SDK <br>zur Verschlüsselung.")
    }

    Boundary(b_beh_c, "Behörde C", "Machtbereich") {
        Person(behoerde_c, "Sachbearbeiter:in", "auch Justiz")
        System_Ext(fach_c, "Fachverfahren", "🔐 Nutzt das d-box Client SDK <br>zur Verschlüsselung.")
        System(dbox_c, "d-box Backend", "eigener Betrieb; API; vermittelt und speichert nur Chiffrat von strukturierten und unstrukturierten Daten")
    }

    Boundary(b_beh_d, "Behörde D", "Machtbereich") {
        Person(behoerde_d, "Sachbearbeiter:in", "auch Justiz")
        System_Ext(fach_d, "Fachverfahren", "🔐 Nutzt das d-box Client SDK <br>zur Verschlüsselung.")
        System(dbox_d, "d-box Backend", "eigener Betrieb; API; vermittelt und speichert nur Chiffrat von strukturierten und unstrukturierten Daten")
    }

    Boundary(b_privat, " ", " ") {
        Person(person, "Privatperson")
        System_Ext(dapp, "Weitere Clients", "z. B. D-App, Bundesportal, Kommunalportal<br><br>🔐 Nutzt das d-box Client SDK <br>zur Verschlüsselung.")
    }

    System_Boundary(b_dbox_std, "d-box Gemeinschaftsinstanz") {
        System(webapp, "d-box Web-App", "vom Betreiber ausgeliefert, läuft im Browser<br><br>🔐 Nutzt das d-box Client SDK <br>zur Verschlüsselung.")
        System(dbox_std, "d-box Backend", "API; vermittelt und speichert nur Chiffrat von strukturierten und unstrukturierten Daten")
    }

    Boundary(b_leer_1, " ", " ") {
        System(leer_1, " ")
    }

    Boundary(b_leer_2, " ", " ") {
        System(leer_2, " ")
    }

    Boundary(b_leer_3, " ", " ") {
        System(leer_3, " ")
    }

    Boundary(b_leer_4, " ", " ") {
        System(leer_4, " ")
    }

    Boundary(b_ext_1, " ", " ") {
        System_Ext(idp, "ID-Provider", "z. B. BundID, MUK, eID, EUDI-Wallet, EBW")
    }

    Boundary(b_ext_2, " ", " ") {
        System_Ext(dienste, "Externe Dienste", "z. B. Push, E-Mail")
    }

    Boundary(b_ext_3, " ", " ") {
        System_Ext(fremd, "Fremd- und Altsysteme", "z. B. EGVP, ZBP")
    }

    Rel(person, dapp, "nutzt")
    Rel(person, webapp, "nutzt")
    Rel(behoerde_a, webapp, "nutzt")
    Rel(org, orgsw, "nutzt")
    Rel(org, webapp, "nutzt")
    Rel(behoerde_b, fach_b, "nutzt")
    Rel(behoerde_c, fach_c, "nutzt")
    Rel(behoerde_d, fach_d, "nutzt")
    Rel(webapp, dbox_std, "nutzt")
    Rel(dapp, dbox_std, "nutzen")
    Rel(orgsw, dbox_std, "nutzt")
    Rel(fach_b, dbox_std, "nutzt")
    Rel(fach_c, dbox_c, "nutzt")
    Rel(fach_d, dbox_d, "nutzt")
    BiRel(dbox_std, dbox_c, "Föderation", "Server-Server")
    BiRel(dbox_std, dbox_d, "Föderation", "Server-Server")
    BiRel(dbox_c, dbox_d, "Föderation", "Server-Server")
    Rel(dbox_std, idp, "Authentisierung")
    Rel(dbox_std, dienste, "Quittung, Benachrichtigung")
    BiRel(dbox_std, fremd, "Konverter, Fassade")
    Rel(dbox_c, idp, "Authentisierung")
    Rel(dbox_c, dienste, "Quittung, Benachrichtigung")
    BiRel(dbox_c, fremd, "Konverter, Fassade")
    Rel(dbox_d, idp, "Authentisierung")
    Rel(dbox_d, dienste, "Quittung, Benachrichtigung")
    BiRel(dbox_d, fremd, "Konverter, Fassade")

    %% Farben: Privatpersonen und Organisationen grün, Verwaltung orange
    UpdateElementStyle(org, $bgColor="#1E6B3A", $borderColor="#124527", $fontColor="white")
    UpdateElementStyle(person, $bgColor="#1E6B3A", $borderColor="#124527", $fontColor="white")
    UpdateElementStyle(orgsw, $bgColor="#4E9A68", $borderColor="#2F7049", $fontColor="white")
    UpdateElementStyle(behoerde_a, $bgColor="#8A3F12", $borderColor="#5C290B", $fontColor="white")
    UpdateElementStyle(behoerde_b, $bgColor="#8A3F12", $borderColor="#5C290B", $fontColor="white")
    UpdateElementStyle(behoerde_c, $bgColor="#8A3F12", $borderColor="#5C290B", $fontColor="white")
    UpdateElementStyle(behoerde_d, $bgColor="#8A3F12", $borderColor="#5C290B", $fontColor="white")
    UpdateElementStyle(fach_b, $bgColor="#C9733A", $borderColor="#9C5326", $fontColor="white")
    UpdateElementStyle(fach_c, $bgColor="#C9733A", $borderColor="#9C5326", $fontColor="white")
    UpdateElementStyle(fach_d, $bgColor="#C9733A", $borderColor="#9C5326", $fontColor="white")

    %% unsichtbare Rahmen nur für die Anordnung
    UpdateElementStyle(b_privat, $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(b_leer_1, $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(leer_1, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(b_leer_2, $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(leer_2, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(b_leer_3, $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(leer_3, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(b_leer_4, $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(leer_4, $bgColor="transparent", $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(b_ext_1, $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(b_ext_2, $borderColor="transparent", $fontColor="transparent")
    UpdateElementStyle(b_ext_3, $borderColor="transparent", $fontColor="transparent")

    %% Beschriftungen der Pfeile versetzen, damit sie sich nicht überlappen
    UpdateRelStyle(dbox_std, dbox_c, $offsetX="-91", $offsetY="-18")
    UpdateRelStyle(dbox_std, dbox_d, $offsetX="-141", $offsetY="-8")
    UpdateRelStyle(dbox_c, dbox_d, $offsetX="-49", $offsetY="-8")
    UpdateRelStyle(dbox_std, idp, $offsetX="-45", $offsetY="0")
    UpdateRelStyle(dbox_std, dienste, $offsetX="-2", $offsetY="91")
    UpdateRelStyle(dbox_std, fremd, $offsetX="-70", $offsetY="24")
    UpdateRelStyle(dbox_c, idp, $offsetX="35", $offsetY="0")
    UpdateRelStyle(dbox_c, dienste, $offsetX="-8", $offsetY="-76")
    UpdateRelStyle(dbox_c, fremd, $offsetX="-54", $offsetY="219")
    UpdateRelStyle(dbox_d, idp, $offsetX="-183", $offsetY="202")
    UpdateRelStyle(dbox_d, dienste, $offsetX="36", $offsetY="-42")
    UpdateRelStyle(dbox_d, fremd, $offsetX="-20", $offsetY="17")
    UpdateLayoutConfig($c4ShapeInRow="1", $c4BoundaryInRow="5")
```


### Vorteile
- **Datenschutz und Privatsphäre:**
    - Verteilte Systeme ermöglichen eine Reduktion von zentral anfallenden Metadaten (Privacy-by-Design-Ansatz).
    - Zero-Trust-Eigenschaften können in dezentralen Systemen aufgrund der geringeren Kumulation von notwendigem Vertrauen an zentraler Stelle besser umgesetzt werden (Security-by-Design-Ansatz).
    - Ermöglicht eine vereinfachte einheitliche Realisierung spezifischer Datenschutzvorgaben (z.B. Löschfristen) für bestimmte Nutzendengruppen und eine klare Umsetzung von IT-Sicherheitsmechanismen (z.B. rollenspezifische Zugriffsberechtigungen auf einzelne IT-Systeme).
- **Souveränität, Unabhängigkeit und Zuständigkeit:**
    - Ermöglicht einen hohen Grad an Unabhängigkeit/Souveränität beteiligter Akteure einschließlich einer einfachen Umsetzung der Gewaltenteilung.
    - Ergibt eine klare organisatorische Trennung mit klaren Zuständigkeiten, zielgruppenspezifischen Systemen und Anbindungsprozessen pro Zielgruppe.
- **Flexibilität und Spezialanforderungen:**
    - Zentrales Backend-System verringert die Komplexität für Stakeholder ohne Wunsch nach eigenem Backend, während die Flexibilität für diejenigen erhalten bleibt, die stattdessen eigene Backend-Systeme betreiben möchten.
    - Behörden mit eigenem Backend können Spezialanforderungen selbst umsetzen, statt auf die zentrale Weiterentwicklung angewiesen zu sein.
    - Getrennte Backends erleichtern die Umsetzung gruppenspezifischer Besonderheiten für bspw. private Organisationen, öffentliche Stellen und Organisationen der Justiz.
- **Inheränte Verfügbarkeit:** In verteilten Systemen entfällt der Single Point of Failure eines zentralen Systems.
- **Interoperabilität:** Die inhärent erweiterbare Architektur erleichtert eine Integration weiterer Stakeholdergruppen und potenziell die Interoperabilität mit EU-Systemen.

#### Aufteilung nach Teilnehmenden-Gruppen
Wenn man – statt eines zentralen Postfach-Backends – das Backend für Privatpersonen separat von Backends für Organisationen (private Organisationen, öffentliche Stellen, Organisationen der Justiz) betreibt, liegen die Verbindungsdaten der Kommunikation von Privatpersonen mit öffentlichen Stellen nicht bei einem einzelnen Betreiber vor. Eine Kompromittierung eines Betreibers betrifft nur seine Teilnehmendengruppen, was einen besseren Schutz ermöglicht.

### Neutral
- **Rechtskonformität:** Vergleichsweise gut mit dem bestehenden rechtlichen Rahmen vereinbar ist, da bestehende Infrastrukturen beibehalten und deren Backend-Systeme interoperabel in den Kommunikationsverbund integriert werden können.
- **Transformation:** Bestehende Infrastrukturen können zwar weiterbestehen, müssen aber (teilweise stark) angepasst werden, um eine übergreifende Interoperabilität zu ermöglichen (mittlere/hohe Transformationskosten, große Kosteneinsparungen in der Zukunft).
- **Einheitlicher Zugang**: Der einheitliche Zugang bleibt durch die Föderation der Backends und den zentralen Postfach-Zugang erhalten.

### Nachteile
- **Mehr Aufwand:**
    - Verteilte Systeme erhöhen im Allgemeinen die Komplexität und damit die Entwicklungs- und Bereitstellungs- und Betriebskosten.
    - Durch die Aufteilung können redundante und abweichende Governance-Strukturen entstehen, welche zu Mehraufwänden und erhöhtem Ressourceneinsatz (insb. Abstimmungsaufwände, Betriebskosten und Weiterentwicklungsaufwände) führen.
    - Die Kompetenz für das System muss bei mehreren Betreibern aufgebaut werden.
    - Verfügbarkeitsanforderungen müssen in verteilten Systemen dezentral umgesetzt werden. Weil mehr Akteure involviert sind, kann deren dezentrale Realisierung in Summe einen höheren Aufwand bedeuten.
- **Höhere technische Komplexität:**
    - Erfodert Interoperabilität der Backend-Systeme und bringt daher eine inhärent höhere technische Komplexität mit sich.
    - Je nach Umsetzung müssen sich auch Clients oder Fachverfahren mit mehreren Backends verbinden.
- **Höheres Sicherheitsrisiko**: Sicherheitsgarantien (insb. hinsichtlich der Betriebssicherheit) sind in verteilten Systemen tendenziell schwieriger durchzusetzen, u.a. auch deshalb, weil mehr Akteure und technische Systeme involviert sind. Der Einsatz von Technologien wie einer Ende-zu-Ende-Verschlüsselung kann dem entgegenwirken, Risiken im Betrieb jedoch nicht vollständig abschwächen.


## Abwägungen zu hybridem, dezentralem Betrieb (mit Dritt-Backends)
Gemeint ist hier das hybride Modell aus ZaPuK (ADR-0002, Option 3; Dritt-Backends nach ADR-0004, inzwischen eingeschränkt auf Organisationen mit Anschlussvertrag, ADR-1103 und ADR-1145): Betriebsvariante 1 oder 2, wobei zusätzlich auch nicht-staatliche Dritte (z. B. private Organisationen) nach Registrierung eigene Backends betreiben dürfen. Über die Vor- und Nachteile von Betriebsvariante 2 hinaus sind die folgenden Aspekte relevant.

### Vorteile
- **Metadaten privater Organisationen:** Die Verbindungsdaten privater Organisationen mit eigenem Backend liegen nicht gebündelt bei einem staatlichen Betreiber, sondern im eigenen Machtbereich und jeweils nur bei der beteiligten Behörde.

### Nachteile
- **Keine oder aufwändige Aufsicht über private Betreiber:** Entweder unterliegen private Backends keiner behördlichen Aufsicht, dann muss die Architektur von maximal bösartigen Backends ausgehen und die Sicherheit hängt am Engagement der Betreiber. Oder sie werden zugelassen und laufend geprüft, das bindet beträchtliche Ressourcen und verlangsamt den Anschluss.
- **Unsichere Zustellnachweise:** Eine ordnungsgemäße Quittierung durch privat betriebene Backends kann nicht vorausgesetzt werden; und ihre Quittungen erreichen nicht die Beweiskraft öffentlicher Dokumente (§ 371a Abs. 3 ZPO).
- **Aufwändige Steuerung:** Private Betreiber lassen sich nur über bspw. Anschlussvertrag, Kontrollen, Haftung und Ausschluss aus der Föderation steuern. Statt der Verwaltungs-PKI braucht der Verbund eine eigene Zertifizierungsstelle.

## Nicht eingezeichnet
Aus Gründen der Übersichtlichkeit – oder weil ihre Rolle noch nicht geklärt ist – sind folgende Teile nicht eingezeichnet:

- Weitere möglicherweise relevante, externe Systeme aus der Komponentenübersicht:
  - PKI: Zertifikate für die Systeme der Organisationen und die APIs der Postfach-Backends.
  - Siegeldienst: qualifiziertes elektronisches Siegeln von Dokumenten vor dem Versand.
  - Wallet-Adapter/ZID: Ausstellung von Nachweisen in die EUDI-Wallet.
  - Malware-Scanner: prüft empfangene Nachrichten im Machtbereich des E2EE-Endpunkts, also bei der empfangenden Organisation.
  - FöPD: Autorisierung von System-zu-System-Zugriffen. Ob sie der Autorisierungsinfrastruktur (AP-API) des IT-PLR entspricht, ist zu klären.
- Systeme der Verwaltungsprozesse ohne direkte Beziehung zur d-box: Online-Dienste und Serviceportale für die Antragstellung, NOOTS (Datenabruf) und die zentrale Bezahlinfrastruktur des D-Stack. Sie werden von den Fachverfahren genutzt. Die Bezahlinfrastruktur wäre nur einzuzeichnen, wenn Zahlungsaufforderungen über die d-box zugestellt werden.
- Standards und Austauschformate, z. B. XÖV für die fachlichen Inhalte der Nachrichten zwischen Fachverfahren, Organisationssoftware und Clients: Sie sind keine Systeme, sondern Vorgaben an die Schnittstellen und Nachrichten der d-box.
- Rechtliche und regulatorische Vorgaben, z. B. eIDAS, NIS2 (BSIG), IT-Grundschutz und ISO 27001: Sie sind keine Systeme und stehen in den [Pflichten](../pflichten.md).

## Offene Punkte
- Verschlüsselung: Nachrichten und Anhänge werden im Client (SDK) Ende-zu-Ende-verschlüsselt, das Backend speichert nur Chiffrat. Offen ist, welche Metadaten (Kommunikationsbeziehungen, Adressen, Profileinträge) unverschlüsselt bleiben.
- Konverter und Ende-zu-Ende-Verschlüsselung: Die d-box-Backends haben nur Chiffrat. Ein Konverter zu Fremd- und Altsystemen (z. B. EGVP, ZBP) braucht aber Klartext, um Nachrichten in deren Format und Verschlüsselung zu übertragen. Offen ist, wo der Konverter läuft, wer ihn betreibt und ob er damit selbst zum Endpunkt der Ende-zu-Ende-Verschlüsselung wird (Umverschlüsselung).
- Adressierung: noch nicht entschieden. Mit pseudonymer Adresse je Bereich und föderiertem Adressregister (ZaPuK ADR-1105, ADR-1111) liegen Adressregister und Zuordnungsdienst innerhalb der d-box. Mit einem zentralen Verzeichnis mit Kennung, z. B. dem Melderegister, käme ein externes System hinzu.
- FIT-Connect: Online-Dienste können Anträge über FIT-Connect an Fachverfahren übermitteln, Bescheid und weitere Kommunikation laufen über die d-box (Rückkanal ins Postfach). Die d-box baut möglicherweise auf FIT-Connect-SDK und -SSP auf. Offen ist, wie ein über FIT-Connect eingegangener Antrag mit der Kommunikation in der d-box verknüpft wird, ob und wie sich ein Rückkanal von FIT-Connect davon abgrenzt und ob FIT-Connect als Nachbarsystem der Fachverfahren eingezeichnet werden soll. Offen ist auch, ob sich FIT-Connect und die d-box langfristig Transportinfrastruktur teilen.
- Self-Service-Portal: Behörden und Organisationen brauchen ein Self-Service-Portal (SSP), z. B. für die Erzeugung und Verwaltung von Schlüsseln und die Verwaltung von Nutzer:innen und Berechtigungen. Offen ist, ob es Teil der d-box ist oder ein externes System, wie es mit den ID-Providern zusammenspielt (Anmeldung, Zuordnung von Nutzer:innen zu Organisationen) und wie es sich zum SSP von FIT-Connect verhält (Nachnutzung, Integration oder Abgrenzung).
