# JEEM244 Neovim Configuration

A manually managed Neovim IDE environment for Windows, built with Lua and native package loading.

## Goals

- Cyberpunk-inspired dark UI (electric blue and violet).
- File explorer, fuzzy finder, integrated terminal and dashboard.
- LSP, completion, snippets, Treesitter and diagnostics.
- Git signs and an in-editor Git interface.
- Manual plugin management; no Lazy.nvim.

## Requirements

- Neovim (recommended: 0.10 or newer).
- Git available in PATH.
- PowerShell 7 recommended (Windows PowerShell 5.1 should also work).
- Optional: ripgrep for Telescope live grep.

## Install

Run from a PowerShell window:

```powershell
git clone https://github.com/JEEM244/nvim-config.git "$env:TEMP\nvim-config"
& "$env:TEMP\nvim-config\scripts\install.ps1"
```

The installer copies the configuration to `%LOCALAPPDATA%\nvim` and installs plugins as native packages under `site\pack\jeem\start`.

## Update

```powershell
& "$env:LOCALAPPDATA\nvim\scripts\update.ps1"
```

The update script creates a timestamped backup before replacing configuration files and fast-forwarding installed plugins.

## Useful keymaps

| Key | Action |
| --- | --- |
| `Space e` | Toggle file explorer |
| `Space ff` | Find files |
| `Space fg` | Search project text |
| `Space fb` | Find open buffers |
| `Space t` | Floating terminal |
| `Space th` | Horizontal terminal |
| `Space tv` | Vertical terminal |
| `Tab` / `Shift-Tab` | Next / previous buffer |
| `gd` | Go to definition |
| `K` | Hover documentation |
| `Space ca` | Code action |
| `Space rn` | Rename symbol |

## Notes

Plugins are intentionally cloned directly into Neovim's native package directory. Add or remove plugin repositories in `scripts/install.ps1`; add their setup in `lua/plugins/`.

Language servers are a separate install step. The next configuration pass will wire Mason and the supported language servers to the languages installed on the machine.
