[CmdletBinding()]
param()

$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $PSScriptRoot
$ConfigRoot = Join-Path $env:LOCALAPPDATA "nvim"
$SourceLock = Join-Path $ConfigRoot "lazy-lock.json"
$TargetLock = Join-Path $RepoRoot "lazy-lock.json"

if (-not (Test-Path $SourceLock)) {
    throw "No existe lazy-lock.json. Abre Neovim y ejecuta :Lazy sync primero."
}

Copy-Item -LiteralPath $SourceLock -Destination $TargetLock -Force

git -C $RepoRoot add -- lazy-lock.json
if ($LASTEXITCODE -ne 0) {
    throw "No se pudo agregar lazy-lock.json al commit."
}

git -C $RepoRoot diff --cached --quiet -- lazy-lock.json
if ($LASTEXITCODE -eq 0) {
    Write-Host "lazy-lock.json no tiene cambios nuevos." -ForegroundColor DarkYellow
    return
}

git -C $RepoRoot commit -m "chore: lock lazy.nvim plugins"
if ($LASTEXITCODE -ne 0) {
    throw "No se pudo crear el commit del lockfile."
}

Write-Host "lazy-lock.json quedó guardado en un commit." -ForegroundColor Green
