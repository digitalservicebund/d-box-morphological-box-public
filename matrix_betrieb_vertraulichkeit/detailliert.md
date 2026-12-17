# Matrix Betriebsmodell × Vertraulichkeit (detailliert)

Die Matrix kombiniert die drei Betriebsmodelle mit den drei Vertraulichkeitsstufen der [Kurzfassung](../vertraulichkeit/vertraulichkeit_kurzfassung.csv). Jede Zelle beschreibt, wer Inhalte lesen kann, wo die Metadaten liegen, welchen Funktionsumfang, Aufwand und welches Hauptrisiko die Kombination mit sich bringt.

> **Hinweis:** Die Vertraulichkeitsstufen, ihre Bewertungen (z. B. Funktionsumfang „voll“ oder „gering“) und weitere Zwischenstufen sind ausführlich in [vertraulichkeit/vertraulichkeit_stufen.csv](../vertraulichkeit/vertraulichkeit_stufen.csv) beschrieben. Die Matrix fasst sie nur für die drei Stufen der Kurzfassung zusammen.

<table>
  <thead>
    <tr>
      <th>Betriebsmodell / Verschlüsselung</th>
      <th>Transport- und Speicherverschlüsselung</th>
      <th>Ende-zu-Ende bis Organisationsgrenze</th>
      <th>Ende-zu-Ende bis Endgerät</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>Ein staatlicher Betreiber</th>
      <td>
        <ul>
          <li>Inhalt lesen: der Betreiber alle Inhalte aller Nutzenden, jede Organisation ihre eigenen Vorgänge</li>
          <li>Metadaten: alle Kommunikationsbeziehungen bei einem Betreiber</li>
          <li>Funktionsumfang: voll, inkl. Vertretung, Suche, Automatisierung, auf dem Server</li>
          <li>Aufwand: gering, Standardtechnik, schnellster Start und niedrigste Kosten</li>
          <li>Hauptrisiko: Angriff, Fehler oder Innentäter beim Betreiber legen die Inhalte aller Nutzenden offen (Kumulationseffekt)</li>
          <li>Einordnung: nicht empfohlen, Risiko bei sehr hohem Schutzbedarf zu groß</li>
          <li>Beispiele: BundID, ELSTER, Dänemark</li>
        </ul>
      </td>
      <td>
        <ul>
          <li>Inhalt lesen: der Betreiber nur Chiffrat, jede Organisation ihre eigenen Vorgänge nach Entschlüsselung an ihrer Grenze</li>
          <li>Metadaten: alle Kommunikationsbeziehungen bei einem Betreiber, mindestens bis zur empfangenden Organisation</li>
          <li>Funktionsumfang: voll, inkl. Vertretung, Suche, Automatisierung, über Systeme der Organisation</li>
          <li>Aufwand: sehr hoch, Ende-zu-Ende-fähige Clients für Privatpersonen und Komponente mit Schlüsseln in jeder Organisation, aber nur ein Backend ohne Föderation</li>
          <li>Hauptrisiko: Metadaten aller Nutzenden an einer Stelle, Schlüsselkomponenten in vielen Organisationen mit ungleichem Sicherheitsniveau</li>
          <li>Einordnung: schützt die Inhalte vor dem Betreiber bei vollem Funktionsumfang, die Metadaten aller Nutzenden bleiben aber an einer Stelle</li>
          <li>Beispiele: Gerichte gegenüber Mein Justizpostfach, Verschlüsselung endet an der Empfangskomponente [Indiz]</li>
        </ul>
      </td>
      <td>
        <ul>
          <li>Inhalt lesen: nur die Endgeräte der Beteiligten, die Organisation nicht automatisch</li>
          <li>Metadaten: alle Kommunikationsbeziehungen bei einem Betreiber</li>
          <li>Funktionsumfang: gering, Vertretung nur von Hand, kein Zugriff bei Ausfall aller Teilnehmenden, Übernahme in Fachverfahren und E-Akte nur von Hand</li>
          <li>Aufwand: hoch, Ende-zu-Ende-fähige Clients für Privatpersonen und Beschäftigte, nur ein Backend</li>
          <li>Hauptrisiko: Schlüsselverlust und fehlende Vertretung im Behördenalltag, Metadaten zentral</li>
          <li>Einordnung: stärkster Schutz der Inhalte bei einfachstem Betrieb, für den Massenverkehr der Verwaltung zu eingeschränkt</li>
          <li>Beispiele: Mein Justizpostfach mit Schlüsseldatei nur bei der Person</li>
        </ul>
      </td>
    </tr>
    <tr>
      <th>Staatlich-föderierter Verbund (Hybrid)</th>
      <td>
        <ul>
          <li>Inhalt lesen: jeder Betreiber die Inhalte seiner Teilnehmenden, jede Organisation ihre eigenen Vorgänge</li>
          <li>Metadaten: verteilt auf die Backends, Verzeichnis zentral</li>
          <li>Funktionsumfang: voll, inkl. Vertretung, Suche, Automatisierung</li>
          <li>Aufwand: mittel, Föderation, Verzeichnis und Abstimmung zwischen Betreibern, Standardtechnik bei der Verschlüsselung</li>
          <li>Hauptrisiko: Inhalte im Klartext bei mehreren Stellen, das schwächste Backend bestimmt das Niveau, Föderationsschnittstellen als Angriffsfläche</li>
          <li>Einordnung: nicht empfohlen, Risiko bei sehr hohem Schutzbedarf zu groß, dazu Mehraufwand der Föderation ohne Gewinn an Vertraulichkeit der Inhalte</li>
        </ul>
      </td>
      <td>
        <ul>
          <li>Inhalt lesen: die Betreiber nur Chiffrat, jede Organisation ihre eigenen Vorgänge nach Entschlüsselung an ihrer Grenze, mit eigenem Backend vollständig in eigener Hand</li>
          <li>Metadaten: verteilt, jeder Betreiber sieht die Beziehungen seiner Teilnehmenden</li>
          <li>Funktionsumfang: voll, inkl. Vertretung, Suche, Automatisierung, über Systeme der Organisation</li>
          <li>Aufwand: sehr hoch, höchster der Matrix: Ende-zu-Ende-fähige Clients, Komponente mit Schlüsseln in jeder Organisation, Föderation über Betreibergrenzen</li>
          <li>Hauptrisiko: Komplexität und langsamer Start, ungleiches Sicherheitsniveau der Schlüsselkomponenten und eigenen Backends</li>
          <li>Einordnung: schützt die Inhalte vor den Betreibern bei vollem Funktionsumfang und verteilt die Metadaten, verlangt aber den höchsten Aufwand</li>
          <li>Beispiele: ZaPuK-Zielbild mit technischem Nutzer mit Schlüsseln</li>
        </ul>
      </td>
      <td>
        <ul>
          <li>Inhalt lesen: nur die Endgeräte der Beteiligten, die Organisation nicht automatisch</li>
          <li>Metadaten: verteilt, jeder Betreiber sieht die Beziehungen seiner Teilnehmenden</li>
          <li>Funktionsumfang: gering, Vertretung nur von Hand, kein Zugriff bei Ausfall aller Teilnehmenden, Übernahme in Fachverfahren und E-Akte nur von Hand</li>
          <li>Aufwand: hoch, Ende-zu-Ende-fähige Clients für Privatpersonen und Beschäftigte, dazu Föderation</li>
          <li>Hauptrisiko: geringer Funktionsumfang im Behördenalltag, dazu Abstimmungsaufwand zwischen Betreibern</li>
          <li>Einordnung: stärkster Schutz der Inhalte und verteilte Metadaten, für den Massenverkehr der Verwaltung zu eingeschränkt</li>
          <li>Beispiele: ZaPuK-Zielbild für höchsten Schutzbedarf, Pilot Neo</li>
        </ul>
      </td>
    </tr>
    <tr>
      <th>Markt / Offener Betreiberverbund</th>
      <td>
        <ul>
          <li>Inhalt lesen: jeder private Anbieter die Inhalte seiner Kundinnen und Kunden</li>
          <li>Metadaten: bei den Anbietern und im zentralen Verzeichnis</li>
          <li>Funktionsumfang: voll, inkl. Vertretung, Suche, Automatisierung, dazu Zusatzfunktionen im Wettbewerb</li>
          <li>Aufwand: technisch gering, aber hoher Aufwand für Zulassung, Aufsicht und Verträge</li>
          <li>Hauptrisiko: kommerzielle Zweitverwertung, ungleiches Sicherheitsniveau, Marktaustritt eines Anbieters</li>
          <li>Einordnung: nicht empfohlen, Risiko auch mit strenger Zulassung und Aufsicht zu groß</li>
          <li>Beispiele: Norwegen [Indiz]</li>
        </ul>
      </td>
      <td>
        <ul>
          <li>Inhalt lesen: die Anbieter nur Chiffrat, jede Organisation ihre eigenen Vorgänge nach Entschlüsselung an ihrer Grenze</li>
          <li>Metadaten: bei den Anbietern und im zentralen Verzeichnis</li>
          <li>Funktionsumfang: voll, inkl. Vertretung, Suche, Automatisierung, über Systeme der Organisation</li>
          <li>Aufwand: sehr hoch, Ende-zu-Ende-fähige Clients aller Anbieter müssen zusammenarbeiten, Komponente mit Schlüsseln in jeder Organisation, Zulassung und Prüfung der Anbieter</li>
          <li>Hauptrisiko: Ende-zu-Ende-Verschlüsselung muss bei allen Anbietern gleich gut umgesetzt und laufend geprüft werden, Metadaten bei Privaten, kein tragfähiger Markt</li>
          <li>Einordnung: schützt die Inhalte vor den Anbietern, löst aber die Probleme des Marktmodells nicht</li>
          <li>Beispiele: TI-Messenger der gematik mit mehreren zugelassenen Anbietern [Annahme]</li>
        </ul>
      </td>
      <td>
        <ul>
          <li>Inhalt lesen: nur die Endgeräte der Beteiligten, die Organisation nicht automatisch</li>
          <li>Metadaten: bei den Anbietern und im zentralen Verzeichnis</li>
          <li>Funktionsumfang: gering, Vertretung nur von Hand, kein Zugriff bei Ausfall aller Teilnehmenden, Übernahme in Fachverfahren und E-Akte nur von Hand</li>
          <li>Aufwand: hoch, Ende-zu-Ende-fähige Clients aller Anbieter müssen zusammenarbeiten, Schlüssel müssen beim Anbieterwechsel mitgehen</li>
          <li>Hauptrisiko: geringer Funktionsumfang macht das Angebot unattraktiv und verschärft das Henne-Ei-Problem</li>
          <li>Einordnung: stärkster Schutz der Inhalte vor den Anbietern, aber kaum Geschäftsmodell für sie</li>
        </ul>
      </td>
    </tr>
  </tbody>
</table>
