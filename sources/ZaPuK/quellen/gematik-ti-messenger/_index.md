# Quellen: gematik TI-Messenger (Funktionsaccounts und Chatbots)

Nachweis für das Beispiel TI-Messenger in `vertraulichkeit/vertraulichkeit_kurzfassung.csv` (Ende-zu-Ende bis Organisationsgrenze). Erstabruf am 2026-12-14. Die Spezifikation wurde im Volltext (pdftotext) geprüft, der Entwurf nur über einen Subagenten und nur bis Kapitel 4 (Abschnitt „Entwurf“ unten).

| Datei | URL | Herausgeber, Titel | Datum | Inhaltsnotiz |
|---|---|---|---|---|
| gematik_gemSpec_TI-M_Pro_V1.1.0_2025-11-25.pdf | https://gemspec.gematik.de/downloads/gemSpec/gemSpec_TI-M_Pro/gemSpec_TI-M_Pro_V1.1.0.pdf | gematik, Spezifikation TI-Messenger Pro, Version 1.1.0, Revision 1615133, Status „freigegeben“ | 2025-11-25 | Abschnitt 2.1.1: Chatbots als Teilnehmer von Chaträumen mit kryptographischer Identität und Device, Grundlage für Ende-zu-Ende-Verschlüsselung; Abschnitt 5.2: Funktionsaccounts (A_26523 bis A_26525, A_25546); Abschnitt 5.2.1: Chatbot (A_25547 ConnectionType `tim-bot`, A_25553 Displayname). Bot-Engine, Headless-Client und Betreiberverantwortung für Bots kommen nicht vor. |

## Entwurf (nicht lokal abgelegt)

- gematik, Feature „TI-Messenger Automatisierung und Bots“ (gemF_TI-M_Automatisierung), Version 1.0.0 CC, Revision 1186333, Stand 2025-04-02, Status „zur Abstimmung freigegeben“, Klassifizierung „öffentlich_Entwurf“: <https://gemspec.gematik.de/prereleases/Draft_gemF_TI-M_Automatisierung/gemF_TI-M_Automatisierung_V1.0.0_CC/>
- Lesbar waren nur die Kapitel bis zur Einleitung von Kapitel 4; Abschnitte 4.1.1.1 bis 4.3.5 und Kapitel 5 waren abgeschnitten. Aus 2.2.4 (nach Bericht des Subagenten, nicht selbst geprüft): Die Bot-Engine stelle sicher, dass „nur von der Organisation bzw. vom Anbieter explizit autorisierte Bots an Chats teilnehmen dürfen“; der Headless-Client sei „voll zulassungspflichtig für Hersteller“; Bots seien „nicht Teil des TI-Messenger-Systems und unterliegen daher nicht der Zulassungspflicht“.
- Zum Nachlesen: ZIP <https://gemspec.gematik.de/zips/prereleases/Draft_gemF_TI-M_Automatisierung.zip> und der separate Entwurf <https://gemspec.gematik.de/prereleases/Draft_gemF_TI-M_Headless_Client/>.
