# 04 Passwort vergessen oder zurücksetzen

**Symptom:** Der Nutzer kennt sein Passwort nicht mehr oder es ist abgelaufen.

## Zuerst: Identität prüfen

Ein zurückgesetztes Passwort ist ein Schlüssel zum Konto. Identität nach der Firmenregel prüfen (Rückruf auf die hinterlegte Nummer, Personalnummer, Bestätigung des Vorgesetzten). Wer sie nicht bestätigen kann, bekommt kein Passwort.

## Regeln

- Das neue Passwort wird **nie** per E-Mail, Chat oder Ticket verschickt, sondern am Telefon genannt.
- Es ist nur ein vorläufiges Passwort: Der Nutzer muss es bei der ersten Anmeldung ändern.
- Die Kennwortrichtlinie im Lab: mindestens 12 Zeichen, Komplexität, 10 gemerkte Kennwörter.

## Schritte

1. Identität prüfen und im Ticket vermerken, **wie** sie geprüft wurde (ohne Geheimnisse).
2. Skript unten ausführen. Es erzeugt ein zufälliges Passwort mit 16 Zeichen und zeigt es einmal an.
3. Dem Nutzer das Passwort am Telefon sagen. Es nicht ins Ticket schreiben.
4. Der Nutzer meldet sich an und vergibt ein eigenes Passwort.
5. Nach dem Wechsel prüfen: Passwörter auf Handy und anderen Geräten aktualisieren, sonst sperrt sich das Konto (siehe [03](03-konto-gesperrt.md)).

## Skript

[Reset-UserPassword.ps1](../scripts/Reset-UserPassword.ps1) braucht das ActiveDirectory-Modul und passende Rechte. Mit `-WhatIf` ändert es nichts.

```powershell
.\scripts\Reset-UserPassword.ps1 -Benutzer anna.schmidt -WhatIf
.\scripts\Reset-UserPassword.ps1 -Benutzer anna.schmidt
```

## Eskalieren, wenn

- die Identität nicht geprüft werden kann,
- es ein Administrator- oder Führungskonto ist und die Firmenregel dafür eine zweite Person verlangt,
- der Nutzer sagt, er habe sein Passwort nie geändert, aber es nicht mehr geht (Verdacht auf Missbrauch).
