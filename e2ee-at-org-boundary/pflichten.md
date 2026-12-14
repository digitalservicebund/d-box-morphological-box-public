# Pflichten für Entwicklung und Betrieb der d-box

Pflichten im Zielbild: ein Postfach für die gesamte Kommunikation von Bund, Ländern und Kommunen mit Personen und Organisationen, in beide Richtungen, mit Schriftformersatz, Bekanntgabe und förmlicher Zustellung.

> [!note]
> Erster Entwurf, rechtlich und fachlich nicht geprüft. Annahme: Verschlusssachen laufen nicht über die d-box.

## Rollen

| Kürzel | Rolle | Beispiele |
| --- | --- | --- |
| A | Auftraggeber und Verantwortlicher | BMDS, Gremien von Bund und Ländern |
| H | Hersteller der Software | zentrales Produktteam, beauftragte Dienstleister |
| B | Betreiber einer Instanz | zentraler Betreiber, je nach Betriebsmodell auch Länder oder Fachdomänen |
| S | Absender | Fachbehörden mit ihren Fachverfahren |

Eine Organisation kann mehrere Rollen haben, z. B. ein DevSecOps-Team als Hersteller und Betreiber.

## Einstufung

Die Tabelle enthält angenommene Werte. Eine förmliche Einstufung, z. B. eine Schutzbedarfsfeststellung nach BSI-Standard 200-2, muss noch folgen.

| | Stufe | Begründung |
| --- | --- | --- |
| Vertraulichkeit | sehr hoch | Steuer-, Sozial-, Gesundheits- und Justizdaten (Art. 9 DSGVO, Steuer- und Sozialgeheimnis). Schon Metadaten verraten viel. Bündelung aller Personen an einer Stelle (Kumulationseffekt). |
| Integrität | sehr hoch | Nachrichten ersetzen die Schriftform und lösen Fristen und Zahlungen aus. Quittungen müssen vor Gericht beweisen. |
| Verfügbarkeit | hoch | Fristen und Arbeit aller angebundenen Behörden hängen an der d-box. Papier als Rückfall wird abgebaut. |
| Vertrauensniveau (eIDAS) | substanziell, hoch je Nachricht | Für sensible Daten oder förmliche Zustellung kann die Fachbehörde „hoch“ verlangen. Das Org-Konto erreicht heute nur substanziell. |

## Pflichten

**Qualität und Architektur**

- **[A, H, B]** OZSV (§ 6 Abs. 1 OZG) ohne Übergangsfrist, weil die d-box neu entwickelt wird und dem Zugang zu Verwaltungsleistungen dient (Anwendbarkeit auf Postfächer prüfen): Qualität nach DIN SPEC 66336 bzw. Servicestandard, Föderale IT-Architekturrichtlinie.
- **[H]** Ende-zu-Ende-Verschlüsselung, Metadatenminimierung und Hochverfügbarkeit von Beginn an, weil sie sich nicht nachrüsten lassen.

**IT-Sicherheit**

- **[A, S]** Schutzbedarfsfeststellung nach BSI-Standard 200-2 für die d-box als Ganzes, mit Angaben der Fachbehörden zu ihren Daten, weil die Einstufung für alle Instanzen gleich sein muss.
- **[B]** ISMS nach BSI-Standard 200-1, Sicherheitskonzept nach IT-Grundschutz auf Basis dieser Schutzbedarfsfeststellung mit Risikoanalyse (BSI-Standard 200-3), ISO 27001 anstreben, BSIG und Mindeststandards des BSI, Vorfälle an das BSI melden, Sicherheitsüberprüfung privilegierten Personals prüfen.
- **[A, B]** NIS2 über das BSIG 2025 (in Kraft seit 6. Dezember 2025): Betreibt eine Einrichtung der Bundesverwaltung die d-box, z. B. eine Bundesbehörde oder ein öffentlich-rechtlich organisierter IT-Dienstleister des Bundes, gelten für sie die Regeln für besonders wichtige Einrichtungen (§ 29 BSIG). Dazu gehören Risikomanagementmaßnahmen nach dem Stand der Technik mit Dokumentation, u. a. zu Lieferkette, Kryptografie und Multi-Faktor-Authentifizierung (§ 30), Meldung erheblicher Sicherheitsvorfälle an die gemeinsame Meldestelle von BSI und BBK mit Frühwarnung binnen 24 Stunden, Meldung binnen 72 Stunden und Abschlussbericht einen Monat danach (§ 32), Mindestanforderungen aus IT-Grundschutz und Mindeststandards, deren Einhaltung § 30 erfüllt (§ 44), sowie Informationssicherheitsbeauftragte (§ 45). Für private Betreiber und Betreiber der Länder und Kommunen ist die Einordnung zu prüfen (§ 28 BSIG, Landesrecht). Bei mehreren Betreibern können so unterschiedliche Regime gelten, die Anschlussbedingungen müssen das ausgleichen.
- **[H]** Sicherer Entwicklungsprozess (BSI TR-03185, OWASP ASVS höchste Stufe), keine eigene Kryptografie, unabhängiges Krypto-Audit, SBOM und signierte Builds. Cyber Resilience Act prüfen, wenn Software an Dritte geht.
- **[A, H, B]** Quantensichere Kryptografie und Krypto-Agilität nach der Leitlinie von BMDS, BMI und BSI zur Umstellung auf Post-Quanten-Kryptografie: hybride Verfahren nach TR-02102 von Beginn an, Krypto-Kataster, austauschbare Verfahren. Hohes Quantenrisiko, weil verschlüsselte Nachrichten heute gespeichert und später entschlüsselt werden können. Hochrisiko-Anwendungen sollen bis Ende 2030 umgestellt sein.
- **[A]** Bei mehreren Betreibern gleiches Sicherheitsniveau über verbindliche Anschlussbedingungen und übergreifende Steuerung der ISMS mit gemeinsamer Leitlinie, Zuständigkeiten und Berichtswegen, weil die schwächste Instanz die Sicherheit bestimmt und Vorfälle alle Instanzen betreffen können.

