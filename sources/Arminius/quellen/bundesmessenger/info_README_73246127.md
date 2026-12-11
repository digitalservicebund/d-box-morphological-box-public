<!-- markdownlint-disable -->
<div align="center">
  <img src="images/bum_next.png" alt="BundesMessenger X logo" width="258" height="258">
</div>

<div align="center">
  <h2 align="center">BundesMessenger</h2>
</div>
<div align="center">
  Souveränität und Sicherheit und Freiheit
</div>
<!-- markdownlint-enable -->
<!-- markdownlint-disable MD026 MD036 -->

# BundesMessenger

## 🎃  *Herbst Edition – November 2026* 🎃 🍁

---

## Hey Community!

**🎃 Wir sind wieder da, pünktlich zur Kürbissaison, mit einem Rückblick auf (jetzt schon) elf Monate.** 🥶 Sorry für die Funkstille. Es war und ist viel los, und deshalb gibt es auch viel zu erzählen - also lets go:

- Unsere neue **BundesMessengerX** ist in vielen Organisationen im Einsatz
- **Arminius**, unser eigener Matrix-Homeserver, ist veröffentlicht.
- **Segimer,** wird bei MLS einen großen Meilenstein definieren. Unser Motto: *MLS made easy und für jeden*.

Alles Weitere lest ihr unten. Ganz am Ende wartet auch ein „Tschüss“.

## Eins: 📱 Der BundesMessengerX kommt, die alten Apps gehen

**Erinnert ihr euch an die Golden Edition?** 🍬 Damals haben wir euch die neue Generation der mobilen App vorgestellt. Inzwischen ist sie in vielen Organisationen angekommen, und ein Feedback bringt es auf den Punkt: Wer einmal umgestiegen ist, will nicht mehr zurück. Ein bisschen wie Urlaub. 🏝️

> **🪦 Die Legacy-App wird Ende Januar 2027 abgeschaltet.** Danach ist sie nicht mehr nutzbar. Bitte plant den Umstieg auf den BundesMessengerX rechtzeitig ein. 📅
> 

**Was heißt das für euch?**

- **Nutzerhäuser & Admins** 🏢 – Plant den Rollout in eurer Organisation jetzt, nicht erst, wenn der Termin vor der Tür steht.
- **Nutzer:innen** 📱 – Installiert den BundesMessengerX aus dem App Store oder Play Store. Beide Apps nutzen dasselbe Backend, eure Inhalte bleiben erhalten.
- **Fehlende Features** 🔍 – Schaut in die Feature-Übersicht. Vermisst ihr etwas, sagt es uns **jetzt** und nicht erst im Januar. 🫵

---

## Zwei: 🦀 Arminius, unser Matrix-Homeserver

**2022 mussten wir uns entscheiden: Mit welcher Sprache bauen wir die Zukunft unseres Messengers?** Das Matrix Rust SDK und OpenMLS sind beide in Rust geschrieben. Und ein Dev-Team kann nicht beliebig viele Sprachen gleichzeitig sprechen. Die Wahl fiel auf Rust 🦀, und mit Arminius ist die Krabbe endgültig Teil des Teams geworden.

![Arminius Krabbe](./images/arminius-krabbe.gif)

Die Sprache war aber nur der Anfang. Die eigentliche Frage lautete: Was macht einen Homeserver souverän? 

Drei Säulen waren uns wichtig:

- **Sicherheit** – Memory Safety und robuste Laufzeitumgebung.
- **Betrieb** – Cloud-native, mit Nix gebaute Distroless-Images und Observability von Anfang an.
- **Architektur** – Modular und horizontal skalierbar, damit der Server mit euren Anforderungen wächst und nicht umgekehrt.

![Arminius Logo](./images/arminius.svg)

*Arminius steht unter Apache 2.0. Schaut ins Repo und gebt uns Feedback. Wir haben massig coole Sticker: kurze PN an uns, und ab geht die Post.*

