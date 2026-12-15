# MLS (Messaging Layer Security): Protokoll-Grundlagen

Stand: 2026-12-15. Ziel: Grundlagen von MLS als Kandidat für Ende-zu-Ende-Verschlüsselung bis zur Organisationsgrenze bzw. zum Endgerät der Bürger:in in der d-box.

Belegstufen: ohne Marker = Primärquelle (RFC/Spec) im Volltext bzw. in den genannten Abschnitten geprüft; `[Indiz]` = Sekundärquelle, Herstellerangabe oder Schlussfolgerung; `[Annahme]` = ohne Beleg. Quellenkürzel siehe `Hauptquellen` am Ende. Hinweis zur Prüftiefe: Die RFC-Texte wurden abschnittsweise ausgewertet, nicht jeder Abschnitt wortgetreu gelesen; Abschnittsnummern stehen in Klammern.

## 1. Standards und Stand

| Dokument | Status (Stand 2026-12) | Inhalt | Quelle |
|---|---|---|---|
| RFC 9420 | Proposed Standard, Juli 2023 | MLS-Protokoll (Version 1.0) | [R9420], [DT-WG] |
| RFC 9750 | Informational, April 2025 | MLS-Architektur (Rollen AS/DS, Betriebs- und Sicherheitsaspekte) | [R9750], [DT-WG] |
| draft-ietf-mls-extensions-11 | Entwurf (Standards Track geplant), Stand 2026-11-02, kein RFC | Safe Application Interface, AppDataUpdate, AppEphemeral, AppAck, SelfRemove, Last-Resort-KeyPackages, Multi-Credentials | [DT-EXT] |
| draft-ietf-mls-pq-ciphersuites-08 | Bei der IESG eingereicht (IESG Evaluation), kein RFC | Cipher Suites mit ML-KEM, auch hybrid | [DT-WG], [DT-PQ] |
| draft-ietf-mls-ratchet-tree-options-02, -targeted-messages-02, -virtual-clients-02 | WG-Dokumente, Entwürfe | Übertragung des Ratchet Tree; gezielte Nachrichten; virtuelle Clients | [DT-WG] |
| draft-ietf-mls-partial-02, -combiner-02, -federation-03 | Entwürfe, abgelaufen (expired) | Partial MLS; PQ-Combiner; Föderation | [DT-WG] |

Offen: Inhalt der Drafts außer `mls-extensions` und `pq-ciphersuites` wurde nur anhand von Titel und Status aus der WG-Liste übernommen. Der Draftstatus kann sich kurzfristig ändern.

## 2. Ziele und Sicherheitseigenschaften

- Ziel: effiziente asynchrone Gruppenschlüsselvereinbarung mit Forward Secrecy (FS) für Gruppen von zwei bis zu tausenden Mitgliedern; Kosten wachsen logarithmisch mit der Gruppengröße (Abstract, 1) [R9420].
- Forward Secrecy: entsteht durch Löschen alter privater Baumschlüssel zwischen Epochen und alter Nachrichtenschlüssel innerhalb einer Epoche (16.6) [R9420].
- Post-Compromise Security (PCS): entsteht, wenn Mitglieder ihre Leaf-Schlüssel regelmäßig aktualisieren; wirksam, sobald andere den Commit verarbeiten (16.6) [R9420]. Aktualisierungen sollen im Maßstab "Stunden oder Tage, nicht Millisekunden" erfolgen (3.2) [R9420].
- Authentizität: verschlüsselte Nachrichten sind per AEAD unter gruppenabgeleiteten Schlüsseln an die Gruppe gebunden; die Absenderauthentizität kommt aus Signaturen je Nachricht (16.5) [R9420]. Ein kompromittierter Signaturschlüssel erlaubt Imitation, auch über External Commits (16.5) [R9420].
- Gruppenmitgliedschaft: Neue Mitglieder können Nachrichten vor ihrem Beitritt nicht lesen (3.2) [R9420]. Entfernte Mitglieder werden durch frischen Entropie-Eintrag im Commit ausgeschlossen (3.2) [R9420].
- Keine Deniability-Aussage: MLS erhebt keine Anspruch auf Abstreitbarkeit (8.2.3) [R9750].
- Zugriffskontrolle ist nicht Teil von MLS: Jedes Mitglied kann grundsätzlich Add/Remove vorschlagen; Richtlinien müssen die Anwendung bzw. AS/DS setzen (3.5, 6.4 [R9750]; 3.2, 16.11 [R9420]).

