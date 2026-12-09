local opt = vim.opt

opt.number = true
opt.relativenumber = true
opt.mouse = "a"
opt.clipboard = "unnamedplus"
opt.termguicolors = true
opt.signcolumn = "yes:1"
opt.cursorline = true
opt.wrap = false
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.splitright = true
opt.splitbelow = true
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true
opt.expandtab = true
opt.shiftwidth = 4
opt.tabstop = 4
opt.softtabstop = 4
opt.smartindent = true
opt.undofile = true
opt.updatetime = 250
opt.timeoutlen = 400
opt.completeopt = { "menu", "menuone", "noselect" }
opt.laststatus = 3
opt.showmode = false
opt.cmdheight = 1
opt.pumheight = 12
opt.splitkeep = "screen"
opt.fillchars = { eob = " ", fold = " ", foldopen = "", foldclose = "" }
opt.list = false
opt.conceallevel = 0
opt.confirm = true

-- Windows-friendly shell selection.
if vim.fn.has("win32") == 1 then
    if vim.fn.executable("pwsh") == 1 then
        vim.opt.shell = "pwsh"
        vim.opt.shellcmdflag = "-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command"
        vim.opt.shellquote = ""
        vim.opt.shellxquote = ""
    else
        vim.opt.shell = "powershell"
        vim.opt.shellcmdflag = "-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command"
        vim.opt.shellquote = ""
        vim.opt.shellxquote = ""
    end
end

-- Disable unused built-in providers that can create startup warnings.
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0