![Sticker](./images/sticker.png)



GitLab:  arminius.bundesmessenger.dev

---

## Drei: 🎥 Huddle, spontane Videomeetings

Realtime Communication ist eine Diva 💅, das haben wir hier schon öfter gesagt. Gerade deshalb soll Huddle vom ersten Tag an ausgezeichnet funktionieren und für unsere Nutzenden einen echten Mehrwert bieten - darum verändert sich hier noch einiges, weil es noch nicht gut genug ist. 

Unser Fahrplan sieht aktuell so aus:

1. Dogfood im Team. Dabei ist uns zum Glück einiges aufgefallen, von der App über die Firewall bis „keine Ahnung, woher das kommt“. (aktiv ✅)
2. Dogfood in der Community (aktiv ✅)
3. Test in der BWI (Phase 1 ✅) 
    - Fixes, Testing, Bugs, Fixes, (eat, sleep, nerd 🤓, repeat 🔁)
4. Stufenweiser Rollout bei unserem Primärkunden (⏸️) 

Bei Performance und Monitoring braucht es noch Feinschliff und auch bei den Matrix MSCs und Apps ist noch was in Bewegung. Unterwegs ist einiges Schönes entstanden, zum Beispiel ein User-Status, der sich automatisch aktualisiert, sobald ihr in einem Huddle seid oder auch ein Audio-Modus und viele kleine Verbesserungen kommen noch. 

Los geht es wie geplant im Web-Client, die mobilen Apps folgen 2027. Und damit fängt das, was wir vorhaben, erst richtig an.

☎️ Uns wurde die Frage gestellt, ob man mit dem BuM auch Telefonnummern anrufen kann. Sollte man das können? Was denkt ihr? Schreibt es uns im Community-Raum.

---

## Vier: 🇫🇷+🇩🇪 Ein Adressbuch über Grenzen hinweg

**Das Problem:** 🤔 Die Usersuche in Matrix-basierten Messengern funktioniert nur **lokal**. Ihr findet also nur die Leute, die euer eigener Server schon mal gesehen hat. Alle anderen müsst ihr vorher kennen, wie bei E-Mail: ohne Adresse kein Kontakt. 👻 Für eine Verwaltung, die über Behörden- und Landesgrenzen hinweg zusammenarbeitet, ist das so praktisch wie ein Telefonbuch, in dem nur die eigene Straße steht. 📖 Und wer niemanden findet, chattet auch mit niemandem.

**Unser Vorschlag:** 🚀 Zusammen mit der französischen DINUM haben wir MSC4258 erarbeitet, einen Vorschlag für **föderierte Usersuche**. Dabei haben wir mehrere Wege gegeneinander abgewogen, mit Blick auf **Datenschutz**, **Performance** und **Komplexität**. 🔐

**Das Besondere:** Zwei Teams aus dem öffentlichen Sektor zweier Länder arbeiten gemeinsam an einem offenen Standard. Public Money, Public Code, nur eben grenzübergreifend. 🇩🇪🇫🇷💌 Den Talk dazu findet ihr weiter unten bei der Matrix Conference.

*Gemeinsam sucht es sich besser, und gefunden wird, was gefunden werden soll.* ✨

---

## Fünf: 🖥️ Segimer und ein Desktop-Client “Bumc” [ˈbʊm.siː]

Neben den mobilen Apps bauen wir einen **Desktop-Client auch für die Nutzung unter VS-NfD**. Sein Fundament: **Segimer**, unser SDK mit MLS. 🧱 Der Client kombiniert Segimer mit dem Matrix Rust SDK und spricht damit beide Sprachen: **Olm/Megolm**, die bewährte Matrix-Verschlüsselung, und **MLS** (Messaging Layer Security, RFC 9420), den IETF-Standard für Ende-zu-Ende-verschlüsselte Gruppen.

