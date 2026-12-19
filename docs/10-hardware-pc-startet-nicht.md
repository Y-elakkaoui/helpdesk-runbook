# 10 Hardware: PC startet nicht oder meldet Fehler

**Symptom:** Kein Bild, der PC bleibt aus, er piept, die Festplatte klackert oder der Akku hält nicht.

> Defekte Bauteile lassen sich **nicht per Fernwartung** tauschen. Der Support kann eingrenzen, was defekt ist, und das offen sagen.

## Zuerst fragen

- Leuchtet irgendeine LED? Hört man Lüfter oder Festplatte?
- Piept er? Wie oft, lang oder kurz?
- Passiert es nach einem Sturz, einem Stromausfall oder einem Update?
- Laptop: geht er mit Netzteil an?

## PC lässt sich nicht starten (ohne Skript)

1. **Strom:** Steckdose, Steckerleiste, Netzteil, bei Laptops ein anderes Netzteil. Netzstecker ziehen, 30 Sekunden den Einschalter drücken, wieder anschließen.
2. **Bild:** Monitorkabel prüfen, anderen Monitor oder Eingang testen. Läuft der PC, aber das Bild fehlt, ist es oft das Kabel.
3. **Peripherie abziehen:** USB-Sticks, Dockingstation, Drucker, zweiten Monitor. Ein defektes Gerät kann den Start blockieren.
4. **Pieptöne** notieren und beim Hersteller nachschlagen (Mainboard-Hersteller, Modell).
5. **Meldung beim Start** fotografieren (zum Beispiel „No boot device“ oder „Operating system not found“).
6. Hilft nichts: Gerät zur Reparatur einsenden. Die Seriennummer steht auf dem Gehäuse.

## PC läuft, aber Verdacht auf Hardware

Skript unten ausführen. Es zeigt Hersteller, Modell, **Seriennummer** (für die Garantie), Prozessor, Arbeitsspeicher, den **Gesundheitszustand der Datenträger** und, falls vorhanden, den Akku.

- Meldet ein Datenträger `Warning` oder `Unhealthy`: **sofort Daten sichern** und eskalieren. Die Festplatte kann bald ausfallen.
- Klackert die Platte, nicht weiter benutzen.

## Skript

[Get-HardwareInfo.ps1](../scripts/Get-HardwareInfo.ps1) liest nur Werte aus. Die Ausgabe lässt sich ins Ticket kopieren: `| clip`.

```powershell
.\scripts\Get-HardwareInfo.ps1 | clip
```

## Eskalieren, wenn

- ein Datenträger nicht `Healthy` meldet,
- der PC nach den Schritten nicht startet (Garantie oder Reparatur, Seriennummer bereithalten),
- Wasser, Sturz oder Brandgeruch im Spiel sind.
