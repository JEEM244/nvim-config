local group = vim.api.nvim_create_augroup("JEEM244Config", { clear = true })

vim.api.nvim_create_autocmd("TextYankPost", {
    group = group,
    callback = function() vim.highlight.on_yank({ timeout = 180 }) end,
})

vim.api.nvim_create_autocmd("FileType", {
    group = group,
    pattern = { "lua", "javascript", "typescript", "typescriptreact", "javascriptreact", "html", "css", "json", "yaml", "python" },
    callback = function()
        vim.opt_local.tabstop = 2
        vim.opt_local.shiftwidth = 2
        vim.opt_local.softtabstop = 2
    end,
})

vim.api.nvim_create_autocmd("FileType", {
    group = group,
    pattern = { "help", "checkhealth", "qf", "man" },
    callback = function()
        vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = true, silent = true, desc = "Cerrar ventana" })
    end,
})

vim.api.nvim_create_autocmd("VimResized", {
    group = group,
    callback = function() vim.cmd("tabdo wincmd =") end,
})
