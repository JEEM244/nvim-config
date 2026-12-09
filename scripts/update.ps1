[CmdletBinding()]
param()

$ErrorActionPreference = "Stop"
$ConfigRoot = Join-Path $env:LOCALAPPDATA "nvim"
$PackRoot = Join-Path $ConfigRoot "site\pack\jeem\start"
$RepoLocal = Join-Path $env:TEMP "nvim-config-sync"

if (-not (Get-Command git -ErrorAction SilentlyContinue)) { throw "Git no está disponible en PATH." }
if (-not (Test-Path $ConfigRoot)) { throw "No existe $ConfigRoot. Ejecuta primero install.ps1." }

$BackupScript = Join-Path $PSScriptRoot "backup.ps1"
if (Test-Path $BackupScript) { & $BackupScript }

if (Test-Path $RepoLocal) { Remove-Item $RepoLocal -Recurse -Force }
git clone https://github.com/JEEM244/nvim-config.git $RepoLocal
if ($LASTEXITCODE -ne 0) { throw "No se pudo descargar la configuración." }

Get-ChildItem $RepoLocal -Force | Where-Object { $_.Name -notin @(".git", "scripts") } | ForEach-Object {
    Copy-Item $_.FullName -Destination $ConfigRoot -Recurse -Force
}
if (Test-Path (Join-Path $RepoLocal "scripts")) {
    Copy-Item (Join-Path $RepoLocal "scripts") -Destination $ConfigRoot -Recurse -Force
}

if (Test-Path $PackRoot) {
    Get-ChildItem $PackRoot -Directory | ForEach-Object {
        if (Test-Path (Join-Path $_.FullName ".git")) {
            Write-Host "Actualizando $($_.Name)..." -ForegroundColor Cyan
            git -C $_.FullName pull --ff-only
        }
    }
}

Write-Host "Actualización terminada. Reinicia Neovim." -ForegroundColor Green
