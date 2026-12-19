<#
.SYNOPSIS
Zeigt den freien Platz und die größten Ordner eines Pfades. Löscht nichts.
.EXAMPLE
.\Find-LargeFolders.ps1 -Path C:\Users -Top 10
#>
[CmdletBinding()]
param(
    [string]$Path = 'C:\Users',
    [int]$Top = 10
)

$drive = Get-Item $Path | ForEach-Object { $_.PSDrive }
'Freier Platz auf {0}: {1} GB von {2} GB' -f $drive.Name, [math]::Round($drive.Free / 1GB, 1), [math]::Round(($drive.Free + $drive.Used) / 1GB, 1)
''
Get-ChildItem $Path -Directory -Force -ErrorAction SilentlyContinue | ForEach-Object {
    $bytes = (Get-ChildItem $_.FullName -Recurse -File -Force -ErrorAction SilentlyContinue | Measure-Object Length -Sum).Sum
    [pscustomobject]@{ Ordner = $_.FullName; 'Größe (GB)' = [math]::Round($bytes / 1GB, 2) }
} | Sort-Object 'Größe (GB)' -Descending | Select-Object -First $Top | Format-Table -AutoSize
