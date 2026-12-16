# Copies the twin's skills into .claude\skills so Claude Code loads them automatically.
# Run once from this folder, and again after any skill in .\skills changes:
#   powershell -ExecutionPolicy Bypass -File .\setup.ps1
$ErrorActionPreference = "Stop"
$root = $PSScriptRoot
$src  = Join-Path $root "skills"
$dst  = Join-Path $root ".claude\skills"
New-Item -ItemType Directory -Force -Path $dst | Out-Null
Get-ChildItem -Path $src -Directory | ForEach-Object {
    $target = Join-Path $dst $_.Name
    New-Item -ItemType Directory -Force -Path $target | Out-Null
    Copy-Item -Path (Join-Path $_.FullName "*") -Destination $target -Recurse -Force
    Write-Host "Installed skill: $($_.Name)"
}
Write-Host "All set. Open Claude Code in $root"
