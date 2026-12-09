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

New-Item -ItemType Directory -Force -Path $PackRoot | Out-Null

# Retirar Alpha, que ya no forma parte de esta configuración.
$OldDashboard = Join-Path $PackRoot "alpha-nvim"
if (Test-Path $OldDashboard) {
    Remove-Item $OldDashboard -Recurse -Force
    Write-Host "Dashboard eliminado." -ForegroundColor DarkGray
}

# Update installed packages first. Keep packages that are not in our manifest.
Get-ChildItem $PackRoot -Directory | ForEach-Object {
    if (Test-Path (Join-Path $_.FullName ".git")) {
        Write-Host "Actualizando $($_.Name)..." -ForegroundColor Cyan
        git -C $_.FullName pull --ff-only
        if ($LASTEXITCODE -ne 0) {
            Write-Warning "No se pudo actualizar $($_.Name). Revisa si tiene cambios locales."
        }
    }
}

# Read the same manual plugin manifest used by install.ps1 and install missing packages.
$InstallScript = Join-Path $RepoLocal "scripts\install.ps1"
$InstallSource = Get-Content $InstallScript -Raw
$PluginMatches = [regex]::Matches(
    $InstallSource,
    '@\{\s*Name\s*=\s*"([^"]+)";\s*Url\s*=\s*"([^"]+)"\s*\}'
)

foreach ($Match in $PluginMatches) {
    $PluginName = $Match.Groups[1].Value
    $PluginUrl = $Match.Groups[2].Value
    $Destination = Join-Path $PackRoot $PluginName

    if (Test-Path $Destination) { continue }

    Write-Host "Instalando nuevo plugin $PluginName..." -ForegroundColor Cyan
    git clone --depth 1 $PluginUrl $Destination
    if ($LASTEXITCODE -ne 0) {
        Write-Warning "No se pudo instalar $PluginName. Puedes volver a ejecutar update.ps1."
    }
}

Write-Host "Actualización terminada. Reinicia Neovim." -ForegroundColor Green
