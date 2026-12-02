<#
.SYNOPSIS
  Syncs personal global Antigravity skills and external skills.sh packages onto a Windows machine.
#>

$ErrorActionPreference = 'Stop'

$RepoRoot = Split-Path -Parent $PSScriptRoot
$SourceSkills = Join-Path $RepoRoot 'skills'
$TargetSkills = Join-Path $HOME '.gemini\config\skills'

Write-Host "[1/3] Syncing custom global skills to $TargetSkills ..." -ForegroundColor Cyan
New-Item -ItemType Directory -Force -Path $TargetSkills | Out-Null

Get-ChildItem -Directory $SourceSkills | ForEach-Object {
  $dest = Join-Path $TargetSkills $_.Name
  if (Test-Path $dest) {
    Remove-Item -LiteralPath $dest -Recurse -Force
  }
  Copy-Item -Path $_.FullName -Destination $dest -Recurse -Force
  Write-Host "  + Installed global skill: $($_.Name)" -ForegroundColor Green
}

$SkillsShFile = Join-Path $RepoRoot 'manifests\skills-sh.txt'
if (Test-Path $SkillsShFile) {
  Write-Host "`n[2/3] Installing skills.sh packages (optional)..." -ForegroundColor Cyan
  $packages = Get-Content $SkillsShFile | ForEach-Object { $_.Trim() } | Where-Object { $_ -and -not $_.StartsWith('#') }
  foreach ($pkg in $packages) {
    Write-Host "  -> npx skills add $pkg" -ForegroundColor DarkGray
    npx --yes skills add $pkg
  }
}

Write-Host "`n[3/3] Next step: Enable your Marketplace plugins from manifests/marketplace-plugins.md in Antigravity Plugins Manager." -ForegroundColor Yellow
Write-Host "Done!" -ForegroundColor Green
