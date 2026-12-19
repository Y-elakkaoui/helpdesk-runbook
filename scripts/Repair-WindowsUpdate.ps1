#Requires -RunAsAdministrator
<#
.SYNOPSIS
Stoppt die Update-Dienste, benennt die Update-Zwischenspeicher um und startet die Dienste wieder.
.EXAMPLE
.\Repair-WindowsUpdate.ps1 -WhatIf
#>
[CmdletBinding(SupportsShouldProcess)]
param()

$services = 'wuauserv', 'bits', 'cryptsvc'
$folders = (Join-Path $env:SystemRoot 'SoftwareDistribution'), (Join-Path $env:SystemRoot 'System32\catroot2')
$stamp = Get-Date -Format 'yyyyMMdd-HHmm'

if ($PSCmdlet.ShouldProcess('Windows Update', 'Dienste stoppen, Zwischenspeicher umbenennen, Dienste starten')) {
    try {
        $services | ForEach-Object { Stop-Service $_ -Force -ErrorAction Stop }
        foreach ($folder in $folders) {
            if (Test-Path $folder) { Rename-Item $folder "$(Split-Path $folder -Leaf).old-$stamp" }
        }
    } finally {
        $services | ForEach-Object { Start-Service $_ }
    }
    Write-Host 'Fertig. Neu starten und danach erneut nach Updates suchen.'
}