## 3. Bausteine

- Client: MLS arbeitet mit Clients (Gerät/Installation), nicht mit Nutzer:innen; ein Client besteht aus Identität, Verschlüsselungs- und Signaturschlüssel (2, 3.7) [R9750].
- KeyPackage: signiertes Objekt mit Identität (Credential), Capabilities, Lifetime und HPKE-Public-Key, über das ein Client auch offline hinzugefügt werden kann (2, 7.2; 5.1 [R9750]) [R9420]. KeyPackages sind für die Einmalverwendung gedacht; ein "Last Resort"-KeyPackage ist Rückfall und soll vermieden werden (5.1 [R9750]; 16.8 [R9420]).
- Proposal: Änderungsvorschlag (Standardtypen: add, update, remove, psk, reinit, external_init, group_context_extensions); wirksam erst nach Commit (3.2, 7.2) [R9420].
- Commit: wendet eine Menge von Proposals an und startet die nächste Epoche; enthält i. d. R. einen UpdatePath mit neuen Schlüsseln (3, 7.4) [R9420].
- Welcome: gibt neuen Mitgliedern den Zustand der Beitritts-Epoche, direkt an die Hinzugefügten gesendet (3.1, 3.2) [R9420]. Welcomes müssen zum "gewinnenden" Commit gehören, sonst droht ein Fork (5.2.3) [R9750].
- Epoche: Die Gruppenhistorie ist eine lineare Folge von Epochen; jede hat eigenen Ratchet Tree und Secret Tree (3, 3.1) [R9420]. Epochen lassen sich über Resumption-PSKs für Reinit/Branch verknüpfen (3.4) [R9420].
- Ratchet Tree / TreeKEM: perfekter Binärbaum mit 2^d Leaves, jedes Mitglied hält ein Leaf; privater Knotenschlüssel ist nur Mitgliedern im Teilbaum bekannt (Tree Invariant, 4.1, 4.2, 16.2) [R9420]. Ein Commit verschlüsselt Pfadgeheimnisse an die Resolution der Copath-Kinder (7.4, 7.5) [R9420].
- External Join / External Commit: Nicht-Mitglieder können über ein veröffentlichtes GroupInfo beitreten (3.3) [R9420]; der Missbrauch dieses Wegs bei Desynchronisation ist ein dokumentiertes Risiko (5.3) [R9750].
- Credentials: `basic` (anwendungsdefinierte Identität) und `X.509`-Zertifikatskette (5.3) [R9420]. RFC 9750 empfiehlt Typen mit starker kryptografischer Bindung wie X.509 gegenüber `basic` (8.4.2) [R9750].
- Nachrichtenrahmen: `PrivateMessage` (signiert und verschlüsselt) ist für Anwendungsnachrichten vorgeschrieben ("MUST"); `PublicMessage` (signiert, nicht verschlüsselt, mit Membership-Tag) (6.2, 6.3) [R9420].
- Cipher Suites: je Gruppe eine Suite aus HPKE-KEM/KDF/AEAD, Hash, MAC, Signatur (5.1) [R9420]. Registriert sind 0x0001 bis 0x0007: X25519/P-256/X448/P-521/P-384 mit AES-GCM oder ChaCha20-Poly1305 und Ed25519/ECDSA/Ed448. Pflicht für MLS 1.0: `MLS_128_DHKEMX25519_AES128GCM_SHA256_Ed25519` (0x0001) (17.1) [R9420].
- Post-Quantum: Entwurf registriert ML-KEM-basierte und hybride Suiten, mit klassischen oder ML-DSA-Signaturen [DT-PQ]. Konkrete Suite-Werte ändern sich zwischen Revisionen (Revisionen -03 bis -06 unterscheiden sich laut Suchergebnis; aktuell -08), vor Verwendung am aktuellen Draft prüfen [DT-PQ] `[Indiz]`.