**Warum beides?** 💡 – Eure bestehenden Matrix-Räume laufen weiter, und MLS ist zusätzlich mit an Bord. Kein Big Bang, sondern ein sanfter Übergang. Genau das meinen wir mit *MLS made easy und für jeden*.

![Segimer Architektur](./images/segimer-architektur.png)

*Ein MLS-Kern für jeden Client. Darunter läuft Arminius oder jeder andere Matrix-Homeserver.*

![Bumc](./images/bumc-dark-light.gif)

*Das beste Feature schon jetzt der “Dark und Light Mode”. Ja, beides. Wir sind ja nicht im Jahr 2005.* 🌗

![Bumc Architektur](./images/bumc-architektur.png)

*Der gesamte Zustand und die komplette Krypto laufen in Rust. Die UI rendert nur.*

**Ehrlich gesagt:** Wir sind noch früh dran. Was ihr seht, ist ein Entwicklungsstand und kein fertiges Produkt. Mehr in den Updates auf unseren Kanälen. Bleibt dran und gespannt!

---

## Sechs: 🧪 E2EE-Testing: Hier hat es ordentlich gespukt 👻

Hand aufs Herz 🫶: „Unable to decrypt“ war bei uns ein Running Gag, über den niemand lachen konnte. 🃏 Darum haben wir beim **E2EE-Testing** richtig Gas gegeben:

- **Deutlich bessere Testabdeckung** 📈 – Viel mehr Szenarien laufen jetzt automatisiert, nicht erst, wenn es bei euch knallt. 💥
- **Komplett neue Test-Suite** 🛠️ – auf Basis von WebdriverIO (WDIO). Und die ist richtig wow 🌈 und bald auch OSS.

Für eure Sticker-Sammlung:

![UTD](./images/utd.svg)

Verschlüsselung ist nur dann ein Vorteil, wenn sie **zuverlässig** funktioniert. Je mehr Szenarien wir automatisiert durchspielen, desto früher finden wir Fehler. 

---

## Sieben: 🌐 Community & Matrix Conference

Wir waren mit **vier Talks** auf der **Matrix Conference**. 🎉 Viermal Bühne, viermal Lampenfieber, viermal „hoffentlich funktionieren die Slides“. 😅

- A common journey to user federated search – Mathieu und Kai
- When to change the locks in your Matrix – Björn, Timm, David
- Why is there Rust in our Matrix? – Björn, Nico, David
- Matrix and MLS: the next step of the evolution – Niklas, Timm, David

Lust auf die Folien? Die gibt es hier.

---

## Acht: 🔮 Sichtbarkeit & Blick in die Zukunft

### 📣 Wir zeigen, was wir tun

Auf unserer **Website** ist seit eurem letzten Besuch einiges passiert. Schaut euch die Landkarte an: Wer ist schon alles dabei? Unser **LinkedIn-Auftritt** ist ein Jahr alt und hat mehr als 2.000 Follower:innen. Wir zeigen unsere Arbeit nicht aus Eitelkeit, sondern damit mehr Organisationen wissen: Es gibt eine sichere, souveräne Alternative. Wenn ihr uns noch nicht folgt: Dann aber jetzt. 👀

### 🔭 Wann gibt’s mal wieder Code? 🍟 🌮

Der aktuellste Code steht unter **Apache 2.0** und liegt auf GitLab:

- **Arminius** 🦀 – Rust-Homeserver. **Verfügbar** ✅
- **Segimer** 🔐 – SDK und Services, mehr MLS zum Anfassen und Ausprobieren. **Januar 2027**
- **BuM.C** 🖥️ – der neue Desktop-Client. **Januar 2027**
- …

### 🖼️ Big Picture