**Datenschutz**

- **[A]** Gesetzliche Grundlage, auch für Art. 9-Daten. Verantwortlichkeiten klären (Art. 26 oder 28 DSGVO). Datenschutz-Folgenabschätzung ist Pflicht, weil sensible Daten der ganzen Bevölkerung verarbeitet werden.
- **[H]** Datenschutz durch Technikgestaltung (Art. 25): nur nötige Metadaten, Löschfristen technisch umgesetzt, keine Echtdaten in Test, Protokolle ohne Inhalte.
- **[B]** Verzeichnis der Verarbeitungstätigkeiten, Datenpannen binnen 72 Stunden melden, Betrieb in der EU.

**Steuergeheimnis und andere besondere Geheimnisse**

- **[H, B]** Nur Personen mit Zugriff auf Produktivdaten einsetzen, die zur Wahrung von Steuergeheimnis (§ 30 Abs. 9 AO), Sozialgeheimnis (§ 35 SGB I) und Privatgeheimnissen (§ 203 StGB) verpflichtet sind, auch bei Ende-zu-Ende-Verschlüsselung, weil Metadaten sichtbar bleiben.
- **[H]** Verschlüsselte Übermittlung (§ 87a AO), Benachrichtigungen ohne Inhalt und ohne Hinweis auf die absendende Behörde.

**Barrierefreiheit**

- **[H, B]** Alle Zugänge barrierefrei nach BITV 2.0 (WCAG 2.1 AA), auch Abläufe rund um Schlüssel. Tests mit Menschen mit Behinderungen, Erklärung zur Barrierefreiheit, Leichte Sprache und Gebärdensprache.
- **[S]** Barrierefreie Nachrichten und Anhänge, weil der Betreiber verschlüsselte Inhalte nicht prüfen kann.

**Interoperabilität in der EU**

- **[H, B]** Notifizierte eIDs anderer Mitgliedstaaten und EUDI-Wallets akzeptieren (Art. 6 und 5f eIDAS), sonst sind Nutzende aus der EU ausgesperrt. Als vertrauende Partei registrieren, abgefragte Daten angeben und keine weiteren abfragen, sich gegenüber Nutzenden ausweisen (Art. 5b eIDAS).
- **[A, S]** Grenzüberschreitende Nutzung nach Single-Digital-Gateway-Verordnung. Interoperabilitätsbewertung nach Interoperable Europe Act prüfen.

**Vertrauensdienste (eIDAS)**

