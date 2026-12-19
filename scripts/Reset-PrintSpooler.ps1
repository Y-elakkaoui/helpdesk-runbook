#Requires -RunAsAdministrator
<#
.SYNOPSIS
Leert die Druckwarteschlange und startet den Druckspooler neu.
.EXAMPLE
.\Reset-PrintSpooler.ps1 -WhatIf
#>
[CmdletBinding(SupportsShouldProcess)]
param()

$queue = Join-Path $env:SystemRoot 'System32\spool\PRINTERS'
$files = @(Get-ChildItem $queue -File -ErrorAction SilentlyContinue)
Write-Host "Aufträge in der Warteschlange: $($files.Count)"

if ($PSCmdlet.ShouldProcess('Druckspooler', 'stoppen, Warteschlange leeren, starten')) {
    try {
        Stop-Service Spooler -Force -ErrorAction Stop
        $files | Remove-Item -Force
    } finally {
        Start-Service Spooler
    }
    Write-Host "Spooler-Status: $((Get-Service Spooler).Status)"
}
