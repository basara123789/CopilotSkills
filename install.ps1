# Install CopilotSkills into a project (or user profile) for offline Copilot agent use.
# Usage:
#   .\install.ps1                      # install into current folder's .github\skills
#   .\install.ps1 -Target C:\path\to\project
#   .\install.ps1 -User                # install into $HOME\.copilot\skills (all projects)
param(
    [string]$Target = (Get-Location).Path,
    [switch]$User
)
$ErrorActionPreference = "Stop"
$source = Join-Path $PSScriptRoot ".github\skills"
if (-not (Test-Path $source)) { throw "Skills folder not found: $source" }
if ($User) {
    $dest = Join-Path $HOME ".copilot\skills"
} else {
    $dest = Join-Path $Target ".github\skills"
}
New-Item -ItemType Directory -Force -Path $dest | Out-Null
Get-ChildItem $source -Directory | ForEach-Object {
    $to = Join-Path $dest $_.Name
    if (Test-Path $to) { Remove-Item $to -Recurse -Force }
    Copy-Item $_.FullName $to -Recurse
    Write-Host "Installed skill: $($_.Name) -> $to"
}
Write-Host "Done. Restart VS Code / Copilot agent session to pick up the skills."
