# Pflichten für Entwicklung und Betrieb der d-box

Diese Datei listet die Pflichten für Entwicklung und Betrieb der d-box im Zielbild: ein Postfach für die gesamte Kommunikation von Bund, Ländern und Kommunen mit Personen und Organisationen, in beide Richtungen, mit Schriftformersatz, Bekanntgabe und förmlicher Zustellung. Sie dient als Checkliste, nicht als Gutachten. Sie führt die [Pflichten des Betreibers](pflichten-betreiber.md) und die [Pflichten für die Entwicklung](pflichten-entwicklung.md) zusammen und ordnet jede Pflicht Rollen zu statt Phasen, weil Pflichten rechtlich an Rollen hängen.

> [!note]
> Erster Entwurf, rechtlich und fachlich nicht geprüft. Annahme: Verschlusssachen laufen nicht über die d-box.

## Rollen

Eine Organisation kann mehrere Rollen haben. Ein DevSecOps-Team, das die Software baut und die zentrale Instanz betreibt, ist Hersteller und Betreiber; eine Stelle, die nur eine Instanz betreibt, ist nur Betreiber.

| Kürzel | Rolle | Beispiele |
| --- | --- | --- |
| A | Auftraggeber und Verantwortlicher | BMDS, Gremien von Bund und Ländern |
| H | Hersteller der Software | zentrales Produktteam, beauftragte Dienstleister |
| B | Betreiber einer Instanz | zentraler Betreiber; je nach Betriebsmodell auch Länder oder Fachdomänen |
| S | Absender | Fachbehörden mit ihren Fachverfahren |

## Einstufung

| Grundwert | Schutzbedarf (BSI-Standard 200-2) | Begründung |
| --- | --- | --- |
| Vertraulichkeit | sehr hoch | Über die d-box laufen Steuer-, Sozial-, Gesundheits- und Justizdaten, also besondere Kategorien nach Art. 9 DSGVO und Daten unter Steuer- und Sozialgeheimnis. Schon Metadaten verraten viel („Person X erhält Post vom Jobcenter“). Die Bündelung aller Personen und Behörden an einer Stelle erhöht den Schaden eines Angriffs (Kumulationseffekt). |
| Integrität | sehr hoch | Nachrichten ersetzen die Schriftform und lösen Fristen und Zahlungspflichten aus. Gefälschte Absender oder Inhalte ermöglichen Phishing in großem Maßstab; Quittungen müssen Bekanntgabe und Zustellung vor Gericht beweisen. |
| Verfügbarkeit | hoch | Ist die d-box der Regelweg, hängen Fristen, Bekanntgaben und die Arbeit aller angebundenen Behörden an ihr. Ein Ausfall trifft alle zugleich; Papier als Rückfall wird mit der Zeit abgebaut. |

| Vertrauensniveau (eIDAS) | Begründung |
| --- | --- |
| mindestens substanziell für den Zugang, hoch je Nachricht wählbar | Für Sozial-, Gesundheits- und Justizdaten oder förmliche Zustellung kann die Fachbehörde „hoch“ verlangen (Vorbild: Mein Justizpostfach). Die d-box muss deshalb hoch anbieten (Online-Ausweis, EUDI-Wallet) und das geforderte Niveau je Nachricht durchsetzen, nicht nur beim Login. Das Org-Konto erreicht heute nur substanziell; für Organisationen fehlt ein Weg zu hoch. |

## Pflichten

**Qualität und Architektur (OZSV)**

