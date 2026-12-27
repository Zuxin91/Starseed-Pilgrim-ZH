[CmdletBinding()]
param(
    [string]$GameDir
)

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path -Parent $PSScriptRoot
$patch = Join-Path $repoRoot 'release\Starseed Pilgrim.swf'
$originalHash = 'ED66F05C910419B8C0FFB3B6A535CDF1712FB38397CF305CCE86EE9192911FD5'
$patchHash = '449551E031B0377B3049667645FAA0868428035EA774627E77C90ED3547DCEB0'

if (-not (Test-Path -LiteralPath $patch)) {
    throw "Patch file not found: $patch"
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
    throw "Could not locate the game. Run: .\tools\install.ps1 -GameDir 'C:\path\to\Starseed Pilgrim'"
}

$GameDir = (Resolve-Path -LiteralPath $GameDir).Path
if (-not (Test-Path -LiteralPath (Join-Path $GameDir 'Starseed Pilgrim.exe'))) {
    throw "Starseed Pilgrim.exe was not found in: $GameDir"
}

$target = Join-Path $GameDir 'Starseed Pilgrim.swf'
$backupDir = Join-Path $repoRoot 'backup'
$originalBackup = Join-Path $backupDir 'Starseed Pilgrim.original.swf'
$unknownBackup = Join-Path $backupDir 'Starseed Pilgrim.before-install.swf'

if (Test-Path -LiteralPath $target) {
    $targetHash = (Get-FileHash -Algorithm SHA256 -LiteralPath $target).Hash
    if ($targetHash -eq $originalHash) {
        New-Item -ItemType Directory -Force -Path $backupDir | Out-Null
        if (-not (Test-Path -LiteralPath $originalBackup)) {
            Copy-Item -LiteralPath $target -Destination $originalBackup -Force
            Write-Host "Original SWF backed up to: $originalBackup"
        }
    }
    elseif ($targetHash -ne $patchHash) {
        New-Item -ItemType Directory -Force -Path $backupDir | Out-Null
        if (-not (Test-Path -LiteralPath $unknownBackup)) {
            Copy-Item -LiteralPath $target -Destination $unknownBackup -Force
            Write-Host "Unrecognized SWF backed up to: $unknownBackup"
        }
    }
}

Copy-Item -LiteralPath $patch -Destination $target -Force
$installedHash = (Get-FileHash -Algorithm SHA256 -LiteralPath $target).Hash
if ($installedHash -ne $patchHash) {
    throw "Installed file checksum mismatch: $installedHash"
}
Write-Host "Chinese localization installed: $target"
Write-Host "Launch Starseed Pilgrim normally. Window title should be localized."

