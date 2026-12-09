-- Neovim configuration | JEEM244
-- Entry point. Keep this file small; modules live in lua/.

vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("core.options")
require("core.keymaps")
require("core.autocmds")

require("plugins")
