# Nachweis: Postfach 2.0 im Unternehmenskonto ohne Ende-zu-Ende-Verschlüsselung

Stand: 2026-12-15. Maßstab ist die d-box-Vorgabe: Der Betreiber des Postfachs kann Inhalte nicht lesen. Der Nachweis gilt nur für das Postfach 2.0. Das OZG-PLUS-Postfach ist Ende-zu-Ende-verschlüsselt (`../Referenzen-MUK.md`, Ü2).

## Ergebnis

**Inhalte sind im Postfach 2.0 beim Betreiber lesbar, es gibt keine Ende-zu-Ende-Verschlüsselung (Stufe 3).** Der Betreiber sagt das nicht ausdrücklich. Es folgt aber zwingend aus den Belegen: Das Backend prüft nach Eingang alle Anhänge auf Viren. Bescheide sind PDF-Anhänge. Eine zentrale Virenprüfung braucht den Klartext.

## Belege im Wortlaut

Kürzel wie in `../Referenzen-MUK.md`.

| Nr. | Wortlaut | Fundstelle |
|---|---|---|
| 1 | „Backend Unternehmenskonto […] Datenverteilung und Prüfung - Nach Eingang der Daten erfolgt eine automatische Virenprüfung, gefolgt von einer internen Verarbeitung“ | [IL](quellen/anbindung-technik/muk_postfach-2.0_integrationsleitfaden_v9_2026-04.pdf), S. 9 |
| 2 | „Der verarbeitete Datensatz, bestehend aus der Nachricht und dem PDF-Bescheid, wird in der Datenbank gespeichert“ | IL, S. 9 |
| 3 | „Sicherheit: Integrierte Virenprüfung aller Anhänge.“ | [HL](quellen/anbindung-technik/muk_postfach-2.0_funktionale-highlights_v4_2026-04.pdf), S. 3 |

Ergänzend: Das Postfach 2.0 nutzt das Verfahren ElsterBereitstellung. Dort entschlüsselt der Server der Steuerverwaltung die Lieferung und ELSTER verschlüsselt selbst für die Ablage ([Nachweis ELSTER](../ELSTER/Nachweis-keine-E2EE.md)).

## Gegenaussagen

- Die FAQ des Unternehmenskontos sagt: „Ja, die Nachrichten sind Ende-zu-Ende verschlüsselt.“ ([FAQ](quellen/muk-betreiber/stmd_muk-info_hilfe-faq.md), Z. 802). Die Antwort steht im Abschnitt „OZG-PLUS-Postfach“ und gilt nicht für das Postfach 2.0.
- HL S. 3 nennt „umfassende Sicherheitsmechanismen“, durch die Übertragung und Verarbeitung „stets geschützt“ seien. Ende-zu-Ende-Verschlüsselung wird dort nicht behauptet.

## Offen

Wer beim Betreiber tatsächlich auf Klartext zugreifen darf, ist nicht dokumentiert.
