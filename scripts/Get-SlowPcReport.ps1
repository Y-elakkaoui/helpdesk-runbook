<#
.SYNOPSIS
Zeigt Laufzeit, Prozessorlast, Arbeitsspeicher, freien Platz, die größten Programme und die Zahl der Autostart-Programme.
.EXAMPLE
.\Get-SlowPcReport.ps1
#>
[CmdletBinding()]
param()

$os = Get-CimInstance Win32_OperatingSystem
$days = [math]::Floor(((Get-Date) - $os.LastBootUpTime).TotalDays)
$ramUsed = [math]::Round(100 * ($os.TotalVisibleMemorySize - $os.FreePhysicalMemory) / $os.TotalVisibleMemorySize)
$cpu = (Get-CimInstance Win32_Processor | Measure-Object LoadPercentage -Average).Average
$drive = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='$env:SystemDrive'"
$freePct = [math]::Round(100 * $drive.FreeSpace / $drive.Size)
$autostart = @(Get-CimInstance Win32_StartupCommand).Count

function Show($Wert, $Text, [bool]$Auffaellig, $Tipp) {
    '{0,-30} {1,-12} {2}' -f $Wert, $Text, $(if ($Auffaellig) { "<- $Tipp" })
}

Show 'Laufzeit seit Neustart'    "$days Tage"           ($days -gt 14)     'Neustart anbieten'
Show 'Prozessorlast'             "$cpu %"               ($cpu -gt 85)      'Prozesse unten prüfen'
Show 'Arbeitsspeicher belegt'    "$ramUsed %"           ($ramUsed -gt 85)  'Programme schließen, ggf. mehr RAM'
Show "Freier Platz $env:SystemDrive" "$freePct %"       ($freePct -lt 10)  'Runbook 06, Festplatte voll'
Show 'Autostart-Programme'       "$autostart"           ($autostart -gt 15) 'Autostart im Task-Manager ausmisten'

''
'Die fünf größten Programme im Arbeitsspeicher:'
Get-Process | Sort-Object WorkingSet64 -Descending | Select-Object -First 5 |
    Select-Object Name, @{n = 'RAM (MB)'; e = { [math]::Round($_.WorkingSet64 / 1MB) } } |
    Format-Table -AutoSize
