[CmdletBinding()]
param(
    [string]$GameDir
)

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path -Parent $PSScriptRoot
$backup = Join-Path $repoRoot 'backup\Starseed Pilgrim.original.swf'

if (-not (Test-Path -LiteralPath $backup)) {
    throw "No original backup found at: $backup. Verify files in Steam, or restore your own original Starseed Pilgrim.swf."
}

if (-not $GameDir) {
    $candidates = @(
        (Split-Path -Parent $repoRoot),
        (Join-Path (Split-Path -Parent $repoRoot) '..')
    )
    if (${env:ProgramFiles(x86)}) {
        $candidates += (Join-Path ${env:ProgramFiles(x86)} 'Steam\steamapps\common\Starseed Pilgrim')
    }
    if ($env:ProgramFiles) {
        $candidates += (Join-Path $env:ProgramFiles 'Steam\steamapps\common\Starseed Pilgrim')
    }
    foreach ($candidate in $candidates) {
        if ($candidate -and (Test-Path -LiteralPath (Join-Path $candidate 'Starseed Pilgrim.exe'))) {
            $GameDir = (Resolve-Path -LiteralPath $candidate).Path
            break
        }
    }
}

if (-not $GameDir) {
    throw "Could not locate the game. Run: .\tools\restore.ps1 -GameDir 'C:\path\to\Starseed Pilgrim'"
}

$GameDir = (Resolve-Path -LiteralPath $GameDir).Path
$target = Join-Path $GameDir 'Starseed Pilgrim.swf'
Copy-Item -LiteralPath $backup -Destination $target -Force
Write-Host "Original English SWF restored: $target"
