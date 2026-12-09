[CmdletBinding()]
param()

$ErrorActionPreference = "Stop"
$ConfigRoot = Join-Path $env:LOCALAPPDATA "nvim"
if (-not (Test-Path $ConfigRoot)) {
    Write-Host "No hay configuración local que respaldar."
    return
}

$BackupRoot = Join-Path $env:LOCALAPPDATA "nvim-backups"
New-Item -ItemType Directory -Force -Path $BackupRoot | Out-Null
$Stamp = Get-Date -Format "yyyyMMdd-HHmmss"
$Destination = Join-Path $BackupRoot "nvim-$Stamp"

Copy-Item $ConfigRoot -Destination $Destination -Recurse -Force
Write-Host "Respaldo creado: $Destination" -ForegroundColor Green
