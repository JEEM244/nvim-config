[CmdletBinding()]
param(
    [string]$Branch = "migrate/lazy-nvim"
)

$ErrorActionPreference = "Stop"
$ConfigRoot = Join-Path $env:LOCALAPPDATA "nvim"
$Repo = "https://github.com/JEEM244/nvim-config.git"
$RepoLocal = Join-Path $env:TEMP "nvim-config-update"

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    throw "Git no está disponible en PATH."
}
if (-not (Get-Command nvim -ErrorAction SilentlyContinue)) {
    throw "Neovim no está disponible en PATH."
}
if (-not (Test-Path $ConfigRoot)) {
    throw "No existe $ConfigRoot. Ejecuta primero install.ps1."
}
if (Get-Process -Name "nvim" -ErrorAction SilentlyContinue) {
    throw "Cierra todas las ventanas de Neovim antes de actualizar la configuración."
}

$VersionLine = nvim --version | Select-Object -First 1
if ($VersionLine -notmatch 'NVIM v(\d+\.\d+\.\d+)') {
    throw "No se pudo identificar la versión de Neovim: $VersionLine"
}
$Version = [version]$Matches[1]
if ($Version -lt [version]"0.11.7") {
    throw "Se requiere Neovim 0.11.3 o superior. Detectado: $Version"
}

$BackupScript = Join-Path $PSScriptRoot "backup.ps1"
if (Test-Path $BackupScript) {
    & $BackupScript
}

if (Test-Path $RepoLocal) {
    Remove-Item $RepoLocal -Recurse -Force
}

git clone --depth 1 --single-branch --branch $Branch $Repo $RepoLocal
if ($LASTEXITCODE -ne 0) {
    throw "No se pudo descargar la rama $Branch."
}

$MigrationScript = Join-Path $RepoLocal "scripts\migrate-legacy-plugins.ps1"
if (Test-Path $MigrationScript) {
    & $MigrationScript
}

Get-ChildItem $RepoLocal -Force |
    Where-Object { $_.Name -ne ".git" } |
    ForEach-Object {
        Copy-Item $_.FullName -Destination $ConfigRoot -Recurse -Force
    }

Write-Host ""
Write-Host "Configuración actualizada. Abre Neovim y ejecuta :Lazy sync." -ForegroundColor Green
Write-Host "Los plugins antiguos se conservan fuera de site\pack." -ForegroundColor Green
