# 08 Netzlaufwerk oder Freigabe nicht erreichbar

**Symptom:** Laufwerk `L:` fehlt, „Zugriff verweigert“ oder „Der Netzwerkpfad wurde nicht gefunden“.

## Zuerst fragen

- Genaue Fehlermeldung?
- Gehen andere Laufwerke und das Internet?
- Im Büro oder von zu Hause über VPN?
- Ist der Nutzer neu in der Abteilung oder wurde er kürzlich umgestellt?

## Schritte

1. Skript unten mit dem Servernamen und dem Freigabenamen ausführen. Es prüft DNS, Erreichbarkeit, Port 445 und den Zugriff.
2. Auswerten:

| Das Skript meldet | Bedeutung | Nächster Schritt |
|---|---|---|
| Name nicht auflösbar | DNS oder VPN | [02 Netzwerk](02-netzwerk-wlan.md), VPN prüfen |
| Server antwortet nicht | Server aus oder Netz getrennt | Ist der Server für andere erreichbar? Sonst eskalieren |
| Port 445 geschlossen | Firewall oder Dienst | Eskalieren |
| Zugriff verweigert | Fehlende Rechte | Siehe Schritt 3 |

3. **Rechte:** Mit `whoami /groups` prüfen, ob der Nutzer in der Gruppe der Abteilung ist. Nach einer Änderung der Gruppenmitgliedschaft muss er sich **ab- und wieder anmelden**, sonst kennt sein Anmelde-Token die neue Gruppe nicht.
4. **Laufwerk fehlt:** `gpupdate /force`, danach ab- und anmelden. Manuell: `net use L: \\Server\Freigabe`.
5. Rechte werden nicht vom Support vergeben. Der Vorgesetzte oder Datenbesitzer beauftragt sie.

## Skript

[Test-FileShare.ps1](../scripts/Test-FileShare.ps1) ändert nichts.

```powershell
.\scripts\Test-FileShare.ps1 -Server DC01 -Share Vertrieb
```

## Eskalieren, wenn

- die Rechte angepasst werden müssen (nach Freigabe des Datenbesitzers),
- der Server selbst nicht antwortet,
- mehrere Nutzer betroffen sind.
