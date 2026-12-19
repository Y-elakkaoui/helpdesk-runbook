# 01 Drucker druckt nicht

**Symptom:** Der Auftrag bleibt in der Warteschlange, der Drucker steht auf „offline“ oder es kommt nichts heraus.

## Zuerst fragen

- Betrifft es nur ein Programm oder alle?
- Druckt ein Kollege auf demselben Drucker? (Ja: Problem am PC. Nein: Drucker oder Netz.)
- USB- oder Netzwerkdrucker?
- Was zeigt das Display am Drucker? Seit wann? Wurde etwas geändert (Update, neuer Treiber)?

## Schritte

1. Drucker eingeschaltet? Papier, Toner, Papierstau? Meldung am Display lesen.
2. Netzwerkdrucker: `ping <IP-Adresse des Druckers>`. Keine Antwort: Kabel oder WLAN des Druckers prüfen.
3. Warteschlange öffnen (Einstellungen, Drucker, Druckwarteschlange) und den hängenden Auftrag abbrechen.
4. Steht der Auftrag auf „wird gelöscht“ und bleibt: Skript unten ausführen.
5. Prüfen, ob „Drucker offline verwenden“ aktiv ist (Menü Drucker in der Warteschlange) und ob der richtige Drucker als Standard gesetzt ist.
6. Treiber erneuern: Drucker entfernen, neu hinzufügen, Testseite drucken.

## Skript

[Reset-PrintSpooler.ps1](../scripts/Reset-PrintSpooler.ps1) stoppt den Druckspooler, leert die Warteschlange und startet ihn neu. Als Administrator ausführen. Mit `-WhatIf` zeigt es vorher, was es tun würde.

```powershell
.\scripts\Reset-PrintSpooler.ps1 -WhatIf
.\scripts\Reset-PrintSpooler.ps1
```

## Eskalieren, wenn

- der Drucker einen Hardwarefehler meldet (Fehlercode notieren),
- mehrere Nutzer betroffen sind (Druckserver oder Drucker selbst),
- der Treiber nur durch einen Administrator verteilt werden darf.
