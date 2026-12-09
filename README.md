# JEEM244 Neovim Configuration

A manually managed Neovim IDE environment for Windows, built with Lua and native package loading.

## Philosophy — Cyber-Lounge

A calm, information-first workspace with a subtle cyberpunk identity.

- **Soft dark theme:** Catppuccin Mocha, with Cyberdream as a fallback.
- **Quiet interface:** compact statusline and buffer tabs without decorative file icons.
- **On-demand help:** Which-key appears when using the leader key; diagnostics and help stay out of the way until requested.
- **A deliberate lobby:** open the Cyber-Lounge with `Space L`; it does not replace the normal startup screen.
- **Learning built in:** use `Space ?` for the personal cheatsheet and `Space k` for the keymap menu.

## Features

- File explorer, Telescope fuzzy finder and integrated floating terminal.
- LSP, completion, snippets, Treesitter and diagnostics.
- Git signs and Neogit interface.
- Manual plugin management; no Lazy.nvim.
- PowerShell installer, updater and timestamped configuration backups.

## Requirements

- Neovim 0.10 or newer.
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

To install plugins added in a later update, run the installer again. Existing plugin folders are left untouched.

## Update

```powershell
& "$env:LOCALAPPDATA\nvim\scripts\update.ps1"
```

The update script creates a timestamped backup before replacing configuration files and fast-forwarding installed plugins.

## Main shortcuts

| Key | Action |
| --- | --- |
| `Space e` | Toggle file explorer |
| `Space ff` | Find files |
| `Space fg` | Search project text |
| `Space fb` | Find open buffers |
| `Space t` | Floating terminal |
| `Space L` | Open Cyber-Lounge |
| `Space ?` | Open personal cheatsheet |
| `Space k` | Show Which-key menu |
| `Tab` / `Shift-Tab` | Next / previous buffer |
| `gd` | Go to definition |
| `K` | Hover documentation |
| `Space ca` | Code action |
| `Space rn` | Rename symbol |

See [cheatsheet.md](cheatsheet.md) for the complete quick reference.

## Project structure

- `init.lua`: entry point.
- `lua/core/`: editor options, keymaps and autocommands.
- `lua/plugins/`: plugin configuration, grouped by purpose.
- `scripts/`: installation, update and backup scripts.

Plugins are intentionally cloned directly into Neovim's native package directory. Add or remove plugin repositories in `scripts/install.ps1`; configure them in `lua/plugins/`.
