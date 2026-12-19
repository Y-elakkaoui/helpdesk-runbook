<#
.SYNOPSIS
Prüft die Netzwerkkette Adapter, IP-Adresse, Gateway, DNS und Internet und zeigt, wo sie bricht.
.EXAMPLE
.\Test-Network.ps1
#>
[CmdletBinding()]
param([string]$Name = 'www.microsoft.com')

$results = [System.Collections.Generic.List[object]]::new()
function Add-Check($Pruefung, [bool]$Ok, $Hinweis) {
    $results.Add([pscustomobject]@{
        Prüfung   = $Pruefung
        Ergebnis  = if ($Ok) { 'OK' } else { 'FEHLER' }
        Hinweis   = if ($Ok) { '' } else { $Hinweis }
    })
}

$cfg = Get-NetIPConfiguration |
    Where-Object { $_.IPv4DefaultGateway -and $_.NetAdapter.Status -eq 'Up' } |
    Select-Object -First 1
Add-Check 'Aktiver Adapter mit Gateway' ($null -ne $cfg) 'Keine Verbindung: WLAN oder Kabel prüfen, Flugmodus aus, Adapter aus- und einschalten'

if ($cfg) {
    $ip = $cfg.IPv4Address.IPAddress
    $gateway = $cfg.IPv4DefaultGateway.NextHop
    Add-Check "IP-Adresse $ip" ($ip -notlike '169.254.*') 'Keine Adresse vom DHCP-Server: Router oder Switch prüfen, ipconfig /release und /renew'
    Add-Check "Gateway $gateway erreichbar" (Test-Connection $gateway -Count 2 -Quiet) 'Router nicht erreichbar: Signal, Kabel, Router 30 Sekunden vom Strom trennen'
    Add-Check "DNS löst $Name auf" ([bool](Resolve-DnsName $Name -ErrorAction SilentlyContinue)) 'DNS-Problem: ipconfig /flushdns, DNS-Server in ipconfig /all prüfen'
    Add-Check "Internet (Port 443 zu $Name)" ([bool](Test-NetConnection $Name -Port 443 -WarningAction SilentlyContinue).TcpTestSucceeded) 'Kein Internet oder blockiert: VPN trennen, Proxy und Firewall prüfen'
}

$results | Format-Table -AutoSize -Wrap
