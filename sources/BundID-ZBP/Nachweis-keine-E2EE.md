# Nachweis: BundID-Postfach (ZBP) ohne Ende-zu-Ende-Verschlüsselung

Stand: 2026-12-15. Maßstab ist die d-box-Vorgabe: Der Betreiber des Postfachs kann Inhalte nicht lesen.

## Ergebnis

**Inhalte sind beim Betreiber lesbar, es gibt keine Ende-zu-Ende-Verschlüsselung (Stufe 3).** Dass Inhalte lesbar sind, sagt der Betreiber nicht ausdrücklich. Es folgt aber zwingend aus den Belegen 1 bis 3: Nachrichtentexte werden auf HTML untersucht, hochgeladene Dokumente auf Viren. Beides braucht den Klartext.

## Belege im Wortlaut

Kürzel wie in `../Referenzen-BundID-ZBP.md`.

| Nr. | Wortlaut | Fundstelle |
|---|---|---|
| 1 | „content JSON-serialisierte Nachricht für das zentrale Bürgerpostfach. […] Alle Nachrichten werden auf HTML-Code untersucht.“ | [FC-T](quellen/fitko-fit-connect/fc-docs_zbp-technische-anbindung.md), Z. 144–145 |
| 2 | „Signatur über das content-Feld, gebildet mit dem privaten BPKI-Schlüssel“ | FC-T, Z. 146 |
| 3 | „Dokumente, die Sie hochladen, werden einer automatischen Virenprüfung unterzogen.“ | [FAQ](quellen/bundid-betreiber/bundid_faq_hilfreiche-informationen.md), Z. 225 |
| 4 | „Bei einer Weiterentwicklung des Nutzerkontopostfachs soll daher nach Zurverfügungstellung entsprechender Haushaltsmittel auf eine Ende-zu-Ende-Verschlüsselung umgestiegen werden.“ | [D10417](quellen/recht-governance/BT-Drs_20-10417_Beschlussempfehlung_Ausschuss_OZGAendG.pdf), S. 24 (Februar 2024) |

FC-T sagt nicht, ob der ZBP-Adapter oder das ZBP selbst das HTML untersucht. Am Ergebnis ändert das nichts: Das ZBP erhält dasselbe `content`-Feld, signiert mit dem Schlüssel der Absenderin (Beleg 2). Es ist also nicht nachträglich verschlüsselt worden.

## Gegenaussage

Das Whitepaper von 2022 (WP22, S. 29, Tabelle 2) führt für das damalige NKB-Postfach „Ende-zu-Ende Verschlüsselung umgesetzt: Ja“. Das ist überholt: Laut Beleg 4 sollte 2024 erst umgestiegen werden, und der IT-Planungsrat kennzeichnet das ZBP 2024 mit „Keine E2E“ (PLR24, S. 9).

## Grenzen

- Für Anhänge von Behörden ist keine Prüfung dokumentiert. Belegt ist die Lesbarkeit für Nachrichtentexte und für Uploads der Bürger:innen.
- Weiter `[Indiz]` bleiben zwei Aussagen: Der Adapter entschlüsselt zur Weiterleitung (technisch naheliegend, aber nicht zwingend, weil nicht beschrieben ist, wer den Schlüssel hält). Nachrichten werden heute verschlüsselt gespeichert (nur für 2022 belegt).
