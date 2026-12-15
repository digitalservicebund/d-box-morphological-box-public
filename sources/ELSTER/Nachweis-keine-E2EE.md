# Nachweis: ELSTER-Postfach ohne Ende-zu-Ende-Verschlüsselung

Stand: 2026-12-15. Maßstab ist die d-box-Vorgabe: Der Betreiber des Postfachs kann Inhalte nicht lesen, nur Absender:in und Empfänger:in (bei Organisationen: deren eigene Systeme).

Der Nachweis gilt für die Bereitstellung über ElsterBereitstellung in Mein ELSTER und im Postfach 2.0. Das OZG-PLUS-Postfach des Unternehmenskontos ist ein eigenes System mit Ende-zu-Ende-Verschlüsselung (siehe `../Referenzen-MUK.md`, Ü2).

## Ergebnis

**ELSTER verarbeitet die Inhalte im Klartext und erfüllt die Vorgabe damit nicht.** Der Server der Steuerverwaltung entschlüsselt die Lieferung. Danach verschlüsselt ELSTER selbst für die Ablage, im Standardfall mit einem eigenen Schlüssel.

| Aussage | Stufe |
|---|---|
| Clearingstelle entschlüsselt die Lieferung | 3 |
| ELSTER verschlüsselt für die Ablage selbst, im Standardfall mit dem WIESEL-Poolschlüssel | 3 |
| Anhänge werden auf Servern der Finanzverwaltung auf Viren geprüft und verändert (Weg zum Finanzamt) | 3 |
| Keine Ende-zu-Ende-Verschlüsselung | 3: folgt logisch zwingend aus den Aussagen darüber (Regel in `AGENTS.md`), vom Betreiber aber nirgends ausdrücklich gesagt |

## Belege im Wortlaut

Lokale Pfade in `Dev Dokumentation/`, Kürzel wie in `../Referenzen-ELSTER.md`. EDS = `ElsterBasisSchema/Dokumentation/Einheitliche_Datenschnittstelle_XML_11.pdf`, SSb-B = `Datenarten/ElsterBereitstellung/Dokumentation/ElsterBereitstellung-SSB-V5.0.8.pdf`, EHB = `ERiC-Entwicklerhandbuch.pdf` (44.1.6.0). BEM = Bereitstellung Event Manager (ELSTER-Anwendung), BEST-DB = Datenbank der bereitgestellten Nachrichten.

| Nr. | Wortlaut | Was es zeigt | Fundstelle |
|---|---|---|---|
| 1 | „Danach werden die Daten an einen Server der Steuerverwaltung (Clearingstelle) versendet. Dieser entschlüsselt und verarbeitet je nach Datenart die Datenlieferung“ | Die Verschlüsselung der Absenderin endet beim Betreiber. | EDS 1.2, S. 6 |
| 2 | „BEM stellt den Fall verschlüsselt in die BEST-DB“ | Der Betreiber verschlüsselt, nicht die Absenderin. | SSb-B, Ablauf, S. 7 |
| 3 | „Ist das Element ‚Verschluesselung‘ nicht vorhanden oder leer, wird mit dem WIESEL Poolschlüssel verschlüsselt.“ | Der Standardschlüssel ist ein Schlüssel des Verfahrens, nicht der Empfänger:in. | SSb-B 5.3.2, S. 14 |
| 4 | „Diese werden Base64-dekodiert und anschließend verschlüsselt und komprimiert.“ (Inhalt von Anhängen) | Anhänge liegen vor der Ablage unverschlüsselt vor. | SSb-B, Element `Dateiinhalt`, S. 25 |
| 5 | „Die Anhänge sind unverschlüsselt, im Base64-enkodierten Format […] einzufügen.“ | Anhänge sind nur durch die Verschlüsselung der gesamten Lieferung geschützt, die nach Beleg 1 beim Betreiber endet. | EHB 5.4.11, S. 148 |
| 6 | „Ihre Anhänge werden auf den Servern der Finanzverwaltung automatisiert auf schadhafte Inhalte (z. B. Viren, Trojaner, etc.) geprüft. Zudem werden […] aktive Inhalte […] aus allen Anhängen entfernt.“ | Der Betreiber liest und verändert Anhänge. Der Hinweis gilt für Sendungen an die Finanzverwaltung. | EHB 5.4.11, S. 148 |

Ergänzend die öffentliche Seite „Sicherheit“ von ELSTER (<https://www.elster.de/eportal/infoseite/sicherheit_(allgemein)>, abgerufen am 2026-12-15): „Zum Schutz des Steuergeheimnisses werden die Steuerdaten verschlüsselt vom Anwender in die Rechenzentren der Bundesländer übermittelt.“ Auch dort endet die beschriebene Verschlüsselung im Rechenzentrum.

## Einschränkung: Zertifikat der Empfänger:in

Die Absenderin kann ein X.509-Zertifikat mitgeben (SSb-B 5.3.2, S. 14). Dann verschlüsselt ELSTER die Ablage für die Empfänger:in statt mit dem Poolschlüssel. Das schützt die gespeicherten Daten besser, ist aber keine Ende-zu-Ende-Verschlüsselung, weil ELSTER selbst verschlüsselt und den Klartext beim Eingang sieht (Belege 1 und 2). In `../../vertraulichkeit/vertraulichkeit_stufen.csv` ist das die Stufe „Verschlüsselung beim Eingang“.

## Offen

- Wer im Betrieb auf den Poolschlüssel und auf Klartext zugreifen kann, ist nicht dokumentiert.
- Wie oft das Zertifikat der Empfänger:in genutzt wird, ist nicht dokumentiert.
- Ob eine Nachrüstung von Ende-zu-Ende-Verschlüsselung geplant ist: in den lokalen Quellen nicht gefunden.
- Eine ausdrückliche Aussage des BayLfSt fehlt. Sie würde den Rückschluss bestätigen, ist für Stufe 3 aber nicht nötig.
