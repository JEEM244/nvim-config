# Neovim — quick guide

A personal reference for the JEEM244 configuration. The leader key is **Space**.

## Start here

| Shortcut | What it does |
| --- | --- |
| `Space` then pause | Which-key shows available shortcuts |
| `Space k` | Open the Which-key menu manually |
| `Space ?` | Open this guide |
| `Space L` | Open the Cyber-Lounge |
| `:Cheatsheet` | Open this guide from the command line |
| `:checkhealth` | Check Neovim and plugin health |

## Files and search

| Shortcut | What it does |
| --- | --- |
| `Space e` | Toggle file explorer |
| `Space o` | Focus file explorer |
| `Space ff` | Find files in the project |
| `Space fg` | Search text in the project (ripgrep) |
| `Space fb` | Search open buffers |
| `Space fr` | Recent files |
| `Space fh` | Search Neovim help |

## Buffers and windows

| Shortcut | What it does |
| --- | --- |
| `Tab` / `Shift-Tab` | Next / previous buffer |
| `Space bd` | Close current buffer |
| `Space bp` | Pin / unpin buffer |
| `Ctrl-h/j/k/l` | Move between splits |
| `Space sv` | Create vertical split |
| `Space sh` | Create horizontal split |

## Editing

| Shortcut | What it does |
| --- | --- |
| `i` | Insert before cursor |
| `a` | Insert after cursor |
| `o` | New line below and insert |
| `Esc` | Return to Normal mode |
| `u` | Undo |
| `Ctrl-r` | Redo |
| `yy` | Copy a line |
| `dd` | Delete a line |
| `p` | Paste after cursor |
| `/` then text | Search in current file |
| `n` / `N` | Next / previous search result |
| `Esc` | Clear search highlighting |

## Code and LSP

| Shortcut | What it does |
| --- | --- |
| `gd` | Go to definition |
| `gr` | Find references |
| `K` | Show documentation under cursor |
| `Space ca` | Code actions |
| `Space rn` | Rename symbol |
| `Space d` | Show diagnostic details |
| `[d` / `]d` | Previous / next diagnostic |

## Terminal and Git

| Shortcut | What it does |
| --- | --- |
| `Space t` | Floating terminal |
| `Space th` | Horizontal terminal |
| `Space tv` | Vertical terminal |
| `Esc Esc` in terminal | Return to Normal mode |
| `Space gg` | Open Neogit |

## A few Vim ideas

- **Modes:** Normal is for navigation and commands; Insert is for typing; Visual is for selecting.
- **Operator + motion:** `d` deletes, `y` copies, and `c` changes. Combine them with a motion: `dw` deletes a word, `dd` deletes a line, `y$` copies to the end of the line.
- **Text objects:** `ciw` changes the word under the cursor; `di(` deletes inside parentheses; `va{` selects around a block.
- **Repeat:** `.` repeats the last change.
- **Command line:** press `:` to run commands, for example `:w`, `:q`, `:%s/old/new/g`.

## Remember

You do not need to memorize everything. Press **Space** and wait for Which-key, or come back to this page with **Space ?**.
