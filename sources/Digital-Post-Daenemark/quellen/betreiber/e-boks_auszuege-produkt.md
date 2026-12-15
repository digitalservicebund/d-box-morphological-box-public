# e-Boks als Produkt: Auszüge zu Verschlüsselung, Betrieb und Eigentümer

Quelle: mehrere Seiten von e-Boks, siehe Tabellen
Abgerufen: 2026-12-15

Kurze Zitate statt vollständiger Kopien. Sie wurden mit einem automatischen Web-Abruf entnommen und nicht zusätzlich mit dem Quelltext der Seiten abgeglichen. Die Entwicklerdokumentation trägt kein Datum.

---

## Ergebnis

**e-Boks verarbeitet Inhalte auf der Plattform im Klartext und erfüllt die E2EE-Vorgabe der d-box damit nicht.** Die Plattform scannt alle Inhalte auf Viren. Verschlüsselt der Absender vorab, übergibt er den Schlüssel, und die Plattform entschlüsselt. Danach verschlüsselt sie neu. Das folgt zwingend aus den Belegen 1 bis 4 (Stufe 3, Regel in `AGENTS.md`). Maßstab: Der Betreiber des Postfachs kann Inhalte nicht lesen.

## Verschlüsselung

| Nr. | Wortlaut | Fundstelle |
|---|---|---|
| 1 | „The platform decrypts content for processing and re encrypts it for recipients.“ | [Security Concepts](https://developer-api.e-boks.com/documentation/security) |
| 2 | „All uploaded content is scanned before delivery.“ | [Security Concepts](https://developer-api.e-boks.com/documentation/security) |
| 3 | „the objects may be encrypted before uploading them to the S3 bucket and the encryption key passed on with the delivery request. The Digital Post Platform (DPP) will then decrypt the content for processing and encrypt each with a unique key only the recipients can access.“ | [Delivery](https://developer-api.e-boks.com/documentation/delivery) |
| 4 | „Ensuring the virus scanner clears the message's content.“ | [Delivery](https://developer-api.e-boks.com/documentation/delivery) |
| 5 | „Message content and metadata are protected at rest.“ | [Security Concepts](https://developer-api.e-boks.com/documentation/security) |

### Gegenaussagen

- **„e-Boks har ikke adgang til indholdet“** (kein Zugang zum Inhalt der Nachrichten), § 2.3 der Bedingungen für [Unternehmen](https://private.e-boks.com/danmark/da/brugervilkaar/e-boks-brugervilkaar-erhverv/) (Version 3.0, 2026/11) und [Privatpersonen](https://private.e-boks.com/danmark/da/brugervilkaar/e-boks-brugervilkaar-privat/) (Version 5.6, 2026/06). Das ist eine Zusage ohne technische Beschreibung. Dieselben Bedingungen bieten in § 4.8 KI-Funktionen zum Zusammenfassen und Übersetzen der Inhalte an.
- **„a unique key only the recipients can access“** (Beleg 3) beschreibt den Zustand nach der Verarbeitung. Wie der Schlüssel erzeugt und verwahrt wird, steht dort nicht.
- **„Edge-to-edge encryption“** auf der [Produktseite](https://global.e-boks.com/what-is-a-digital-postbox/) ist ein Werbebegriff ohne Erklärung.

## Eigentümer, Länder, Betrieb

| Thema | Wortlaut oder Inhalt | Fundstelle | Stufe |
|---|---|---|---|
| Eigentümer | „Ved fusionen erhverver CataCap 100 pct. af aktierne i e-Boks, og erhverver således enekontrol.“ Freigegeben am 10.04.2025 | `kfst_godkendelse-catacap-e-boks_2025-04-10.pdf`, S. 1–2 | 3 |
| Eigentümer heute | „owned by the private equity firm CataCap“ | [Why e-Boks](https://global.e-boks.com/why-e-boks/) | 3 |
| Oman | „Oman Post […] has signed a Strategic Cooperation Agreement with Denmark-based e-Boks to establish and operate Oman's official national digital postbox.“ Wer den laufenden Betrieb führt, bleibt offen. | [e-Boks, 02.09.2025](https://blog.e-boks.com/oman-post-and-e-boks-sign-strategic-agreement-to-launch-omans-official-national-digital-postbox) | 3 für den Vertrag |
| Staaten als Kunden | Dänemark, Grönland, Norwegen, Oman; andere Seiten von e-Boks nennen auch Irland | [Why e-Boks](https://global.e-boks.com/why-e-boks/), [Partnerseite](https://global.e-boks.com/become-a-partner/) | 2, Herstelleraussage |
| Eigene Marke | „Launch your own branded digital postbox and let our platform do the heavy lifting.“ | [Partnerseite](https://global.e-boks.com/become-a-partner/) | 3 für das Angebot |
| Hosting | Aeven A/S und Stratu ApS hosten die Plattform in Dänemark (Bilag 2); personenbezogene Daten nur in der EU gespeichert (§ 6.12) | [Bedingungen Unternehmen](https://private.e-boks.com/danmark/da/brugervilkaar/e-boks-brugervilkaar-erhverv/) | 3 |
| Hosting, abweichend | „The platform is offered in an AWS Hybrid Cloud Solution“; Verhältnis zur Zeile darüber ungeklärt | [Produktseite](https://global.e-boks.com/what-is-a-digital-postbox/) | 2, Herstelleraussage |

## Nicht gefunden

- Angebot, dass ein Staat die Plattform selbst betreibt, oder Rechte am Quellcode
- Verbund mehrerer Betreiber. Die Produktseite nennt nur CEF eDelivery als Schnittstelle. In Norwegen ist e-Boks einer von zwei Anbietern in der Infrastruktur von Digdir.
- Aussage, ob die dokumentierte Plattform auch das Postfach in Norwegen trägt
- Zertifikat nach ISO 27001. Die Bedingungen (§ 6.7) erklären nur, das Managementsystem entspreche der Norm.