- **[A]** Entscheiden, ob die d-box ein qualifizierter Dienst für die Zustellung elektronischer Einschreiben (QERDS, Art. 43 und 44 eIDAS) wird. Ein QERDS wird in allen Mitgliedstaaten anerkannt (Art. 24a Abs. 8 eIDAS) und bringt die Vermutung von Integrität, Absender, Empfänger und Zeitpunkt (Art. 43 Abs. 2 eIDAS). Pflicht ist er als geschlossenes System nach nationalem Recht vermutlich nicht (Art. 2 Abs. 2 eIDAS). Nationale Formvorschriften bleiben unberührt (Art. 2 Abs. 3 eIDAS).
- **[H, B]** Falls QERDS: Betreiber als qualifizierter Vertrauensdiensteanbieter unter Aufsicht der nationalen Aufsichtsstelle (Art. 46b eIDAS), Konformitätsbewertung vor Aufnahme und mindestens alle 24 Monate, auch für das Risikomanagement nach Art. 21 NIS2 (Art. 20 und 21 eIDAS), Vorfälle binnen 24 Stunden melden, aktueller Beendigungsplan, Nachweise auch nach Einstellung des Dienstes verfügbar halten (Art. 24 Abs. 2 Buchst. fb, h und i eIDAS), Haftung mit vermutetem Verschulden (Art. 13 eIDAS). Absender mit hohem Maß an Vertrauenswürdigkeit und Empfänger vor der Zustellung identifizieren, Versand und Empfang mit fortgeschrittener Signatur oder fortgeschrittenem Siegel des Anbieters gegen unbemerkte Veränderung sichern, nötige Veränderungen anzeigen, Zeitpunkte mit qualifiziertem Zeitstempel belegen (Art. 44 Abs. 1 eIDAS). Bei Weiterleitung zwischen mehreren Betreibern gilt das für jeden. Normen aus den Durchführungsrechtsakten einhalten, Interoperabilität mit anderen QERDS vereinbaren (Art. 44 Abs. 1a bis 2b eIDAS). Das Org-Konto mit Vertrauensniveau substanziell reicht dafür voraussichtlich nicht.
- **[H]** Qualifizierte Signaturen und Siegel aus anderen Mitgliedstaaten anerkennen (Art. 24a Abs. 1 eIDAS), auch qualifizierte Signaturen aus der EUDI-Wallet, weil sie die Schriftform ersetzen. Wo die d-box fortgeschrittene Signaturen oder Siegel verlangt, auch fortgeschrittene in den Referenzformaten anerkennen (Art. 27 und 37 eIDAS).
- **[S]** Bescheide mit qualifiziertem elektronischem Siegel der Behörde versehen, wenn Schriftformersatz (§ 3a VwVfG) oder Echtheitsnachweis es verlangen.
- **[H, B]** Quittungen mit qualifiziertem Zeitstempel versehen (Art. 41 und 42 eIDAS), auch ohne QERDS, weil das den Beweiswert stärkt. Qualifizierten Bewahrungsdienst für Signaturen und Siegel prüfen (Art. 34 und 40 eIDAS).

**Aufbewahrung und Beweiswerterhaltung**

- **[A]** Die d-box ist Übermittlungsweg, nicht Akte oder Archiv: Aufbewahrungs- und Löschfristen im Postfach festlegen.
- **[S]** Nachrichten und Quittungen in die E-Akte übernehmen und den Archiven anbieten.
- **[H, B]** Export mit Quittungen und Signaturen. Beweiswert langfristig erhalten (z. B. BSI TR-ESOR), weil Signaturverfahren mit der Zeit schwächer werden.

**Lebenszyklus des Postfachs**

- **[A]** Regeln für Eröffnung, Schließung, Tod, Betreuung, Vertretung, Insolvenz und Auflösung von Organisationen, sonst landen Bescheide in verwaisten Postfächern und die Bekanntgabe ist unwirksam.
- **[H, B, S]** Status des Postfachs für Absender abfragbar, Übergabe an Berechtigte, Rückfall auf Papier. Nachweisprozesse im Service-Desk.

**Betrieb**

- **[B]** Betriebs- und Notfallkonzept (BSI-Standard 200-4), Vereinbarungen mit Behörden über Verfügbarkeit und Support, Service-Desk besonders bei Schlüsselverlust.
- **[H, B]** Quittungen und Ausfallzeiten beweissicher aufbewahren, weil sie Bekanntgabe und Fristen belegen. Updates ohne Ausfall, offene und versionierte Schnittstellen.
- **[A]** Governance: Anschlussbedingungen, bei mehreren Betreibern Zulassung und Audits, Zusammenarbeit von Bund und Ländern (Art. 91c GG).
- **[S]** Vertrauensniveau und Übermittlungsart je Nachricht nach Fachrecht festlegen.

## Referenzen

> [!note]
> Die Links wurden am 14.12.2026 auf Erreichbarkeit geprüft (HTTP-Status, nicht Inhalt). EUR-Lex antwortet automatisierten Abrufen mit Status 202, die Seiten sind dort nicht inhaltlich geprüft. Die Verweise ersetzen nicht die Prüfung am Volltext.

**Nationales Recht**

