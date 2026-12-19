<#
.SYNOPSIS
Zeigt Hersteller, Modell, Seriennummer, Prozessor, Arbeitsspeicher, Datenträger-Zustand und Akku.
.EXAMPLE
.\Get-HardwareInfo.ps1 | clip
#>
[CmdletBinding()]
param()

$system = Get-CimInstance Win32_ComputerSystem
$bios = Get-CimInstance Win32_BIOS
$cpu = Get-CimInstance Win32_Processor | Select-Object -First 1

[pscustomobject]@{
    Hersteller       = $system.Manufacturer
    Modell           = $system.Model
    Seriennummer     = $bios.SerialNumber
    Prozessor        = $cpu.Name
    'RAM (GB)'       = [math]::Round($system.TotalPhysicalMemory / 1GB, 1)
    'BIOS-Version'   = $bios.SMBIOSBIOSVersion
} | Format-List

'Datenträger:'
Get-PhysicalDisk | Select-Object FriendlyName, MediaType, HealthStatus, OperationalStatus,
    @{n = 'Größe (GB)'; e = { [math]::Round($_.Size / 1GB) } } | Format-Table -AutoSize

$battery = Get-CimInstance Win32_Battery -ErrorAction SilentlyContinue
if ($battery) { "Akku: $($battery.EstimatedChargeRemaining) % geladen" } else { 'Akku: keiner erkannt (Desktop-PC)' }

if (Get-PhysicalDisk | Where-Object HealthStatus -ne 'Healthy') {
    Write-Warning 'Ein Datenträger meldet nicht "Healthy": sofort Daten sichern und eskalieren.'
}
