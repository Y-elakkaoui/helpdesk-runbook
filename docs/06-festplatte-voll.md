# 06 Festplatte ist voll

**Symptom:** „Der Speicherplatz wird knapp“, Updates scheitern, Dateien lassen sich nicht speichern.

## Zuerst fragen

- Welches Laufwerk? Lokales C: oder ein Firmenlaufwerk?
- Was wurde zuletzt gespeichert (Videos, große Downloads, Projektdaten)?

## Schritte

1. Skript unten ausführen. Es zeigt zuerst den freien Platz und dann die größten Ordner.
2. Die üblichen Verdächtigen, von harmlos nach vorsichtig:
   - Papierkorb leeren
   - Ordner „Downloads“ durchsehen
   - Datenträgerbereinigung (`cleanmgr`): temporäre Dateien, Windows-Update-Reste
   - Ordner `Windows.old` nach einem großen Update (lässt sich über die Datenträgerbereinigung entfernen)
   - OneDrive: „Dateien bei Bedarf“ aktivieren, damit sie nicht lokal liegen
3. **Systemordner nicht von Hand löschen.** Dafür gibt es die Datenträgerbereinigung.
4. Dem Nutzer die größten Ordner zeigen. Was er behalten will, entscheidet er selbst, nicht der Support.
5. Danach den freien Platz erneut prüfen und im Ticket vermerken.

## Skript

[Find-LargeFolders.ps1](../scripts/Find-LargeFolders.ps1) listet die größten Ordner eines Pfades. Es löscht nichts. Bei großen Pfaden dauert es einige Minuten.

```powershell
.\scripts\Find-LargeFolders.ps1 -Path C:\Users -Top 10
```

## Eskalieren, wenn

- ein Firmenlaufwerk oder Server betroffen ist,
- die Daten wirklich gebraucht werden und mehr Speicher nötig ist,
- unklar ist, was ein großer Ordner ist.
