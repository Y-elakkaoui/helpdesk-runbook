#Requires -Modules ActiveDirectory
<#
.SYNOPSIS
Zeigt den Status eines AD-Kontos und entsperrt es, wenn es gesperrt ist.
.EXAMPLE
.\Unlock-Account.ps1 -Benutzer anna.schmidt -WhatIf
#>
[CmdletBinding(SupportsShouldProcess)]
param([Parameter(Mandatory)][string]$Benutzer)

$user = Get-ADUser $Benutzer -Properties LockedOut, BadLogonCount, LastBadPasswordAttempt, Enabled
$user | Format-List SamAccountName, Enabled, LockedOut, BadLogonCount, LastBadPasswordAttempt

if (-not $user.Enabled) {
    Write-Warning 'Das Konto ist deaktiviert, nicht gesperrt. Entsperren hilft nicht.'
    return
}
if (-not $user.LockedOut) {
    Write-Host 'Das Konto ist nicht gesperrt. Andere Ursache suchen: Passwort abgelaufen, falsche Domäne, Tippfehler.'
    return
}
if ($PSCmdlet.ShouldProcess($Benutzer, 'Konto entsperren')) {
    Unlock-ADAccount $user
    Write-Host "Entsperrt: $Benutzer. Sperrt es sich wieder, hat ein Gerät noch das alte Passwort (Ereignis 4740 auf dem Domänencontroller)."
}
