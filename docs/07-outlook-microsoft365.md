# 07 Outlook oder Microsoft 365 funktioniert nicht

**Symptom:** Outlook verbindet nicht, fragt ständig nach dem Passwort, Mails kommen nicht an oder Office meldet „Lizenz fehlt“.

## Zuerst fragen

- Geht das Postfach im Browser (outlook.office.com)?
- Wie lautet die genaue Fehlermeldung?
- Frage nach dem Passwort in einer Schleife?
- Seit wann? Wurde das Passwort geändert?

## Schritte

1. **Webmail testen.** Geht es dort, ist das Konto in Ordnung und das Problem liegt am lokalen Outlook. Geht es auch dort nicht, liegt es am Konto, an der Lizenz oder am Netz.
2. Skript unten ausführen. Es prüft DNS und Port 443 zu den wichtigsten Microsoft-365-Adressen.
3. Outlook im abgesicherten Modus starten: `outlook.exe /safe` (Windows-Taste + R). Geht es so, stört ein Add-In.
4. Alte Anmeldedaten löschen: Windows-Anmeldeinformationsverwaltung, Windows-Anmeldeinformationen, Einträge mit „Office“ oder „MicrosoftOffice“ entfernen, Outlook neu starten.
5. Neues Outlook-Profil anlegen: Systemsteuerung, E-Mail, Profile anzeigen, Hinzufügen.
6. Nach Passwortwechsel auch Handy und andere Geräte aktualisieren.

## Skript

[Test-Microsoft365.ps1](../scripts/Test-Microsoft365.ps1) ändert nichts. Fehlt eine Verbindung, nennt es die Adresse und einen Hinweis.

```powershell
.\scripts\Test-Microsoft365.ps1
```

## Eskalieren, wenn

- die Webmail ebenfalls nicht geht (Lizenz, Konto gesperrt, MFA im Microsoft 365 Admin Center prüfen),
- Mails im Postfach fehlen oder der Speicherplatz des Postfachs voll ist,
- mehrere Nutzer betroffen sind (Störung beim Anbieter oder Firewall).