BundesMessengerX, Arminius, Segimer und vieles mehr: Das sind keine Einzelprojekte, sondern Bausteine **einer eigenen** Plattform mit der wir noch einiges vor haben. Wer mitbauen oder darauf aufsetzen will: Die Tür steht offen, wir freuen uns. Gemeinsam können wir etwas Großes bauen! 🏗️🪨 Werde ein Teil davon.

### Neun: 👋 Tschüss, README auf OpenCoDE

Inzwischen gibt es mehr Kanäle, über die ihr verfolgen könnt, was wir treiben: unsere Website, unsere Socials, den Community-Raum. 

Das heißt auch: **Dies ist unser letztes Update als README hier im Repo. Danke an alle, die es gelesen haben - bis bald.**

---

## Jetzt seid ihr an der Reihe 🫵

**Eure Meinung zählt.** 🎃 Open Source lebt von der Community, also von euch:

- **Matrix-Raum** 💬 – Diskutiert mit im BuM-Community-Raum.
- **Issues** 🐛 – Bugs und Feature-Wünsche gehören in die Issues der jeweiligen OpenCoDE und GitLab Projekte
- **Feedback zum BundesMessengerX** 📱 – Sagt uns, was fehlt, was nervt und was gut läuft. Bewertungen im App Store und Play Store ⭐⭐⭐⭐⭐ freuen uns auch.
- **Mail** ✉️ – bundesmessenger@bwi.de

**Hier findet ihr uns:**

- 🌐 **bundesmessenger.de** – Unsere Website
- 💼 **LinkedIn** und Mastodon– News zum BundesMessenger und aus dem Team
- 📚 **Learning-Portale** – für User und Admins

💪 – Ihr habt bis hierhin gelesen **WOW!** vielleicht Lust, mit uns zu arbeiten? **Wir suchen Verstärkung** - Dann schaut in unsere offenen Stellen und meldet euch. 👀

---

*Made with ❤️ and ☕ by the BundesMessenger Team*

## 🎃 *Ende der Herbst Edition* 🎃

Der BundesMessenger ist ein sicherer Messenger (Kommunikationslösung) für die
öffentliche Verwaltung (ÖV). Der Unterschied zu anderen Messengern ist, dass die
Kontrolle der Daten in Deiner Hand bleibt und nicht in der öffentlichen Cloud
abgelegt, gesichert und verarbeitet wird.

**Einfach 100% digital souverän**.

Der BundesMessenger ist der Messenger, der auf die Bedürfnisse der ÖV angepasst
und optimiert ist und stetig für diesen Einsatz weiterentwickelt wird. Von und
für die Behörden in Deutschland.

Das Ziel ist eine moderne & sichere Zusammenarbeitsplattform auf Open Source
Basis für Deutschland zu schaffen, die sich den Bedürfnissen und Vorgaben der
Deutschen Verwaltung anpasst.

Kann das funktionieren?

> Der BwMessenger der Bundeswehr hat bewiesen, dass das funktionieren kann.
> Hinter dem BundesMessenger stecken die gleichen Köpfe wie hinter dem
> BwMessenger. Er hat die gleiche DNA wie der BwMessenger.

