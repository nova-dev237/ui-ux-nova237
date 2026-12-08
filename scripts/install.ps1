<#
.SYNOPSIS
    Install the ui-ux-nova skill into a project (or your home directory).
.EXAMPLE
    ./scripts/install.ps1 -Target C:\code\my-app
.EXAMPLE
    ./scripts/install.ps1 -Target C:\code\my-app -Agent claude,cursor
#>
param(
    [Parameter(Mandatory = $true)]
    [string]$Target,

    [ValidateSet("all", "claude", "agents", "gemini", "copilot", "cursor")]
    [string[]]$Agent = @("all")
)

$ErrorActionPreference = "Stop"

$Root = Split-Path -Parent $PSScriptRoot
$Source = Join-Path $Root "ui-ux-nova"
$SkillFile = Join-Path $Source "SKILL.md"

if (-not (Test-Path $SkillFile)) { Write-Error "Canonical source not found: $SkillFile" }
if (-not (Test-Path $Target)) { Write-Error "Target directory does not exist: $Target" }
$Target = (Resolve-Path $Target).Path

if ($Agent -contains "all") { $Agent = @("claude", "agents", "gemini", "copilot", "cursor") }

$SkillDirs = @{
    claude  = ".claude\skills\ui-ux-nova"
    agents  = ".agents\skills\ui-ux-nova"
    gemini  = ".gemini\skills\ui-ux-nova"
    copilot = ".github\skills\ui-ux-nova"
}

function Copy-Skill([string]$Destination) {
    if (Test-Path $Destination) { Remove-Item -Path $Destination -Recurse -Force }
    New-Item -ItemType Directory -Path $Destination -Force | Out-Null
    Copy-Item -Path (Join-Path $Source "*") -Destination $Destination -Recurse -Force
}

foreach ($Name in $Agent) {
    if ($Name -eq "cursor") {
        $RulesDir = Join-Path $Target ".cursor\rules"
        $RefDir = Join-Path $RulesDir "ui-ux-nova"
        if (Test-Path $RefDir) { Remove-Item -Path $RefDir -Recurse -Force }
        New-Item -ItemType Directory -Path $RefDir -Force | Out-Null
        Copy-Item -Path (Join-Path $Source "references") -Destination $RefDir -Recurse -Force
        Copy-Item -Path (Join-Path $Source "scripts") -Destination $RefDir -Recurse -Force

        $Content = Get-Content -Path $SkillFile -Raw
        $Match = [regex]::Match($Content, '(?s)^---\r?\n(.*?)\r?\n---\r?\n(.*)$')
        if (-not $Match.Success) { Write-Error "SKILL.md has no valid frontmatter." }
        $Description = ([regex]::Match($Match.Groups[1].Value, '(?m)^description:\s*(.+)$')).Groups[1].Value.Trim()
        $Body = $Match.Groups[2].Value -replace '`references/', '`.cursor/rules/ui-ux-nova/references/' -replace '`scripts/', '`.cursor/rules/ui-ux-nova/scripts/'

        $Mdc = "---`ndescription: $Description`nglobs:`nalwaysApply: false`n---`n$Body"
        $MdcPath = Join-Path $RulesDir "ui-ux-nova.mdc"
        [System.IO.File]::WriteAllText($MdcPath, $Mdc, (New-Object System.Text.UTF8Encoding($false)))
        Write-Host "Installed for cursor: $MdcPath"
        continue
    }

    $Destination = Join-Path $Target $SkillDirs[$Name]
    Copy-Skill $Destination
    Write-Host "Installed for ${Name}: $Destination"
}