- OZG § 6 Abs. 1 und OZSV: [OZSV](https://www.gesetze-im-internet.de/ozsv/BJNR0DD0A0025.html), [OZG § 6](https://www.gesetze-im-internet.de/ozg/__6.html)
- VwVfG § 3a (Schriftformersatz): <https://www.gesetze-im-internet.de/vwvfg/__3a.html>
- AO § 30 (Steuergeheimnis), § 87a (elektronische Übermittlung): <https://www.gesetze-im-internet.de/ao_1977/__30.html>, <https://www.gesetze-im-internet.de/ao_1977/__87a.html>
- SGB I § 35 (Sozialgeheimnis): <https://www.gesetze-im-internet.de/sgb_1/__35.html>
- StGB § 203 (Verletzung von Privatgeheimnissen): <https://www.gesetze-im-internet.de/stgb/__203.html>
- BSIG 2025, Umsetzung der NIS2-Richtlinie (§§ 28 bis 32, 44, 45): <https://www.gesetze-im-internet.de/bsig_2025/>
- BITV 2.0: <https://www.gesetze-im-internet.de/bitv_2_0/>
- Art. 91c GG: <https://www.gesetze-im-internet.de/gg/art_91c.html>

**EU-Recht**

- DSGVO (Art. 9, 25, 26, 28): <https://eur-lex.europa.eu/eli/reg/2016/679/oj/deu>
- eIDAS-Verordnung in der Fassung der Verordnung (EU) 2024/1183 (Art. 2, 5b, 5f, 6, 13, 20 bis 24a, 27, 34, 37, 40 bis 46b): <https://eur-lex.europa.eu/legal-content/DE/TXT/?uri=CELEX:02014R0910-20241018>, [Änderungsverordnung](https://eur-lex.europa.eu/eli/reg/2024/1183/oj/eng)
- NIS2-Richtlinie (EU) 2022/2555 (Art. 21): <https://eur-lex.europa.eu/eli/dir/2022/2555/oj>
- Cyber Resilience Act (EU) 2024/2847: <https://eur-lex.europa.eu/eli/reg/2024/2847/oj>
- Single-Digital-Gateway-Verordnung (EU) 2018/1724: <https://eur-lex.europa.eu/eli/reg/2018/1724/>
- Interoperable Europe Act (EU) 2024/903: <https://eur-lex.europa.eu/eli/reg/2024/903/>

**BSI und IT-Sicherheit**

- BSI-Standards 200-1, 200-2, 200-3: [200-1](https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Grundschutz/BSI_Standards/standard_200_1.pdf?__blob=publicationFile&v=2), [200-2](https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Grundschutz/BSI_Standards/standard_200_2.pdf?__blob=publicationFile&v=2), [200-3](https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Grundschutz/BSI_Standards/standard_200_3.pdf?__blob=publicationFile&v=2). [BSI-Standard 200-4](https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Grundschutz/BSI_Standards/standard_200_4.pdf) (Business Continuity Management).
- BSI TR-02102 (kryptografische Verfahren): <https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Publikationen/TechnischeRichtlinien/TR02102/BSI-TR-02102.pdf>
- BSI TR-03125 (TR-ESOR, Beweiswerterhaltung): <https://www.bsi.bund.de/DE/Themen/Unternehmen-und-Organisationen/Standards-und-Zertifizierung/Technische-Richtlinien/TR-nach-Thema-sortiert/tr03125/TR-03125_node.html>
- BSI Mindeststandards: <https://www.bsi.bund.de/DE/Themen/Oeffentliche-Verwaltung/Mindeststandards/Mindeststandards_node.html>
- BSI TR-03185 (sicherer Software-Lebenszyklus): <https://www.bsi.bund.de/dok/TR-03185>
- OWASP Application Security Verification Standard (ASVS): <https://asvs.owasp.org/>
- Gemeinsame Leitlinie von BMDS, BMI und BSI „Nationale Umsetzung der EU-Roadmap zur Umstellung auf Post-Quanten-Kryptografie“: <https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Krypto/Leitlinie-Umstellung-PQC.html>. Das Datum (Titelblatt 11.09.2026, Pressemitteilung 12.10.2026) und die Frist Ende 2030 für Hochrisiko-Anwendungen sind am Volltext zu prüfen.

**Qualität, Architektur und Standards**

- Servicestandard: <https://servicestandard.gov.de/>
- [DIN SPEC 66336](https://www.din.de/en/innovation-and-research/din-spec-en/current-din-specs/wdc-beuth:din21:389553818) (Qualitätsanforderungen für Onlineservices und -portale der öffentlichen Verwaltung, Servicestandard)
- Föderale IT-Architekturrichtlinie, IT-Planungsrat-Beschlüsse und weitere nationale Vorgaben: [Referenzen-Nationale-Vorgaben-Richtlinien.md](../sources/Referenzen-Nationale-Vorgaben-Richtlinien.md)

**Verwandte Quellen im Repository**

- ZaPuK (Zielarchitektur für Postfach- und Kommunikationslösungen): [Referenzen-ZaPuK.md](../sources/Referenzen-ZaPuK.md)
- Übersicht aller Quellen: [sources.md](../sources.md)
