<#
.SYNOPSIS
    Mirror the canonical skill (ui-ux-nova/) into the bundled agent folders.
.PARAMETER Check
    Do not copy anything; exit with code 1 if any bundled copy differs from the source.
#>
param(
    [switch]$Check
)

$ErrorActionPreference = "Stop"

$Root = Split-Path -Parent $PSScriptRoot
$Source = Join-Path $Root "ui-ux-nova"

if (-not (Test-Path (Join-Path $Source "SKILL.md"))) {
    Write-Error "Canonical source not found: $Source\SKILL.md"
}

$Targets = @(
    (Join-Path $Root ".claude\skills\ui-ux-nova"),
    (Join-Path $Root ".agents\skills\ui-ux-nova")
)

function Get-TreeHashes([string]$Dir) {
    $map = @{}
    if (-not (Test-Path $Dir)) { return $map }
    $base = (Resolve-Path $Dir).Path
    Get-ChildItem -Path $Dir -Recurse -File | ForEach-Object {
        $rel = $_.FullName.Substring($base.Length).TrimStart('\', '/').Replace('\', '/')
        $map[$rel] = (Get-FileHash -Path $_.FullName -Algorithm SHA256).Hash
    }
    return $map
}

$SourceHashes = Get-TreeHashes $Source
$Drift = $false

foreach ($Target in $Targets) {
    if ($Check) {
        $TargetHashes = Get-TreeHashes $Target
        $AllKeys = @($SourceHashes.Keys) + @($TargetHashes.Keys) | Sort-Object -Unique
        foreach ($Key in $AllKeys) {
            if ($SourceHashes[$Key] -ne $TargetHashes[$Key]) {
                Write-Host "DRIFT: $Target/$Key"
                $Drift = $true
            }
        }
        continue
    }

    if (Test-Path $Target) {
        Remove-Item -Path $Target -Recurse -Force
    }
    New-Item -ItemType Directory -Path $Target -Force | Out-Null
    Copy-Item -Path (Join-Path $Source "*") -Destination $Target -Recurse -Force
    Write-Host "Synced: $Target"
}

if ($Check) {
    if ($Drift) {
        Write-Host "Bundled copies are out of sync. Run ./scripts/sync.ps1"
        exit 1
    }
    Write-Host "All bundled copies are in sync."
}
