# 03 Konto gesperrt

**Symptom:** „Das Konto ist gesperrt“ oder „Das Benutzerkonto ist momentan gesperrt“ bei der Anmeldung.

## Zuerst: Identität prüfen

Bevor du irgendetwas änderst: Wer anruft, muss bestätigen, wer er ist. Nach der Firmenregel, zum Beispiel Rückruf auf die hinterlegte Nummer, Personalnummer oder Bestätigung durch den Vorgesetzten. Im Zweifel nichts entsperren.

## Zuerst fragen

- Wurde das Passwort kürzlich geändert?
- Gibt es Geräte, auf denen noch das alte Passwort gespeichert ist (Handy-Mail, zweiter PC, verbundene Laufwerke)?
- Seit wann ist das Konto gesperrt?

## Schritte

1. Skript unten ausführen. Es zeigt, ob das Konto wirklich gesperrt oder nur deaktiviert ist, und wie viele Fehlversuche es gab.
2. Ist das Konto **deaktiviert**, hilft Entsperren nicht. Das ist eine andere Aufgabe (Austritt, Abwesenheit) und gehört zum Vorgesetzten oder zum Administrator.
3. Ist es **gesperrt**, entsperrt das Skript es.
4. Sperrt sich das Konto kurz danach wieder, hat ein Gerät noch das alte Passwort. Auf dem Domänencontroller zeigt das Ereignis **4740** („Ein Benutzerkonto wurde gesperrt“) den Rechner, von dem die Fehlversuche kommen.
5. Den Nutzer bitten, das Passwort auf allen Geräten zu aktualisieren.

## Skript

[Unlock-Account.ps1](../scripts/Unlock-Account.ps1) braucht das ActiveDirectory-Modul (RSAT) und passende Rechte. Mit `-WhatIf` ändert es nichts.

```powershell
.\scripts\Unlock-Account.ps1 -Benutzer anna.schmidt -WhatIf
.\scripts\Unlock-Account.ps1 -Benutzer anna.schmidt
```

Im [windows-server-ad-lab](https://github.com/Y-elakkaoui/windows-server-ad-lab) gibt es dazu einen Test: nach 5 Fehlversuchen gesperrt, danach entsperrt.

## Eskalieren, wenn

- das Konto deaktiviert ist,
- die Sperre immer wiederkehrt und du das Gerät nicht findest,
- die Fehlversuche von einem fremden Rechner kommen (möglicher Angriff, an die IT-Sicherheit melden).
