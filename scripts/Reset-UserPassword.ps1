#Requires -Modules ActiveDirectory
<#
.SYNOPSIS
Setzt ein zufälliges vorläufiges Passwort und verlangt die Änderung bei der nächsten Anmeldung.
.DESCRIPTION
Vorher die Identität des Nutzers prüfen. Das Passwort wird einmal angezeigt und nur am Telefon genannt.
.EXAMPLE
.\Reset-UserPassword.ps1 -Benutzer anna.schmidt -WhatIf
#>
[CmdletBinding(SupportsShouldProcess)]
param([Parameter(Mandatory)][string]$Benutzer)

function New-TempPassword([int]$Length = 16) {
    $chars = [char[]]((48..57) + (65..90) + (97..122))
    $rng = [Security.Cryptography.RandomNumberGenerator]::Create()
    do {
        $bytes = New-Object byte[] $Length
        $rng.GetBytes($bytes)
        $password = -join ($bytes | ForEach-Object { $chars[$_ % $chars.Count] })
    } until ($password -cmatch '[a-z]' -and $password -cmatch '[A-Z]' -and $password -match '\d')
    $password
}

$user = Get-ADUser $Benutzer -Properties Enabled
if (-not $user.Enabled) { throw "Das Konto $Benutzer ist deaktiviert. Kein Passwort setzen, an den Administrator weitergeben." }

if ($PSCmdlet.ShouldProcess($Benutzer, 'Passwort zurücksetzen')) {
    $password = New-TempPassword
    Set-ADAccountPassword $user -Reset -NewPassword (ConvertTo-SecureString $password -AsPlainText -Force)
    Set-ADUser $user -ChangePasswordAtLogon $true
    Write-Host "Vorläufiges Passwort für ${Benutzer}: $password"
    Write-Host 'Nur am Telefon nennen, nicht ins Ticket schreiben. Der Nutzer ändert es bei der Anmeldung.'
}