powered by [BWI GmbH](https://bwi.de)

## Inhaltsverzeichnis

- [Projektübersicht](#projekt%C3%BCbersicht)
  - [Über](#%C3%BCber)
  - [Ziele](#ziele)
  - [Die Idee der Zusammenarbeit heißt Föderation](#die-idee-der-zusammenarbeit-hei%C3%9Ft-f%C3%B6deration)
  - [Ihr wollt einen eigenen Messenger?](#ihr-wollt-einen-eigenen-messenger)
  - [Apps](#apps)
  - [Backend](#backend)
  - [AGPLv3](#agplv3)
- [Guidelines](#guidelines)
- [Mitarbeit](#mitarbeit)
- [Dokumentation](#dokumentation)
  <!-- markdownlint-disable-next-line MD051 -->
- [Features & Vorteile](#features-vorteile)
- [FAQ](#faq)
- [Support](#support)
  <!-- markdownlint-disable-next-line MD051 -->
- [Bugs & Feature Requests](#bugs-feature-requests)
- [Rechtliches](#rechtliches)
  - [Copyright](#copyright)

# Projektübersicht

## Über

Die Grundlage für dieses Projekt ist der BwMessenger der Bundeswehr. Dieser
wurde von der BWI für die Bundeswehr im Jahr 2018 ins Leben gerufen. Die
Grundlage hierfür ist das [Matrix Protokoll](https://spec.matrix.org/latest/)
und die _element_ Clients sowie die Referenzimplementierungen für den
Applikationsserver und Push Gateway.

Auf dieser Grundlage hat die BWI für die Bundeswehr einen angepassten und
skalierbaren Messenger entwickelt, der den IT Sicherheitsvorgaben der Bundeswehr
entspricht.

## Ziele

- sicherer und offener Standard für alle
- einheitliche Lösung für alle
- übergreifende Kommunikation für alle
- einfacher Einstieg für alle
- schnelle Verfügbarkeit und Verbreitung

Das Ziel ist es einen sicheren Kommunikationsverbund für Deutschland zu
implementieren, der auf dem Open Source Standard Matrix aufbaut und für die
Verbindung der Systeme sog. Föderationen nutzt. Die App verweist anhand von
deinem Benutzernamen auf das dazugehörige Backend.

Im Rahmen des Projektes werden mehrere Komponenten entwickelt:

- Core - Alle Server Module für den BundesMessenger
- Apps - Apps für den Zugriff von mobilen Endgeräten und aus dem Browser
- AddOns, u.a.:
  - Admin Portal - für die einfache Verwaltung und Anpassungen

Die Pflege der Apps übernehmen wir. So kannst Du bequem, die App einfach aus dem
App Store herunterladen und musst Dich nicht mit dem Bereitstellungsprozess,
Programmierung, Pflege, Updates von Apps beschäftigen und kannst Dich aufs
chatten konzentrieren.

## Die Idee der Zusammenarbeit heißt Föderation

<!-- markdownlint-disable -->
<div align="center">
  <img src="images/matrix-infrastruktur.svg" alt="Überblick über Föderation" width="755" height="360">
</div>
<!-- markdownlint-enable -->

Wenn es soweit ist, hierzu viel mehr. Dieses wird ebenfalls ein AddOn werden,
welches hier zur Verfügung gestellt wird.

## Ihr wollt einen eigenen Messenger?

Für den Austausch zum BundesMessenger haben wir einen
[Matrix Raum](https://matrix.to/#/#opencodebum:matrix.org) erstellt.

<!-- markdownlint-disable -->
<div align="center">
  <img src="images/qr_matrix_room.png" alt="QR Code Matrix">
</div>
<!-- markdownlint-enable -->

Kein Matrix Client zur Hand, dann auch gerne über unser
[Email Postfach](mailto:bundesmessenger@bwi.de).

Wir freuen uns auf den Austausch.

## Apps

Die Apps sind in den Stores von Apple und Google verfügbar. Den Quellcode zu den
Apps findest Du unter
[BundesMessenger Clients](https://gitlab.opencode.de/bwi/bundesmessenger/clients).

<!-- markdownlint-disable -->
<div align="center">
  <a href=https://play.google.com/store/apps/details?id=de.bwi.messenger.x>
  <img alt="Download Google Play Store" src="https://gitlab.opencode.de/bwi/bundesmessenger/clients/bundesmessenger-android/-/raw/master/resources/img/google-play-badge.png" width=160>
  </a>
</div>

<div align="center">
  <a href=https://apps.apple.com/de/app/bundesmessengerx/id6738500048>
  <img alt="Download Apple App Store" src="images/appstore_apple.svg" width=160>
  </a>
</div>
<!-- markdownlint-enable -->

**Die Nutzung des eigenen Backends mit den Apps aus den Stores setzt die
Freischaltung Deiner Domain in den Apps voraus. Du kannst Deine Freischaltung
[hier anfragen](https://messenger.bwi.de/ich-will-bum).**

Es gibt einen Demonstrator für alle diejenigen aus der öffentlichen Verwaltung,
die nicht die Möglichkeit haben ein eigenes Backend zur Erprobung aufzubauen.
Bitte richtet eure Anfrage dazu über die
[Produkt Webseite](https://messenger.bwi.de/ich-will-bum) an uns. Wir freuen uns
Dir den BundesMessenger zeigen zu können.

## Backend

Alle Bestandteile des Backends für den eigenen Betrieb findest Du unter
[BundesMessenger Backend](https://gitlab.opencode.de/bwi/bundesmessenger/backend).
Die BWI stellt Dir keine Instanz zur Verfügung. Der Betrieb Deiner Instanz muss
durch Dich oder einen Dienstleister erbracht werden.

Du benötigst auf jeden Fall einen Kubernetes Cluster (K8S) und Helm um das
BundesMessenger zu betreiben. Wenn Du keins hast, fang jetzt an!

BundesMessenger ist eine Gesamtlösung. Es ist nicht beabsichtigt ein beliebiges
Matrix Backend für den Betrieb mit den BundesMessenger Apps zu verwenden.

- On Premise
- IaaS
- SaaS

Basis für das SaaS Angebot werden die Releases auf OpenCoDE sein.

### AGPLv3

AGPLv3 ist weder für BundesMessenger noch für euch ein Problem. Es ändert sich
nichts für die Nutzung der bereitgestellten Gesamtlösung.

AGPLv3 ist genauso wie Apache 2.0 eine Open Source Lizenz und daher weiterhin
kostenfrei für uns alle nutzbar. Alle Firmen, die euch was anderes erzählen
haben es offensichtlich noch nicht verstanden. 😽

Wenn ihr den BundesMessenger so verwendet, wie wir ihn hier zur Verfügung
stellen, kann der Fall für euch nicht eintreten.

Alle Details zu AGPLv3 findet ihr
[hier](https://www.tldrlegal.com/license/gnu-affero-general-public-license-v3-agpl-3-0)

# Features & Vorteile

Es gibt eine [Aufstellung der Funktionen](features.md). Daneben gibt es eine
[Übersicht](warum-bum.md) der Vorteile des BundesMessengers.

# Guidelines

BundesMessenger ist eine Gesamtlösung und wird als ein Produkt auf seine
Funktionalitäten und Fehler getestet. Nur so ist ein zuverlässiger und
zukünftiger Betrieb möglich.

Es sind folgende Core Module einzusetzen:

- Mobile Apps aus den Stores:
  - Android
  - iOS
- Backend:
  - Synapse
  - Sygnal
  - Redis
  - Matrix-Content-Scanner
  - BundesMessenger Web Client

Ausgangsbasis für die Installation des Backends ist immer das
[BundesMessenger Helm Chart](https://gitlab.opencode.de/bwi/bundesmessenger/backend/helm-chart)
und die zugehörigen BWI Container Images aus OpenCoDE. Ein Deployment muss in
einem DVS konformen Kubernetes Cluster erfolgen.

Folgende Services müssen außerhalb des BundesMessenger Namespaces bereitgestellt
werden:

- Datenbank
- Identity & Access Management
- Monitoring & Logging
- Externe Services, die über REST APIs angebunden werden z.B. Bots

Zur Verdeutlichung hier die Abbildung:

<!-- markdownlint-disable -->
<div align="center">
  <img src="images/bum_core_scope.png" alt="BundesMessenger Core Scope" width="600">
</div>
<!-- markdownlint-enable -->

Wir haben immer Interesse daran die Gesamtlösung oder einzelne Module zu
verbessern. Dafür benötigen wir euer Feedback.

Wenn Ihr eine Erweiterung habt, die auch für andere interessant sein könnte,
[kontaktiert uns](#bugs--feature-requests). Wenn Ihr Fehler oder Verbesserung
findet, [kontaktiert uns auch](#bugs--feature-requests).

Die Vision ist es auf Basis von Matrix Federations ein sicheres Netzwerk
(GovNet) zwischen den einzelnen BundesMessenger Nutzerhäusern zu etablieren. In
diesem sind **Sicherheit** und **Vertrauen** oberste Maxime.

Der Betrieb kann auch durch einen Dienstleister erbracht werden und muss nicht
durch Nutzerhaus sichergestellt werden. Dieser muss die genannten Anforderungen
erfüllen. Der [Antrag](https://messenger.bwi.de/ich-will-bum) zur Nutzung der
App kann **ausschließlich** durch das Nutzerhaus aus der öffentlichen Verwaltung
gestellt werden.

# Mitarbeit

Für die aktive Beteiligung müssen noch Grundlagen in der Zusammenarbeit
geschaffen werden. Wir befinden dazu gerade aktiv im Austausch und halten euch
hier auf dem laufenden. Ihr seid eingeladen dem Austausch im
[o.g. Raum](#ihr-wollt-einen-eigenen-messenger) beizutreten.

# Dokumentation

## Learning Portal

Unsere beiden Learning Portale für BundesMessenger sind hier online:

- für Endnutzer:innen ->
  [docs.bundesmessenger.info](https://docs.bundesmessenger.info)
- für Admin:innen ->
  [docs.bundesmessenger.dev](https://docs.bundesmessenger.dev)

## Technische Doku

Die technische Dokumentation ist in den zugehörigen Repos veröffentlicht:

- [Backend](https://gitlab.opencode.de/bwi/bundesmessenger/backend)
- [Clients](https://gitlab.opencode.de/bwi/bundesmessenger/clients)

Ein Learning Portal für Nutzer UND Admins arbeiten wir gerade und werden dieses
im Laufe dieses Jahres veröffentlichen.

# FAQ

Hier geht es zu den [FAQs](FAQ.md) weitere Antworten findest Du auch auf der
[BWI Projektseite](https://messenger.bwi.de/bundesmessenger) und im
[Learning Portal](https://docs.bundesmessenger.info/de/start/faq/).

# Support

Der Support für den BundesMessenger findet nur über die
[Community](#ihr-wollt-einen-eigenen-messenger) statt. Da jede Umgebung
individuell ist, sollte jeder für sich selbst die notwendigen Maßnahmen
ergreifen, die auch für die Einführung von anderer Software genutzt wird, um
BundesMessenger stabil und sicher zu betreiben.

Nutzt die **Community**, um euch über Fragestellungen zum Betrieb,
Infrastruktur, Fehlern etc. untereinander auszutauschen.

Fehler dürfen gerne über GitLab Issues gemeldet werden. Wir prüfen diese auf
Schwere, Dringlichkeit und Relevanz. Im Positivfall werden diese ins
Entwicklungsbacklog aufgenommen und in BundesMessenger realisiert.

# Bugs & Feature Requests

Bitte eröffnet dazu Issues in den jeweiligen OpenCoDE Projekten. Alternativ
könnt ihr euch im [BuM Community Raum](#ihr-wollt-einen-eigenen-messenger) auf
Matrix austauschen.

[Email](mailto:bundesmessenger@bwi.de) geht auch :wink:

# Rechtliches

## Copyright

- BWI GmbH [bwi.de](https://bwi.de/)
- Matrix Projekt [matrix.org](https://matrix.org/)
- Element.io [element.io](https://element.io/)

TL;DR: Wenn du es bis hier unten geschafft hast, sei so nett und gib unserem
Projekt einen 🌟 im GitLab (findest du ganz oben rechts auf dieser Seite).
