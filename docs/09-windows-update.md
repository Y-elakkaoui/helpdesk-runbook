# 09 Windows-Update schlägt fehl

**Symptom:** Das Update bricht mit einem Fehlercode ab, bleibt bei einem Prozentwert hängen oder wird immer wieder angeboten.

## Zuerst fragen

- Welcher Fehlercode steht dort (zum Beispiel `0x80070002`)? Aufschreiben.
- Wie viel Platz ist frei? ([06](06-festplatte-voll.md))
- Wann wurde zuletzt neu gestartet?
- Wird der PC zentral verwaltet (WSUS, Intune)? Dann entscheidet der Administrator, nicht der Nutzer.

## Schritte

1. Mindestens 10 GB Platz freimachen und neu starten. Das behebt viele Fälle.
2. Erneut suchen: Einstellungen, Windows Update.
3. Hilft das nicht: Skript unten ausführen. Es stoppt die Update-Dienste, benennt die Zwischenspeicher `SoftwareDistribution` und `catroot2` um (nicht löschen, damit man zurückgehen kann) und startet die Dienste wieder.
4. Neu starten und erneut nach Updates suchen.
5. Systemdateien prüfen, in einer Eingabeaufforderung als Administrator:

```powershell
sfc /scannow
DISM /Online /Cleanup-Image /RestoreHealth
```

6. Fehlercode und Ergebnis im Ticket vermerken.

## Skript

[Repair-WindowsUpdate.ps1](../scripts/Repair-WindowsUpdate.ps1) als Administrator ausführen. Mit `-WhatIf` zeigt es vorher, was es tun würde. Die Dienste werden auch bei einem Fehler wieder gestartet.

```powershell
.\scripts\Repair-WindowsUpdate.ps1 -WhatIf
.\scripts\Repair-WindowsUpdate.ps1
```

## Eskalieren, wenn

- derselbe Fehlercode nach den Schritten wiederkommt,
- `DISM` oder `sfc` Fehler nennen, die sie nicht beheben können (dann oft Neuaufsetzen),
- der PC zentral verwaltet wird.
