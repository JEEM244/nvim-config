local map = vim.keymap.set
local opts = { noremap = true, silent = true }

-- Acceso general
map("n", "<leader>w", "<cmd>write<cr>", { desc = "Guardar archivo" })
map("n", "<leader>q", "<cmd>quit<cr>", { desc = "Cerrar ventana" })
map("n", "<leader>Q", "<cmd>qa<cr>", { desc = "Salir de Neovim" })
map("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "Limpiar resaltado de búsqueda" })
map("n", "<leader>e", "<cmd>NvimTreeToggle<cr>", { desc = "Mostrar / ocultar explorador" })
map("n", "<leader>o", "<cmd>NvimTreeFocus<cr>", { desc = "Ir al explorador" })
map("n", "<leader>L", "<cmd>Alpha<cr>", { desc = "Abrir Cyber-Lounge" })

-- Guía y ayuda
local function open_cheatsheet()
    local path = vim.fn.stdpath("config") .. "/cheatsheet.md"
    vim.cmd.edit(vim.fn.fnameescape(path))
end
vim.api.nvim_create_user_command("Guia", open_cheatsheet, { desc = "Abrir guía de Neovim en español" })
vim.api.nvim_create_user_command("Cheatsheet", open_cheatsheet, { desc = "Abrir guía de Neovim" })
map("n", "<leader>?", open_cheatsheet, { desc = "Abrir guía en español" })
map("n", "<leader>k", function()
    local ok, which_key = pcall(require, "which-key")
    if ok then which_key.show({ global = true }) else open_cheatsheet() end
end, { desc = "Ver todos los atajos" })

-- Archivos, búsqueda y proyecto
map("n", "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "Buscar archivo" })
map("n", "<leader>fg", "<cmd>Telescope live_grep<cr>", { desc = "Buscar texto en el proyecto" })
map("n", "<leader>fb", "<cmd>Telescope buffers<cr>", { desc = "Buscar archivo abierto" })
map("n", "<leader>fh", "<cmd>Telescope help_tags<cr>", { desc = "Buscar ayuda" })
map("n", "<leader>fr", "<cmd>Telescope oldfiles<cr>", { desc = "Archivos recientes" })
map("n", "<leader>fc", "<cmd>Telescope commands<cr>", { desc = "Buscar comandos" })

-- Pestañas / buffers
map("n", "<Tab>", "<cmd>BufferLineCycleNext<cr>", { desc = "Siguiente archivo" })
map("n", "<S-Tab>", "<cmd>BufferLineCyclePrev<cr>", { desc = "Archivo anterior" })
map("n", "<leader>bd", "<cmd>bdelete<cr>", { desc = "Cerrar archivo actual" })
map("n", "<leader>bp", "<cmd>BufferLineTogglePin<cr>", { desc = "Fijar / soltar archivo" })

-- Terminal integrada
map("n", "<leader>t", "<cmd>ToggleTerm direction=float<cr>", { desc = "Terminal flotante" })
map("n", "<leader>th", "<cmd>ToggleTerm direction=horizontal<cr>", { desc = "Terminal inferior" })
map("n", "<leader>tv", "<cmd>ToggleTerm direction=vertical<cr>", { desc = "Terminal lateral" })
map("t", "<Esc><Esc>", [[<C-\><C-n>]], { desc = "Salir del modo terminal" })
map("t", "<C-h>", [[<Cmd>wincmd h<CR>]], opts)
map("t", "<C-j>", [[<Cmd>wincmd j<CR>]], opts)
map("t", "<C-k>", [[<Cmd>wincmd k<CR>]], opts)
map("t", "<C-l>", [[<Cmd>wincmd l<CR>]], opts)

-- Ventanas divididas
map("n", "<C-h>", "<C-w>h", opts)
map("n", "<C-j>", "<C-w>j", opts)
map("n", "<C-k>", "<C-w>k", opts)
map("n", "<C-l>", "<C-w>l", opts)
map("n", "<leader>sv", "<cmd>vsplit<cr>", { desc = "Dividir verticalmente" })
map("n", "<leader>sh", "<cmd>split<cr>", { desc = "Dividir horizontalmente" })
map("n", "<leader>se", "<C-w>=", { desc = "Igualar tamaños" })
map("n", "<leader>sx", "<cmd>close<cr>", { desc = "Cerrar división" })

-- Programación / LSP
map("n", "gd", vim.lsp.buf.definition, { desc = "Ir a la definición" })
map("n", "gD", vim.lsp.buf.declaration, { desc = "Ir a la declaración" })
map("n", "gr", vim.lsp.buf.references, { desc = "Buscar referencias" })
map("n", "gi", vim.lsp.buf.implementation, { desc = "Ver implementaciones" })
map("n", "K", vim.lsp.buf.hover, { desc = "Ver documentación" })
map("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Acciones de código" })
map("n", "<leader>rn", vim.lsp.buf.rename, { desc = "Renombrar variable / función" })
map("n", "<leader>cf", function()
    local ok, conform = pcall(require, "conform")
    if ok then conform.format({ async = true, lsp_format = "fallback" }) else vim.lsp.buf.format({ async = true }) end
end, { desc = "Formatear código" })
map("n", "<leader>d", vim.diagnostic.open_float, { desc = "Ver error o advertencia" })
map("n", "[d", vim.diagnostic.goto_prev, { desc = "Error anterior" })
map("n", "]d", vim.diagnostic.goto_next, { desc = "Error siguiente" })
map("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", { desc = "Panel de problemas" })
map("n", "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", { desc = "Problemas de este archivo" })
map("n", "<leader>cs", "<cmd>Trouble symbols toggle focus=false<cr>", { desc = "Símbolos del archivo" })
map("n", "<leader>cl", "<cmd>Trouble lsp toggle focus=false<cr>", { desc = "Referencias y definiciones" })
map("n", "<leader>st", "<cmd>TodoTelescope<cr>", { desc = "Buscar TODO y FIXME" })

-- Depuración (requiere un adaptador DAP para el lenguaje)
map("n", "<F5>", function() require("dap").continue() end, { desc = "Iniciar / continuar depuración" })
map("n", "<F10>", function() require("dap").step_over() end, { desc = "Siguiente línea" })
map("n", "<F11>", function() require("dap").step_into() end, { desc = "Entrar en función" })
map("n", "<F12>", function() require("dap").step_out() end, { desc = "Salir de función" })
map("n", "<leader>db", function() require("dap").toggle_breakpoint() end, { desc = "Punto de interrupción" })
map("n", "<leader>du", function() require("dapui").toggle() end, { desc = "Panel de depuración" })

-- Git
map("n", "<leader>gg", "<cmd>Neogit<cr>", { desc = "Panel de Git" })
map("n", "<leader>gf", "<cmd>Telescope git_files<cr>", { desc = "Archivos del repositorio" })

-- Edición rápida
map("v", "J", ":m '>+1<CR>gv=gv", opts)
map("v", "K", ":m '<-2<CR>gv=gv", opts)
map("n", "<leader>/", "gcc", { desc = "Comentar / descomentar línea", remap = true })
map("v", "<leader>/", "gc", { desc = "Comentar selección", remap = true })