## 4. Rollen: Authentication Service (AS) und Delivery Service (DS)

Beide Dienste sind abstrakt; sie können zentral, föderiert, Peer-to-Peer oder teils manuell sein (2.2) [R9750].

| | Authentication Service (AS) | Delivery Service (DS) |
|---|---|---|
| Aufgabe | Credentials ausstellen/prüfen, Identität an Signaturschlüssel binden; prüfen, ob zwei Credentials derselbe Client sind; optional Widerruf (4, 7) [R9750] | Verzeichnis für KeyPackages (Abruf verbraucht sie), Weiterleitung von Gruppennachrichten und Welcomes; optional GroupInfo, PSKs (5, 7) [R9750] |
| Vertrauensannahme | "trusted" bzw. stark vertraut (5.3.1 [R9420]; 4 [R9750]) | "largely untrusted", muss nur zuverlässig zustellen (3) [R9420] |
| Kompromittierung | Schwerwiegender: kann beliebige Schlüssel an Identitäten binden, imitieren, Gruppen beitreten (16.10 [R9420]; 4, 8.4.3 [R9750]). Gegenmittel: Key Transparency/CONIKS, HSM für Root-Keys (8.4.3 [R9750]) | Kann Nachrichten nicht fälschen und den Gruppenschlüssel nicht gewinnen, aber verzögern, verwerfen, blockieren und beeinflussen, welcher konkurrierende Commit gilt; mit kompromittiertem Mitglied kann PCS ausgehebelt werden (16.9 [R9420]; 5 [R9750]) |

Was sieht der DS bzw. ein Beobachter (Metadaten):
- Nicht geschützt: KeyPackages, GroupInfo, unverschlüsselter Teil von Welcome, öffentliche Proposals/Commits, unverschlüsselte Header von PrivateMessage, Längen von Welcome/PrivateMessage (16.4) [R9420].
- Ableitbar: Group-ID, Epoche und Häufigkeit der Epochenwechsel, Nachrichtenhäufigkeit, Gruppenerweiterungen, Mitgliedschaft (16.4) [R9420]. Welcomes enthalten Hashes der KeyPackages; ein Beobachter mit KeyPackage-Pool kann neue Mitglieder zuordnen (16.4.3) [R9420].
- Header-Metadaten: opake group_id, Epochennummer, Nachrichtentyp (8.1) [R9750]. Werden Handshake-Nachrichten als `PublicMessage` gesendet, sind Gruppenstruktur, Mitglieder und Credentials sichtbar; verschlüsselte Handshakes schützen mehr (6.4, 8.1.2) [R9750].
- Transport: IP-Adressen, ggf. MAC-Adressen; Push-Dienste zeigen, welche Geräte wann Nachrichten erhalten; kein MLS-Mechanismus verhindert Korrelation (8.4.1.1, 8.4.2.1) [R9750].
- Inhalte (Anwendungsnachrichten) sieht der DS nicht, sofern `PrivateMessage` genutzt wird (6.3 [R9420]; 5 [R9750]).
- Identifizierende Credentials (z. B. an E-Mail gebunden) verraten mehr; Pseudonyme und häufige Schlüsselrotation reduzieren das (16.4) [R9420].
- Padding und anonymer Fanout können Leckage mindern (8.2.1, 8.4.2.1) [R9750].

Relevanz d-box: Bei einem zentralen Postfachbetreiber als DS wäre dieser Metadaten-Beobachter. Ob und wie das akzeptabel ist, ist eine Anwendungsentscheidung `[Annahme]` (nicht aus den RFCs ableitbar).

## 5. Skalierung und Gruppengröße

- Verschlüsseln an alle außer einem Mitglied braucht etwa log(N) statt N-1 Ciphertexte (1, 4, 16.2) [R9420].
- Größenangabe RFC 9420: "zwei bis tausende" (Abstract) [R9420]. RFC 9750 nennt in 2.1 "hunderttausende" und in 6 als Ziel "zehntausende"; dieselben Garantien unabhängig von der Größe (2.1, 6) [R9750]. Die Angaben sind nicht deckungsgleich; belastbare Obergrenzen sind aus den RFCs nicht ableitbar `[Indiz]`.
- Auslieferung per Client-Fanout, Server-Fanout oder beides (5.2) [R9750].
- Für d-box (typisch Gruppe aus einer Bürger:in und einer Behörde bzw. deren Geräten) ist Größe vermutlich unkritisch `[Annahme]`.

