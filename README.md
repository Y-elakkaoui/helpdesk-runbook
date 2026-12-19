# Help-Desk-Runbook

Zehn häufige Störungen im IT-Support, jede als kurze Anleitung: **was zuerst fragen, welche Schritte, welches Skript hilft, wann eskalieren.** Dazu kleine PowerShell-Skripte, die die Fehlersuche abkürzen, und eine Vorlage für gute Tickets.

> **Hinweis:** Die Anleitungen und Skripte wurden mit KI-Unterstützung (Claude) geschrieben. Der Stand der Prüfung steht ehrlich unter [Status](#status).

> **Summary (EN):** Ten common help-desk problems (printer, network, locked account, password reset, slow PC, full disk, Outlook/Microsoft 365, network share, Windows Update, hardware), each with triage questions, steps, a small PowerShell script and an escalation rule, plus a ticket template. The text is in German.

## Inhalt

| Nr. | Störung | Skript |
|---|---|---|
| [01](docs/01-drucker.md) | Drucker druckt nicht | [Reset-PrintSpooler.ps1](scripts/Reset-PrintSpooler.ps1) |
| [02](docs/02-netzwerk-wlan.md) | Kein Netz oder kein Internet | [Test-Network.ps1](scripts/Test-Network.ps1) |
| [03](docs/03-konto-gesperrt.md) | Konto gesperrt | [Unlock-Account.ps1](scripts/Unlock-Account.ps1) |
| [04](docs/04-passwort-zuruecksetzen.md) | Passwort zurücksetzen | [Reset-UserPassword.ps1](scripts/Reset-UserPassword.ps1) |
| [05](docs/05-pc-langsam.md) | PC ist langsam | [Get-SlowPcReport.ps1](scripts/Get-SlowPcReport.ps1) |
| [06](docs/06-festplatte-voll.md) | Festplatte ist voll | [Find-LargeFolders.ps1](scripts/Find-LargeFolders.ps1) |
| [07](docs/07-outlook-microsoft365.md) | Outlook oder Microsoft 365 | [Test-Microsoft365.ps1](scripts/Test-Microsoft365.ps1) |
| [08](docs/08-netzlaufwerk.md) | Netzlaufwerk nicht erreichbar | [Test-FileShare.ps1](scripts/Test-FileShare.ps1) |
| [09](docs/09-windows-update.md) | Windows-Update schlägt fehl | [Repair-WindowsUpdate.ps1](scripts/Repair-WindowsUpdate.ps1) |
| [10](docs/10-hardware-pc-startet-nicht.md) | Hardware, PC startet nicht | [Get-HardwareInfo.ps1](scripts/Get-HardwareInfo.ps1) |

Dazu: [Ticket-Vorlage](docs/ticket-vorlage.md).

## So ist jede Anleitung aufgebaut

1. **Symptom**, so wie der Nutzer es schildert
2. **Zuerst fragen**: drei bis vier Fragen, die die Ursache eingrenzen
3. **Schritte**, vom Einfachen zum Aufwendigen
4. **Skript**, falls eines hilft
5. **Eskalieren, wenn**: klare Grenzen, ab wann der Support nicht mehr weitermacht

Bei Konto und Passwort steht die **Identitätsprüfung** an erster Stelle.

## Die Skripte

- Alle Skripte laufen unter Windows PowerShell 5.1 und PowerShell 7.
- Skripte, die etwas ändern, kennen **`-WhatIf`** und zeigen vorher, was sie tun würden.
- Skripte, die nur lesen (`Test-*`, `Get-*`, `Find-*`), ändern nichts.
- Kennwörter stehen in keinem Skript. Das Skript für das Zurücksetzen erzeugt ein zufälliges Passwort und zeigt es einmal an.

```powershell
git clone https://github.com/Y-elakkaoui/helpdesk-runbook
cd helpdesk-runbook
.\scripts\Test-Network.ps1
```

Falls PowerShell Skripte blockiert: `Set-ExecutionPolicy -Scope Process Bypass`.

## Test

[tests/Test-Scripts.ps1](tests/Test-Scripts.ps1) prüft jedes Skript auf Syntax, Beschreibung und Erwähnung im README und in einem Runbook und führt die nur lesenden Skripte aus. Er läuft bei jeder Änderung auf GitHub Actions.

```powershell
.\tests\Test-Scripts.ps1
```

## Status

| Skript | Geprüft |
|---|---|
| Test-Network, Get-SlowPcReport, Get-HardwareInfo, Test-Microsoft365, Find-LargeFolders | ausgeführt auf einem Windows-11-PC, siehe Test |
| Reset-PrintSpooler, Repair-WindowsUpdate | Syntax geprüft. Noch nicht an einem echten Drucker beziehungsweise einem defekten Update ausgeführt |
| Unlock-Account, Reset-UserPassword | Syntax geprüft. Noch nicht im [windows-server-ad-lab](https://github.com/Y-elakkaoui/windows-server-ad-lab) ausgeführt |
| Test-FileShare | Syntax geprüft. Noch nicht gegen eine echte Freigabe ausgeführt |

## Grenzen

- Die Anleitungen sind allgemein gehalten. Jede Firma hat eigene Regeln für Identitätsprüfung, Rechte und Eskalation. Sie gelten vor diesen Anleitungen.
- Die Skripte sind kleine Hilfen, kein Ersatz für Fachwissen. Wer sie nutzt, soll verstehen, was sie tun.
- Hardwarefehler lassen sich per Fernwartung eingrenzen, aber nicht beheben.
