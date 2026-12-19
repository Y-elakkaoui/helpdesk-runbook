<#
.SYNOPSIS
Prüft alle Skripte: Syntax, Beschreibung, Erwähnung in README und Runbook. Führt die nur lesenden Skripte aus.
#>
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot
$pass = 0
$fail = 0

function Check($Name, [bool]$Ok) {
    if ($Ok) { $script:pass++; "  OK      $Name" } else { $script:fail++; "  FEHLER  $Name" }
}

foreach ($file in Get-ChildItem "$root\scripts\*.ps1") {
    $errors = $null
    [void][System.Management.Automation.Language.Parser]::ParseFile($file.FullName, [ref]$null, [ref]$errors)
    Check "$($file.Name): Syntax" ($errors.Count -eq 0)
    Check "$($file.Name): Beschreibung (.SYNOPSIS)" ((Get-Content $file.FullName -Raw) -match '\.SYNOPSIS')
    Check "$($file.Name): im README und in einem Runbook genannt" (
        (Select-String -Path "$root\README.md" -Pattern $file.Name -SimpleMatch -Quiet) -and
        (Select-String -Path "$root\docs\*.md" -Pattern $file.Name -SimpleMatch -Quiet))
}

# Nur lesende Skripte laufen wirklich; die anderen ändern Systeme oder brauchen Active Directory.
$readOnly = [ordered]@{
    'Test-Network.ps1'       = @{}
    'Get-SlowPcReport.ps1'   = @{}
    'Get-HardwareInfo.ps1'   = @{}
    'Test-Microsoft365.ps1'  = @{}
    'Find-LargeFolders.ps1'  = @{ Path = $root; Top = 3 }
}
foreach ($name in $readOnly.Keys) {
    $params = $readOnly[$name]
    try { $output = (& "$root\scripts\$name" @params | Out-String).Trim(); Check "$name läuft und liefert Ausgabe" ($output.Length -gt 0) }
    catch { Check "$name läuft ohne Fehler ($($_.Exception.Message))" $false }
}

''
"$pass von $($pass + $fail) Prüfungen bestanden"
if ($fail) { exit 1 }