## 6. Asynchronität und Offline-Mitglieder

- Kein gleichzeitiges Online-Sein nötig: Hinzufügen per KeyPackage, Updates, Nachrichten ohne Warten auf andere (3.2 [R9420]; 5.1, 6.3 [R9750]).
- Reihenfolge: DS mit Ordnungspunkt (strongly consistent) oder Clients lösen konkurrierende Commits deterministisch (eventually consistent) (5.2.1, 5.2.2) [R9750].
- Offline-Mitglieder behalten alte Schlüssel und schwächen FS/PCS; Anwendungen sollen Updates verlangen und zu lange inaktive Mitglieder entfernen (16.6 [R9420]; 8.2.2 [R9750]).
- Updates "SHOULD" regelmäßig gesendet werden; inaktive Mitglieder sollen irgendwann entfernt werden (3.2) [R9420].
- Zeitsynchronisation der Clients ist für Lifetime-Prüfungen erwünscht (7.3) [R9420].

## 7. Bekannte Einschränkungen und Angriffsflächen

- Kein eingebautes Berechtigungsmodell; AS/DS-Richtlinien nötig (16.11 [R9420]; 3.5 [R9750]).
- AS-Kompromittierung ist der schwerste Fall (16.10) [R9420].
- DS kann verzögern/verwerfen/blockieren; Verlusterkennung (außer Generationszähler) ist Sache der Anwendung (16.9) [R9420]. Die Erweiterung AppAck im Draft adressiert Erkennung verlorener Nachrichten [DT-EXT].
- Gruppen-Fragmentierung durch böswillige Insider mit ungültigem UpdatePath; Offline-Mitglieder können ausgesperrt werden (Rejoin per External Commit oder Reinit nötig); Gegenmaßnahme: Fehlerberichte und Bestätigungen (16.12) [R9420]. Fork-Risiko bei Desynchronisation (5.3) [R9750].
- Verzögerte Updates verlängern das Fenster, in dem ein kompromittierter Client mitlesen kann; PCS ist bei aktivem Angreifer mit Signaturschlüssel begrenzt (8.2.2, 8.3.2, 8.3.3) [R9750].
- Signaturschlüssel getrennt und möglichst in Hardware/HSM halten, nach Verdacht rotieren (8.3.3, 8.3.4) [R9750].
- KeyPackage-Wiederverwendung ermöglicht Replay; Last-Resort-KeyPackages erhöhen das Risiko, Rate-Limits empfohlen (16.8) [R9420].
- Multi-Device: Jedes Gerät tritt als eigener Client bei und erhält nicht automatisch die Historie; Wiederherstellung der Historie außerhalb von MLS kann FS/PCS schwächen (6.7) [R9750]. Geteilter Client-Zustand verbessert Privatsphäre, birgt aber Synchronisations- und Lockout-Risiken (8.2.4) [R9750]. Entwurf `virtual-clients` adressiert Multi-Device [DT-WG] (Inhalt nicht geprüft).
- Zustandsverlust: Client kann als neues Mitglied beitreten und alten Zustand entfernen; Nachrichten gehen dadurch nicht zurück (6.6) [R9750]. Schlüssel-Backup/Recovery ist im Protokoll nicht gelöst; für d-box relevant `[Annahme]`.
- Transport: MLS schützt auf Nachrichtenebene, ein Beobachter erfährt dennoch Gruppenzustand/Mitgliedschaft und kann Nachrichten unterdrücken; sicherer Transport (TLS/QUIC) wird empfohlen (16.1) [R9420].
- Standardisierungsstand: Erweiterungen (`mls-extensions`) sind noch Entwurf; Interoperabilität über Basis-RFC 9420 hinaus ist daher begrenzt `[Indiz]`.

## 8. Kurzvergleich

