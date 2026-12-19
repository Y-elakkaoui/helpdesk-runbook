# 02 Kein Netz oder kein Internet

**Symptom:** „Kein Internet“, Seiten laden nicht, WLAN verbunden, aber nichts geht.

## Zuerst fragen

- Kabel oder WLAN?
- Gehen andere Geräte im selben Netz?
- Geht nur das Internet nicht oder auch der Firmenserver?
- Läuft ein VPN?

## Schritte

1. Flugmodus aus, WLAN-Schalter an, Kabel fest gesteckt?
2. Skript unten ausführen. Es prüft die Kette Adapter, IP-Adresse, Gateway, DNS, Internet und zeigt, wo sie bricht.
3. Ergebnis auswerten:

| Das Skript meldet | Bedeutung | Nächster Schritt |
|---|---|---|
| Kein Adapter mit Gateway | Keine Verbindung | WLAN auswählen oder Kabel prüfen, Adapter aus- und einschalten |
| IP-Adresse beginnt mit 169.254 | Kein DHCP-Server erreichbar | Router oder Switch prüfen, `ipconfig /release` und `ipconfig /renew` |
| Gateway nicht erreichbar | Router nicht erreichbar | Signalstärke, Kabel, Router 30 Sekunden vom Strom trennen |
| DNS löst nicht auf, Internet per IP geht | DNS-Problem | `ipconfig /flushdns`, DNS-Server in `ipconfig /all` prüfen |
| Internet fehlt, DNS geht | Provider, Firewall oder Proxy | VPN testweise trennen, Proxy-Einstellungen prüfen |

4. Nach jeder Änderung das Skript erneut ausführen, bis alle Zeilen OK sind.

## Skript

[Test-Network.ps1](../scripts/Test-Network.ps1) prüft jede Stufe und nennt zu jedem Fehler einen Hinweis. Es ändert nichts am System.

```powershell
.\scripts\Test-Network.ps1
```

## Eskalieren, wenn

- mehrere Nutzer betroffen sind (Switch, Router, Provider),
- Gateway und DNS erreichbar sind, aber nur ein Dienst fehlt (Firewall-Regel).