- **[A, H]** Die OZSV (Verordnung über Standards für den Onlinezugang zu Verwaltungsleistungen vom 22.09.2025, gestützt auf § 6 Abs. 1 Nr. 1 und 2 OZG) gilt ohne Übergangsfrist, weil die d-box neu entwickelt wird und dem übergreifenden Zugang zu Verwaltungsleistungen dient. Ob ein Postfach unter diesen Begriff fällt, definiert die Verordnung nicht; naheliegend ist es, weil das Postfach Teil des Portalverbunds ist.
- **[H, B]** Qualitätsmaßnahmen nach den anerkannten Regeln der Technik (§ 2 OZSV), vermutet erfüllt mit der DIN SPEC 66336 (Ausgabe April 2025). Der [Servicestandard](https://servicestandard.gov.de/) des BMDS setzt sie in 13 Punkten um, u. a. Nutzende verstehen, mit Nutzenden testen, offene Standards, Open Source, Verfügbarkeit sichern, Wirkung messen.
- **[H]** Architekturvorgaben der Föderalen IT-Architekturrichtlinie (§ 1 OZSV). Ende-zu-Ende-Verschlüsselung, Metadatenminimierung und Betrieb ohne zentralen Single Point of Failure sind Teil der Architektur, weil sie sich nicht nachrüsten lassen.

**IT-Sicherheit**

- **[B]** Sicherheitskonzept nach BSI IT-Grundschutz mit Risikoanalyse nach BSI-Standard 200-3, weil der Schutzbedarf über normal liegt; Zertifizierung nach ISO 27001 auf Basis von IT-Grundschutz anstreben. Für Stellen des Bundes BSIG und Mindeststandards des BSI.
- **[A]** Gibt es mehrere Betreiber, gleichwertiges Sicherheitsniveau aller Instanzen über verbindliche Anschlussbedingungen, weil die schwächste Instanz die Sicherheit bestimmt.
- **[H]** Sicherer Entwicklungsprozess nach BSI TR-03185 und den Grundschutz-Bausteinen CON.8 und APP.3.1; Prüfkatalog nach OWASP ASVS auf höchster Stufe; Bedrohungsmodellierung, Code-Analyse in der Pipeline, Vier-Augen-Prinzip.
- **[H]** Keine eigene Kryptografie, Kryptokonzept nach BSI TR-02102 für Ende-zu-Ende-Verschlüsselung, Schlüsselsicherung und Signatur der Quittungen; unabhängiges Audit der Implementierung vor dem Einsatz.
- **[H]** Absicherung der Lieferkette: SBOM nach BSI TR-03183-2, geprüfte Abhängigkeiten, signierte und reproduzierbare Builds. Cyber Resilience Act prüfen, wenn SDKs oder Clients an Dritte gehen.
- **[H, B]** Penetrationstests, Schwachstellenmanagement mit Responsible-Disclosure-Prozess, Patches bis in jede Instanz, Protokollierung und Angriffserkennung; Meldung von Sicherheitsvorfällen an das BSI **[B]**.
- **[A, H, B]** Krypto-Agilität und Umstieg auf quantensichere Kryptografie nach der [Leitlinie von BMDS, BMI und BSI](https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Krypto/Leitlinie-Umstellung-PQC.pdf) (Nationale Umsetzung der EU-Roadmap, 2026) und der [Empfehlung des BSI vom 03.12.2026](https://www.bsi.bund.de/DE/Service-Navi/Presse/Pressemitteilungen/Presse2026/261203_Umstieg_quantensichere_Kryptografie.html). Die d-box ist ein Anwendungsfall mit hohem Quantenrisiko: Sensible personenbezogene Daten müssen lange vertraulich bleiben, Angreifer können verschlüsselte Nachrichten heute speichern und später entschlüsseln („Store now, decrypt later“). Hochrisiko-Anwendungen sollen bis Ende 2030 umgestellt sein, Neuentwicklungen ausschließlich quantensichere Verfahren nutzen. Daraus folgt: hybride Verfahren nach BSI TR-02102 von Beginn an für Schlüsseleinigung in der Ende-zu-Ende-Verschlüsselung, TLS, Signaturen der Quittungen, PKI und Software-Updates; austauschbare Verfahren ohne Neuentwicklung; Krypto-Kataster (Grundschutz CON.1.A19) bzw. CBOM; Quantenrisiko im Risikomanagement.
- **[B]** Sicherheitsüberprüfung für Personal mit privilegiertem Zugriff prüfen, weil es auf Metadaten aller Nutzenden zugreifen kann.

**Datenschutz**

- **[A]** Rollen klären: Verantwortlichkeit für das Postfach und der Fachbehörden für die Inhalte, voraussichtlich gemeinsame Verantwortlichkeit (Art. 26 DSGVO) oder Auftragsverarbeitung (Art. 28) je Komponente und Betreiber. Gesetzliche Grundlage für die Verarbeitung, auch für Art. 9-Daten.
- **[A, H]** Datenschutz-Folgenabschätzung (Art. 35) ist Pflicht, weil besondere Kategorien umfangreich und für die ganze Bevölkerung verarbeitet werden. Früh beginnen und mit der Architektur fortschreiben, weil sie Designentscheidungen ändern kann.
- **[H]** Datenschutz durch Technikgestaltung (Art. 25): nur nötige Metadaten, Löschfristen technisch umsetzen, Pseudonyme statt Identifikatoren; keine Echtdaten in Entwicklung und Test; Protokolle ohne Inhalte und personenbezogene Daten.
- **[B]** Löschkonzept anwenden, Verzeichnis der Verarbeitungstätigkeiten, Datenpannen binnen 72 Stunden melden (Art. 33), Betrieb in der EU.

**Steuergeheimnis und andere besondere Geheimnisse**

- **[S]** Neben dem Steuergeheimnis (§ 30 AO) gelten Sozialgeheimnis (§ 35 SGB I, §§ 67 ff. SGB X), Privatgeheimnisse (§ 203 StGB) und weiteres Fachrecht, je nach Absender. Die Absender schützen sie auch in den eigenen Systemen.
- **[H, B]** Nur Personen mit Zugriff auf Produktivdaten einsetzen, die zur Wahrung dieser Geheimnisse verpflichtet sind (§ 30 Abs. 9 AO für Auftragsverarbeiter; ggf. förmliche Verpflichtung). Das gilt auch bei Ende-zu-Ende-Verschlüsselung, weil der Betreiber die Metadaten sieht.
- **[H]** Verschlüsselte Übermittlung (§ 87a Abs. 1 Satz 3 AO); Benachrichtigungen per E-Mail oder Push technisch ohne Inhalte und ohne Hinweis auf die absendende Fachbehörde.

**Barrierefreiheit**

- **[H]** Alle Postfach-Zugänge (Web, Apps) barrierefrei nach BGG § 12a und BITV 2.0 (EN 301 549, WCAG 2.1 AA) ab dem ersten Entwurf, auch die Abläufe rund um Schlüssel, weil Fehler dort zu Datenverlust führen. Prüfungen in der Pipeline, BITV-Test vor Veröffentlichung, Tests mit Menschen mit Behinderungen; SDKs so gestalten, dass Dritte barrierefreie Clients bauen können.
- **[B]** Erklärung zur Barrierefreiheit mit Feedback-Möglichkeit, Informationen in Leichter Sprache und Gebärdensprache (§ 4 BITV 2.0). Betreiben Länder eigene Zugänge, gelten deren Landesgesetze.
- **[S]** Barrierefreie Nachrichten und Anhänge, gefordert über die Anschlussbedingungen **[A]**, weil der Betreiber Ende-zu-Ende-verschlüsselte Inhalte nicht prüfen kann.

**Interoperabilität in der EU**

- **[H, B]** Notifizierte eIDs anderer Mitgliedstaaten (Art. 6 eIDAS) und EUDI-Wallets (Art. 5f eIDAS) akzeptieren, weil die d-box ab Vertrauensniveau substanziell sonst Bürgerinnen, Bürger und Unternehmen aus anderen Mitgliedstaaten aussperrt.
- **[A, S]** Grenzüberschreitende Nutzung nach der Single-Digital-Gateway-Verordnung (VO (EU) 2018/1724): Verfahren aus deren Anhang II müssen für Nutzende aus anderen Mitgliedstaaten online zugänglich sein, Erläuterungen auch in einer weiteren verbreiteten Amtssprache der EU.
- **[A, H]** Interoperabilitätsbewertung nach dem Interoperable Europe Act (VO (EU) 2024/903) prüfen, wenn Anforderungen der d-box grenzüberschreitende digitale öffentliche Dienste berühren; Systeme anderer Mitgliedstaaten anbinden, ohne die Ende-zu-Ende-Verschlüsselung aufzubrechen.

**Aufbewahrung und Beweiswerterhaltung**

- **[A]** Rolle der d-box festlegen: Übermittlungsweg, nicht Akte oder Archiv. Aufbewahrungs- und Löschfristen im Postfach regeln, weil Nutzende Nachrichten sonst unbegrenzt beim Betreiber lagern oder zu früh verlieren.
- **[S]** Nachrichten und Quittungen in E-Akte oder Fachverfahren übernehmen (§ 6 EGovG) und dort nach Fachrecht aufbewahren und den Archiven anbieten (§ 5 BArchG, Landesarchivgesetze).
- **[H]** Export von Nachrichten mit Quittungen und Signaturen in maschinenlesbarer Form für Absender und Nutzende, weil der Beweis der Bekanntgabe die Lebensdauer des Postfachs überdauern muss.
- **[H, B]** Beweiswert über die Aufbewahrungsdauer erhalten, z. B. nach BSI TR-ESOR mit Nachsignatur, weil Signaturverfahren mit der Zeit schwächer werden; auch quantensicher (siehe IT-Sicherheit).

**Lebenszyklus des Postfachs**

- **[A]** Regeln für Eröffnung, Nutzungspflicht oder Einwilligung, Kündigung und Schließung sowie für Tod, rechtliche Betreuung, Vertretung, Insolvenz, Auflösung und Umfirmierung von Organisationen und den Wechsel von Vertretungsberechtigten. Ohne diese Regeln landen Bescheide in verwaisten Postfächern oder bei den falschen Personen, und die Bekanntgabe ist unwirksam.
- **[H]** Status des Postfachs (aktiv, gesperrt, geschlossen) für Absender abfragbar, Übergabe an Erben, Betreuende oder Rechtsnachfolger, Sperre mit Rückfall auf Papier.
- **[S]** Vor dem Versand prüfen, ob das Postfach aktiv ist, und sonst auf einem anderen Weg übermitteln.
- **[B]** Prozesse im Service-Desk für Nachweise (z. B. Sterbeurkunde, Betreuerausweis, Registerauszug) und für die Sperre und Übergabe von Postfächern.

**Betrieb**

- **[H]** Betriebsfähigkeit als Abnahmekriterium: Monitoring, Konfiguration und Deployment als Code, Updates ohne Ausfall, dieselbe Software bei mehreren Betreibern mit verbindlichen Sicherheitseinstellungen; Schnittstellen nach offenen Standards und Beschlüssen des IT-Planungsrats, versioniert und abwärtskompatibel.
- **[B]** Betriebs- und Notfallkonzept (BSI-Standard 200-4) mit hoher Verfügbarkeit, Vereinbarungen mit angebundenen Behörden über Verfügbarkeit, Wartung, Support und Eskalation.
- **[H, B]** Quittungen und Ausfallzeiten beweissicher erzeugen und aufbewahren, weil sie Bekanntgabe, Zustellung und Fristen belegen (auch für Wiedereinsetzung in den vorigen Stand).
- **[B]** Service-Desk für Personen, Organisationen und Behörden, besonders bei Schlüsselverlust und Wiederherstellung; Rückfall auf Papier für Ausnahmen.
- **[A]** Governance: Anschlussbedingungen für Absender und Zugänge, bei mehreren Betreibern auch deren Zulassung und Audits, rechtliche Grundlage der Zusammenarbeit von Bund und Ländern (Art. 91c GG, IT-Staatsvertrag).
- **[S]** Vertrauensniveau und Übermittlungsart (Bekanntgabe, förmliche Zustellung) je Nachricht festlegen, weil nur das Fachrecht sie bestimmt.

**Vergabe**

- **[A]** Wirtschaftlichkeitsuntersuchung (§ 7 BHO) vor der Wahl des Wegs: Inhouse-Vergabe (§ 108 GWB), Zusammenarbeit von Bund und Ländern (§ 108 Abs. 6 GWB) oder EU-weite Ausschreibung nach GWB/VgV.
- **[A]** Lose bilden (§ 97 Abs. 4 GWB), Verträge nach EVB-IT mit Abnahmekriterien, Abhängigkeit von einzelnen Anbietern vermeiden, weil die d-box langfristig Basisinfrastruktur ist. Nutzungsrechte an Quellcode und Veröffentlichung als Open Source (z. B. auf openCode) sichern, weil Länder und Kommunen die Software betreiben und weiterentwickeln sollen.
- **[A]** Anforderungen aus allen Abschnitten in die Leistungsbeschreibung aufnehmen, u. a. DIN SPEC 66336, IT-Architekturrichtlinie, TR-03185, SBOM und CBOM, quantensichere Verfahren und Krypto-Agilität nach TR-02102, Geheimnisschutz und Barrierefreiheit (§ 121 Abs. 2 GWB); Mitwirkung bei Audits und Penetrationstests festschreiben.
