<#
.SYNOPSIS
  Syncs personal global Antigravity skills, custom plugins (ag-kit), and external skills.sh packages onto a Windows machine.
#>

$ErrorActionPreference = 'Stop'

$RepoRoot = Split-Path -Parent $PSScriptRoot
$SourceSkills = Join-Path $RepoRoot 'skills'
$SourcePlugins = Join-Path $RepoRoot 'plugins'
$TargetSkills = Join-Path $HOME '.gemini\config\skills'
$TargetPlugins = Join-Path $HOME '.gemini\config\plugins'

Write-Host "[1/4] Syncing custom global skills to $TargetSkills ..." -ForegroundColor Cyan
New-Item -ItemType Directory -Force -Path $TargetSkills | Out-Null

Get-ChildItem -Directory $SourceSkills | ForEach-Object {
  $dest = Join-Path $TargetSkills $_.Name
  if (Test-Path $dest) {
    Remove-Item -LiteralPath $dest -Recurse -Force
  }
  Copy-Item -Path $_.FullName -Destination $dest -Recurse -Force
  Write-Host "  + Installed global skill: $($_.Name)" -ForegroundColor Green
}

if (Test-Path $SourcePlugins) {
  Write-Host "`n[2/4] Syncing custom plugins (e.g. ag-kit) to $TargetPlugins ..." -ForegroundColor Cyan
  New-Item -ItemType Directory -Force -Path $TargetPlugins | Out-Null

  Get-ChildItem -Directory $SourcePlugins | ForEach-Object {
    $dest = Join-Path $TargetPlugins $_.Name
    if (Test-Path $dest) {
      Remove-Item -LiteralPath $dest -Recurse -Force
    }
    Copy-Item -Path $_.FullName -Destination $dest -Recurse -Force
    Write-Host "  + Installed plugin: $($_.Name)" -ForegroundColor Green
  }
}

$SkillsShFile = Join-Path $RepoRoot 'manifests\skills-sh.txt'
if (Test-Path $SkillsShFile) {
  Write-Host "`n[3/4] Installing skills.sh packages..." -ForegroundColor Cyan
  $packages = Get-Content $SkillsShFile | ForEach-Object { $_.Trim() } | Where-Object { $_ -and -not $_.StartsWith('#') }
  foreach ($pkg in $packages) {
    Write-Host "  -> npx skills add $pkg" -ForegroundColor DarkGray
    npx --yes skills add $pkg
  }
}

Write-Host "`n[4/4] Next step: Enable your official Marketplace plugins from manifests/marketplace-plugins.md in Antigravity Plugins Manager." -ForegroundColor Yellow
Write-Host "Done!" -ForegroundColor Green
