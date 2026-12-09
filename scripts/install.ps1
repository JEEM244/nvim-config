[CmdletBinding()]
param(
    [switch]$SkipExisting
)

$ErrorActionPreference = "Stop"
$Repo = "https://github.com/JEEM244/nvim-config.git"
$ConfigRoot = Join-Path $env:LOCALAPPDATA "nvim"
$PackRoot = Join-Path $ConfigRoot "site\pack\jeem\start"

$Plugins = @(
    @{ Name = "cyberdream.nvim"; Url = "https://github.com/scottmckendry/cyberdream.nvim.git" },
    @{ Name = "catppuccin"; Url = "https://github.com/catppuccin/nvim.git" },
    @{ Name = "nvim-web-devicons"; Url = "https://github.com/nvim-tree/nvim-web-devicons.git" },
    @{ Name = "nvim-tree.lua"; Url = "https://github.com/nvim-tree/nvim-tree.lua.git" },
    @{ Name = "plenary.nvim"; Url = "https://github.com/nvim-lua/plenary.nvim.git" },
    @{ Name = "telescope.nvim"; Url = "https://github.com/nvim-telescope/telescope.nvim.git" },
    @{ Name = "lualine.nvim"; Url = "https://github.com/nvim-lualine/lualine.nvim.git" },
    @{ Name = "bufferline.nvim"; Url = "https://github.com/akinsho/bufferline.nvim.git" },
    @{ Name = "toggleterm.nvim"; Url = "https://github.com/akinsho/toggleterm.nvim.git" },
    @{ Name = "nvim-treesitter"; Url = "https://github.com/nvim-treesitter/nvim-treesitter.git" },
    @{ Name = "nvim-lspconfig"; Url = "https://github.com/neovim/nvim-lspconfig.git" },
    @{ Name = "mason.nvim"; Url = "https://github.com/mason-org/mason.nvim.git" },
    @{ Name = "mason-lspconfig.nvim"; Url = "https://github.com/mason-org/mason-lspconfig.nvim.git" },
    @{ Name = "mason-tool-installer.nvim"; Url = "https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim.git" },
    @{ Name = "nvim-cmp"; Url = "https://github.com/hrsh7th/nvim-cmp.git" },
    @{ Name = "cmp-nvim-lsp"; Url = "https://github.com/hrsh7th/cmp-nvim-lsp.git" },
    @{ Name = "cmp-buffer"; Url = "https://github.com/hrsh7th/cmp-buffer.git" },
    @{ Name = "cmp-path"; Url = "https://github.com/hrsh7th/cmp-path.git" },
    @{ Name = "LuaSnip"; Url = "https://github.com/L3MON4D3/LuaSnip.git" },
    @{ Name = "cmp_luasnip"; Url = "https://github.com/saadparwaiz1/cmp_luasnip.git" },
    @{ Name = "friendly-snippets"; Url = "https://github.com/rafamadriz/friendly-snippets.git" },
    @{ Name = "nvim-autopairs"; Url = "https://github.com/windwp/nvim-autopairs.git" },
    @{ Name = "Comment.nvim"; Url = "https://github.com/numToStr/Comment.nvim.git" },
    @{ Name = "which-key.nvim"; Url = "https://github.com/folke/which-key.nvim.git" },
    @{ Name = "alpha-nvim"; Url = "https://github.com/goolord/alpha-nvim.git" },
    @{ Name = "gitsigns.nvim"; Url = "https://github.com/lewis6991/gitsigns.nvim.git" },
    @{ Name = "neogit"; Url = "https://github.com/NeogitOrg/neogit.git" },
    @{ Name = "trouble.nvim"; Url = "https://github.com/folke/trouble.nvim.git" },
    @{ Name = "indent-blankline.nvim"; Url = "https://github.com/lukas-reineke/indent-blankline.nvim.git" },
    @{ Name = "todo-comments.nvim"; Url = "https://github.com/folke/todo-comments.nvim.git" },
    @{ Name = "nvim-colorizer.lua"; Url = "https://github.com/NvChad/nvim-colorizer.lua.git" },
    @{ Name = "conform.nvim"; Url = "https://github.com/stevearc/conform.nvim.git" },
    @{ Name = "nvim-dap"; Url = "https://github.com/mfussenegger/nvim-dap.git" },
    @{ Name = "nvim-dap-ui"; Url = "https://github.com/rcarriga/nvim-dap-ui.git" },
    @{ Name = "nvim-nio"; Url = "https://github.com/nvim-neotest/nvim-nio.git" },
    @{ Name = "nvim-dap-virtual-text"; Url = "https://github.com/theHamsta/nvim-dap-virtual-text.git" }
)

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    throw "Git no está instalado o no está disponible en PATH."
}
if (-not (Get-Command nvim -ErrorAction SilentlyContinue)) {
    throw "Neovim no está instalado o no está disponible en PATH."
}

New-Item -ItemType Directory -Force -Path $ConfigRoot, $PackRoot | Out-Null

Write-Host "== JEEM244 Neovim setup ==" -ForegroundColor Cyan
Write-Host "Configuración: $ConfigRoot"

$RepoLocal = Join-Path $env:TEMP "nvim-config-sync"
if (Test-Path $RepoLocal) { Remove-Item $RepoLocal -Recurse -Force }
git clone $Repo $RepoLocal
if ($LASTEXITCODE -ne 0) { throw "No se pudo clonar el repositorio de configuración." }

Get-ChildItem $RepoLocal -Force | Where-Object { $_.Name -notin @(".git", "scripts") } | ForEach-Object {
    Copy-Item $_.FullName -Destination $ConfigRoot -Recurse -Force
}
if (Test-Path (Join-Path $RepoLocal "scripts")) {
    Copy-Item (Join-Path $RepoLocal "scripts") -Destination $ConfigRoot -Recurse -Force
}

foreach ($Plugin in $Plugins) {
    $Destination = Join-Path $PackRoot $Plugin.Name
    if (Test-Path $Destination) {
        if ($SkipExisting) {
            Write-Host "Omitido: $($Plugin.Name)" -ForegroundColor DarkYellow
            continue
        }
        Write-Host "Ya existe: $($Plugin.Name)" -ForegroundColor DarkYellow
        continue
    }
    Write-Host "Instalando $($Plugin.Name)..." -ForegroundColor Cyan
    git clone --depth 1 $Plugin.Url $Destination
    if ($LASTEXITCODE -ne 0) {
        Write-Warning "Falló la instalación de $($Plugin.Name). Puedes reintentar ejecutando el script otra vez."
    }
}

Write-Host ""
Write-Host "Configuración copiada. Abre nvim y ejecuta :checkhealth." -ForegroundColor Green
