# Kontext (C4 Ebene 1)

Verallgemeinerte Sicht auf Grundlage der [Komponentenübersicht](Komponentenuebersicht.md): die d-box als ein System, darum die Nutzergruppen, die infrastrukturnutzenden Systeme und die unterstützenden externen Systeme. Fachverfahren werden von Mitarbeiter:innen der Organisationen und Sachbearbeiter:innen der Behörden genutzt, Fachportale von Privatpersonen; diese Beziehungen sind zur Übersicht nicht eingezeichnet. Der Aufbau im Inneren folgt in [container.md](container.md).

```mermaid
C4Context
    title d-box: System Context

    Person(org, "Mitarbeiter:in, Organisation", "Unternehmen, Vereine")
    Person(person, "Privatperson")
    Person(behoerde, "Sachbearbeiter:in, Behörde", "auch Justiz")

    System_Ext(backend_dez, "Dezentrale Postfach-Backends")
    System(dbox, "d-box", "Postfach-Zugang, SDK, Postfach-Backend")
    System_Ext(fach, "Fachverfahren und Fachportale", "nutzen das SDK")

    System_Ext(idp, "ID-Provider", "BundID, MUK, eID")
    System_Ext(dienste, "Externe Dienste", "Zeitstempel, Push, E-Mail")
    System_Ext(fremd, "Fremd- und Altsysteme", "EGVP, ZBP")

    Rel(person, dbox, "nutzt", "P5")
    Rel(org, dbox, "nutzt", "P5")
    Rel(behoerde, dbox, "nutzt", "P5")
    Rel(behoerde, fach, "nutzt")
    Rel(fach, dbox, "nutzen", "B1, P6", "", $offsetX="-10", $offsetY="10")
    BiRel(dbox, backend_dez, "Föderation", "I5", "", $offsetX="-30", $offsetY="10")
    Rel(dbox, idp, "Authentisierung", "P2")
    Rel(dbox, dienste, "Quittung, Benachrichtigung", "Ü4, P1")
    BiRel(dbox, fremd, "Konverter, Fassade", "Ü5")

    UpdateLayoutConfig($c4ShapeInRow="3", $c4BoundaryInRow="1")
```

## Offene Punkte

- Verschlüsselung: Nachrichten und Anhänge werden im Client (SDK) Ende-zu-Ende-verschlüsselt, das Backend speichert nur Chiffrat. Offen ist, welche Metadaten (Raummitgliedschaften, MXIDs, Profileinträge) unverschlüsselt bleiben (`Ü2`).
- Weitere externe Systeme aus der Komponentenübersicht sind hier zur Vereinfachung weggelassen: PKI, Siegeldienst, Wallet-Adapter/ZID, Malware-Scanner, FöPD.
