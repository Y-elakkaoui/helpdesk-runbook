<#
.SYNOPSIS
Prüft DNS und Port 443 zu den wichtigsten Microsoft-365-Adressen.
.EXAMPLE
.\Test-Microsoft365.ps1
#>
[CmdletBinding()]
param()

$targets = 'login.microsoftonline.com', 'outlook.office365.com', 'autodiscover-s.outlook.com', 'outlook.office.com'
$targets | ForEach-Object {
    $dns = [bool](Resolve-DnsName $_ -ErrorAction SilentlyContinue)
    $tcp = $dns -and [bool](Test-NetConnection $_ -Port 443 -WarningAction SilentlyContinue).TcpTestSucceeded
    [pscustomobject]@{
        Adresse  = $_
        DNS      = if ($dns) { 'OK' } else { 'FEHLER' }
        'Port 443' = if ($tcp) { 'OK' } else { 'FEHLER' }
        Hinweis  = if (-not $dns) { 'Name nicht auflösbar: DNS oder VPN prüfen' } elseif (-not $tcp) { 'Verbindung blockiert: Firewall oder Proxy prüfen' } else { '' }
    }
} | Format-Table -AutoSize -Wrap
