-- Herramientas de IDE: problemas, estructura, indentación, TODO y colores.

local trouble_ok, trouble = pcall(require, "trouble")
if trouble_ok then
    trouble.setup({
        auto_close = false, auto_open = false, auto_preview = false,
        focus = false, follow = true, indent = true, multiline = true,
        warn_no_results = false, open_no_results = false,
        win = { border = "rounded" },
    })
end

local ibl_ok, ibl = pcall(require, "ibl")
if ibl_ok then
    ibl.setup({
        indent = { char = "│", tab_char = "│" },
        scope = { enabled = true, char = "┃", show_start = false, show_end = false },
        exclude = { filetypes = { "help", "alpha", "NvimTree", "Trouble" } },
    })
end

local todo_ok, todo = pcall(require, "todo-comments")
if todo_ok then
    todo.setup({
        signs = true, sign_priority = 8,
        keywords = {
            FIX = { icon = " ", color = "error", alt = { "BUG", "FIXME", "ISSUE" } },
            TODO = { icon = " ", color = "info" },
            HACK = { icon = " ", color = "warning" },
            WARN = { icon = " ", color = "warning", alt = { "WARNING", "XXX" } },
            PERF = { icon = "󰅒 ", alt = { "OPTIM", "PERFORMANCE" } },
            NOTE = { icon = "󰍨 ", color = "hint", alt = { "INFO" } },
        },
        highlight = { before = "", keyword = "wide", after = "fg" },
    })
    pcall(function() require("telescope").load_extension("todo") end)
end

local colorizer_ok, colorizer = pcall(require, "colorizer")
if colorizer_ok then
    colorizer.setup({
        user_default_options = {
            RGB = true, RRGGBB = true, names = false, RRGGBBAA = true,
            AARRGGBB = false, rgb_fn = true, hsl_fn = true,
            css = true, css_fn = true, mode = "background",
        },
    })
end

-- Formateo manual con fallback al LSP.
local conform_ok, conform = pcall(require, "conform")
if conform_ok then
    conform.setup({
        formatters_by_ft = {
            lua = { "stylua" },
            javascript = { "prettier" }, javascriptreact = { "prettier" },
            typescript = { "prettier" }, typescriptreact = { "prettier" },
            html = { "prettier" }, css = { "prettier" }, json = { "prettier" },
            yaml = { "prettier" }, markdown = { "prettier" },
            php = { "php_cs_fixer" }, python = { "black" }, cs = { "csharpier" },
        },
        format_on_save = false,
        default_format_opts = { lsp_format = "fallback" },
    })
end

-- Depurador: necesita un adaptador DAP configurado para cada lenguaje.
local dap_ok, dap = pcall(require, "dap")
local dapui_ok, dapui = pcall(require, "dapui")
if dapui_ok then
    dapui.setup({
        icons = { expanded = "▾", collapsed = "▸", current_frame = "▸" },
        layouts = {
            { elements = { { id = "scopes", size = 0.45 }, { id = "watches", size = 0.25 }, { id = "stacks", size = 0.30 } }, size = 42, position = "left" },
            { elements = { { id = "repl", size = 0.5 }, { id = "console", size = 0.5 } }, size = 12, position = "bottom" },
        },
    })
end
if dap_ok and dapui_ok then
    dap.listeners.after.event_initialized["dapui_config"] = function() dapui.open() end
    dap.listeners.before.event_terminated["dapui_config"] = function() dapui.close() end
    dap.listeners.before.event_exited["dapui_config"] = function() dapui.close() end
end

local dap_virtual_ok, dap_virtual = pcall(require, "nvim-dap-virtual-text")
if dap_virtual_ok then
    dap_virtual.setup({ enabled = true, enabled_commands = true, highlight_changed_variables = true })
end
