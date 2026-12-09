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

foreach ($Package in Get-ChildItem -LiteralPath $PackRoot -Directory) {
    $PackagePath = $Package.FullName
    $PackageName = $Package.Name
    $StartRoot = Join-Path $PackagePath "start"

    if (-not (Test-Path $StartRoot)) {
        continue
    }

    foreach ($Plugin in Get-ChildItem -LiteralPath $StartRoot -Directory) {
        $PluginName = $Plugin.Name
        $DestinationRoot = Join-Path $BackupRoot (Join-Path $PackageName "start")
        New-Item -ItemType Directory -Force -Path $DestinationRoot | Out-Null

        $Destination = Join-Path $DestinationRoot $PluginName
        if (Test-Path $Destination) {
            $Stamp = Get-Date -Format "yyyyMMdd-HHmmss"
            $Destination = Join-Path $DestinationRoot "$PluginName-$Stamp"
        }

        Move-Item -LiteralPath $Plugin.FullName -Destination $Destination
        $Moved++
        Write-Host "Movido: $PackageName/start/$PluginName" -ForegroundColor Cyan
    }

    $Remaining = @(Get-ChildItem -LiteralPath $StartRoot -Force)
    if ($Remaining.Count -eq 0) {
        Remove-Item -LiteralPath $StartRoot -Force
    }

    $RemainingPackage = @(Get-ChildItem -LiteralPath $PackagePath -Force)
    if ($RemainingPackage.Count -eq 0) {
        Remove-Item -LiteralPath $PackagePath -Force
    }
}

Write-Host ""
Write-Host "Plugins antiguos movidos: $Moved" -ForegroundColor Green
Write-Host "Respaldo: $BackupRoot" -ForegroundColor Green
