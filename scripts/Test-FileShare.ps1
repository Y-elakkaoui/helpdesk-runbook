<#
.SYNOPSIS
Prüft Namensauflösung, Erreichbarkeit, Port 445 und Zugriff auf eine Netzwerkfreigabe.
.EXAMPLE
.\Test-FileShare.ps1 -Server DC01 -Share Vertrieb
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)][string]$Server,
    [Parameter(Mandatory)][string]$Share
)

$results = [System.Collections.Generic.List[object]]::new()
function Add-Check($Pruefung, [bool]$Ok, $Hinweis) {
    $results.Add([pscustomobject]@{
        Prüfung  = $Pruefung
        Ergebnis = if ($Ok) { 'OK' } else { 'FEHLER' }
        Hinweis  = if ($Ok) { '' } else { $Hinweis }
    })
}

Add-Check "Name $Server auflösbar" ([bool](Resolve-DnsName $Server -ErrorAction SilentlyContinue)) 'DNS oder VPN prüfen'
Add-Check "Server $Server antwortet" (Test-Connection $Server -Count 2 -Quiet) 'Server aus oder Netz getrennt (Ping kann auch gesperrt sein)'
Add-Check 'Port 445 (Dateifreigabe) offen' ([bool](Test-NetConnection $Server -Port 445 -WarningAction SilentlyContinue).TcpTestSucceeded) 'Firewall oder Dienst: eskalieren'
Add-Check "Zugriff auf \\$Server\$Share" (Test-Path "\\$Server\$Share") 'Zugriff verweigert oder Freigabe fehlt: Gruppenmitgliedschaft mit whoami /groups prüfen, danach ab- und anmelden'

$results | Format-Table -AutoSize -Wrap