| Protokoll | Kernaussage | Quelle |
|---|---|---|
| MLS | Gruppen-AKE mit Baum; FS und PCS, Kosten O(log n) für Updates | [R9420] |
| Signal (Double Ratchet) | Sitzung zwischen zwei Parteien; FS und Break-in-Recovery durch Hash- und DH-Ratchet; Gruppen werden nicht in der Spezifikation behandelt | [SIG-DR] |
| Signal-Gruppen (Sender Keys) | Je Absender ein Sender-Key; RFC 9420 nennt, dass bei Sender-Key-Ansätzen PCS schlecht skaliert (1). Details der Signal-Gruppenimplementierung nicht geprüft | [R9420] (nur dieser Satz), sonst `[Annahme]` |
| Olm (Matrix) | 1:1-Kanal auf Double-Ratchet-Basis; in Matrix zum Verteilen von Megolm-Schlüsseln genutzt | [MEGOLM] (Nennung als Kanal); Olm-Spec nicht selbst geprüft `[Indiz]` |
| Megolm (Matrix) | Gruppen-Ratchet je Absender; nur partielle FS, keine Backward Secrecy (kein PCS); Schlüsselverteilung an neue Mitglieder über sicheren 1:1-Kanal; Replay möglich; Transkript-Konsistenz offen | [MEGOLM] |
| PGP / S/MIME | Statische Langzeitschlüssel, Nachrichtenverschlüsselung an Empfängerschlüssel; keine Ratchets, daher keine FS/PCS im Protokollkern | `[Annahme]` (RFCs 9580 bzw. 8551 nicht geprüft) |

Einordnung `[Indiz]`: MLS bietet gegenüber Sender-Key-Ansätzen (Megolm) PCS auch für Gruppen und gegenüber PGP/S/MIME FS; der Preis sind die Infrastrukturrollen AS/DS und die Pflege von Epochen und KeyPackages. Dass MLS für den Fall "Bürger:in und Behörde" besser passt als 1:1-Ratchets, ist nicht belegt `[Annahme]`.

## 9. Offene Punkte

- Ausführliche Prüfung von RFC 9420 Abschnitte 8 bis 15 (Schlüsselplan, Gruppenerstellung, Wire-Format) sowie 7.6 ff. nicht erfolgt.
- Konkrete Obergrenzen der Gruppengröße und Performance-Messungen fehlen.
- Olm-Spezifikation, Signal-Gruppenprotokoll, RFC 9580 (OpenPGP) und RFC 8551 (S/MIME) nicht selbst geprüft.
- Eignung für eine zentrale Behördenorganisation (Organisationsgrenze statt Einzelgerät, Rollen- und Vertreterkonzepte, Archivierung/Aufbewahrungspflichten) wird in den Quellen nicht behandelt.
- Reife und Verfügbarkeit von Bibliotheken/Implementierungen nicht untersucht.

## Hauptquellen

| Kürzel | Link | Abrufdatum | Belegstufe |
|---|---|---|---|
| R9420 | https://www.rfc-editor.org/rfc/rfc9420.txt | 2026-12-15 | Primärquelle, abschnittsweise ausgewertet (Abschnitte 1-7.5, 16, 17.1) |
| R9750 | https://www.rfc-editor.org/rfc/rfc9750.txt | 2026-12-15 | Primärquelle, Abschnitte 2-8.4.3.1 ausgewertet |
| DT-WG | https://datatracker.ietf.org/wg/mls/documents/ | 2026-12-15 | Primärquelle (Statusliste) |
| DT-EXT | https://datatracker.ietf.org/doc/draft-ietf-mls-extensions/ | 2026-12-15 | Primärquelle (Statusseite, Abstract); Draft selbst nicht im Volltext |
| DT-PQ | https://datatracker.ietf.org/doc/draft-ietf-mls-pq-ciphersuites/ | 2026-12-15 | Statusseite; Inhaltsangabe stammt aus Websuche-Ergebnis zu Revision -06, `[Indiz]` |
| SIG-DR | https://signal.org/docs/specifications/doubleratchet/ | 2026-12-15 | Primärquelle (Spezifikation), Zusammenfassung |
| MEGOLM | https://gitlab.matrix.org/matrix-org/olm/-/raw/master/docs/megolm.md | 2026-12-15 | Primärquelle (Spezifikation), Zusammenfassung |
