# 05 PC ist langsam

**Symptom:** Programme starten spät, der PC hängt, der Lüfter läuft laut.

## Zuerst fragen

- Seit wann? Plötzlich oder schleichend?
- Alle Programme oder nur eines?
- Wann wurde zuletzt neu gestartet? (Viele Nutzer fahren nur den Deckel zu.)
- Laptop: am Netzteil oder im Akkubetrieb mit Energiesparmodus?

## Schritte

1. Neustart anbieten. Das behebt erstaunlich viele Fälle, vor allem bei langer Laufzeit.
2. Skript unten ausführen. Es zeigt Laufzeit, Prozessorlast, Arbeitsspeicher, freien Platz, die fünf größten Programme im Speicher und die Zahl der Autostart-Programme.
3. Auswerten:

| Auffälligkeit | Maßnahme |
|---|---|
| Laufzeit über 14 Tage | Neustart |
| Arbeitsspeicher über 85 % belegt | Unnötige Programme und Browser-Tabs schließen. Dauerhaft: mehr RAM, siehe Eskalieren |
| Weniger als 10 % Platz frei | [06 Festplatte voll](06-festplatte-voll.md) |
| Ein Programm belegt dauerhaft viel | Neu starten, aktualisieren. Prüfen, ob es ein Virenscan oder ein Update ist, dann abwarten |
| Sehr viele Autostart-Programme | Task-Manager, Reiter Autostart, Unnötiges deaktivieren |

4. Läuft im Hintergrund ein Windows-Update? Abwarten oder Neustart einplanen.
5. Verdacht auf Schadsoftware (unbekannte Prozesse, Pop-ups): Virenscan, bei Bestätigung eskalieren.
6. Bleibt es langsam: Zustand der Festplatte prüfen ([10 Hardware](10-hardware-pc-startet-nicht.md)). Eine alte HDD statt SSD ist oft die Ursache.

## Skript

[Get-SlowPcReport.ps1](../scripts/Get-SlowPcReport.ps1) liest nur Werte aus und ändert nichts.

```powershell
.\scripts\Get-SlowPcReport.ps1
```

## Eskalieren, wenn

- der Speicher dauerhaft voll ist und der PC aufgerüstet werden müsste,
- die Festplatte Fehler meldet,
- Schadsoftware vermutet wird.
