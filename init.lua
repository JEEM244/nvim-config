-- Neovim configuration | JEEM244
-- Entry point. Keep this file small; modules live in lua/.

vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("core.options")
require("core.keymaps")
require("core.autocmds")

-- Bootstrap de lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not (vim.uv or vim.loop).fs_stat(lazypath) then
    local lazyrepo = "https://github.com/folke/lazy.nvim.git"
    local out = vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "--branch=stable",
        lazyrepo,
        lazypath,
    })

    if vim.v.shell_error ~= 0 then
        vim.api.nvim_echo({
            { "No se pudo instalar lazy.nvim:\n", "ErrorMsg" },
            { out, "WarningMsg" },
        }, true, {})
        error("Bootstrap de lazy.nvim falló. Revisa Git y la conexión.")
    end
end

-- Añade lazy.nvim al runtimepath antes de cargarlo.
vim.opt.rtp:prepend(lazypath)

-- En esta fase todavía no se declara ni migra ningún plugin.
require("lazy").setup({})
