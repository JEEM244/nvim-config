[CmdletBinding()]
param()

$ErrorActionPreference = "Stop"
$ConfigRoot = Join-Path $env:LOCALAPPDATA "nvim"
$PackRoot = Join-Path $ConfigRoot "site\pack"
$BackupRoot = Join-Path $ConfigRoot "backup\site-pack-pre-lazy"

if (Get-Process -Name "nvim" -ErrorAction SilentlyContinue) {
    throw "Cierra todas las ventanas de Neovim antes de mover los plugins antiguos."
}

if (-not (Test-Path $PackRoot)) {
    Write-Host "No se encontró site\pack; no hay paquetes antiguos que mover." -ForegroundColor DarkYellow
    return
}

New-Item -ItemType Directory -Force -Path $BackupRoot | Out-Null
$Moved = 0

Get-ChildItem $PackRoot -Directory | ForEach-Object {
    $PackageName = $_.Name
    $StartRoot = Join-Path $_.FullName "start"

    if (-not (Test-Path $StartRoot)) {
        return
    }

    Get-ChildItem $StartRoot -Directory | ForEach-Object {
        $PluginName = $_.Name
        $DestinationRoot = Join-Path $BackupRoot (Join-Path $PackageName "start")
        New-Item -ItemType Directory -Force -Path $DestinationRoot | Out-Null

        $Destination = Join-Path $DestinationRoot $PluginName
        if (Test-Path $Destination) {
            $Stamp = Get-Date -Format "yyyyMMdd-HHmmss"
            $Destination = Join-Path $DestinationRoot "$PluginName-$Stamp"
        }

        Move-Item -LiteralPath $_.FullName -Destination $Destination
        $script:Moved++
        Write-Host "Movido: $PackageName/start/$PluginName" -ForegroundColor Cyan
    }

    if (Test-Path $StartRoot) {
        $Remaining = Get-ChildItem $StartRoot -Force
        if ($Remaining.Count -eq 0) {
            Remove-Item $StartRoot -Force
        }
    }

    if (Test-Path $_.FullName) {
        $RemainingPackage = Get-ChildItem $_.FullName -Force
        if ($RemainingPackage.Count -eq 0) {
            Remove-Item $_.FullName -Force
        }
    }
}

Write-Host ""
Write-Host "Plugins antiguos movidos: $Moved" -ForegroundColor Green
Write-Host "Respaldo: $BackupRoot" -ForegroundColor Green
