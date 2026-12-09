[CmdletBinding()]
param(
    [string]$Branch = "migrate/lazy-nvim",
    [switch]$SkipBackup
)

$ErrorActionPreference = "Stop"
$Repo = "https://github.com/JEEM244/nvim-config.git"
$ConfigRoot = Join-Path $env:LOCALAPPDATA "nvim"
$RepoLocal = Join-Path $env:TEMP "nvim-config-install"

function Test-Requirements {
    if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
        throw "Git no está instalado o no está disponible en PATH."
    }
    if (-not (Get-Command nvim -ErrorAction SilentlyContinue)) {
        throw "Neovim no está instalado o no está disponible en PATH."
    }

    $VersionLine = nvim --version | Select-Object -First 1
    if ($VersionLine -notmatch 'NVIM v(\d+\.\d+\.\d+)') {
        throw "No se pudo identificar la versión de Neovim: $VersionLine"
    }

    $Version = [version]$Matches[1]
    if ($Version -lt [version]"0.11.7") {
        throw "Se requiere Neovim 0.11.7 o superior para la versión actual de nvim-dap y nvim-lspconfig. Detectado: $Version"
    }
}

Test-Requirements

if (Get-Process -Name "nvim" -ErrorAction SilentlyContinue) {
    throw "Cierra todas las ventanas de Neovim antes de instalar la configuración."
}

Write-Host "== JEEM244 Neovim / Cyber-Lounge ==" -ForegroundColor Cyan
Write-Host "Configuración: $ConfigRoot"
Write-Host "Rama: $Branch"

if (-not $SkipBackup -and (Test-Path $ConfigRoot)) {
    $BackupScript = Join-Path $PSScriptRoot "backup.ps1"
    if (Test-Path $BackupScript) {
        & $BackupScript
    }
}

if (Test-Path $RepoLocal) {
    Remove-Item $RepoLocal -Recurse -Force
}

git clone --depth 1 --single-branch --branch $Branch $Repo $RepoLocal
if ($LASTEXITCODE -ne 0) {
    throw "No se pudo clonar la rama $Branch."
}

$MigrationScript = Join-Path $RepoLocal "scripts\migrate-legacy-plugins.ps1"
if (Test-Path $MigrationScript) {
    & $MigrationScript
}

New-Item -ItemType Directory -Force -Path $ConfigRoot | Out-Null

Get-ChildItem $RepoLocal -Force |
    Where-Object { $_.Name -ne ".git" } |
    ForEach-Object {
        Copy-Item $_.FullName -Destination $ConfigRoot -Recurse -Force
    }

Write-Host ""
Write-Host "Instalación copiada. Abre Neovim y ejecuta :Lazy sync." -ForegroundColor Green
Write-Host "Después revisa :checkhealth lazy y :checkhealth vim.lsp." -ForegroundColor Green
