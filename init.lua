-- Configuración de Neovim | JEEM244
-- Punto de entrada. Los módulos viven dentro de lua/.

vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("core.options")
require("core.keymaps")
require("core.autocmds")

-- Bootstrap idempotente de lazy.nvim.
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
local uv = vim.uv or vim.loop

if not uv.fs_stat(lazypath) then
    local lazyrepo = "https://github.com/folke/lazy.nvim.git"
    local output = vim.fn.system({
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
            { output, "WarningMsg" },
        }, true, {})
        error("Falló el bootstrap de lazy.nvim. Revisa Git y la conexión.")
    end
end

-- Añade lazy.nvim al runtimepath y carga las especificaciones Lua.
vim.opt.rtp:prepend(lazypath)
require("lazy").setup(require("plugins"))
