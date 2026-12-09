-- Identidad visual Cyber-Lounge: contraste profundo, acentos aqua y violeta.
local catppuccin_ok, catppuccin = pcall(require, "catppuccin")
if catppuccin_ok then
    catppuccin.setup({
        flavour = "mocha", transparent_background = false,
        show_end_of_buffer = false, term_colors = true,
        integrations = {
            alpha = true, bufferline = true, native_lsp = { enabled = true },
            telescope = true, treesitter = true, which_key = true, nvimtree = true,
            indent_blankline = { enabled = true }, dap = true, dap_ui = true,
        },
        custom_highlights = function(colors)
            return {
                CursorLine = { bg = "#24283b" },
                WinSeparator = { fg = "#45475a" },
                FloatBorder = { fg = colors.mauve },
                Pmenu = { bg = "#1e1e2e" },
                PmenuSel = { bg = "#45475a", fg = colors.text, bold = true },
                DiagnosticVirtualTextError = { fg = colors.red, bg = "#30202b" },
                DiagnosticVirtualTextWarn = { fg = colors.yellow, bg = "#302b22" },
                DiagnosticVirtualTextInfo = { fg = colors.sky, bg = "#202b35" },
                DiagnosticVirtualTextHint = { fg = colors.teal, bg = "#202e31" },
            }
        end,
    })
    vim.cmd.colorscheme("catppuccin")
else
    local cyberdream_ok, cyberdream = pcall(require, "cyberdream")
    if cyberdream_ok then
        cyberdream.setup({ transparent = false, italic_comments = true, hide_fillchars = true })
        vim.cmd.colorscheme("cyberdream")
    end
end

-- Barra inferior con información útil del proyecto y del archivo.
local lualine_ok, lualine = pcall(require, "lualine")
if lualine_ok then
    local mode_names = {
        n = "NORMAL", i = "INSERTAR", v = "VISUAL", [""] = "VISUAL",
        V = "LÍNEA", c = "COMANDO", no = "OPERADOR", s = "SELECCIÓN",
        S = "SELECCIÓN LÍNEA", ic = "INSERTAR", R = "REEMPLAZAR",
        Rv = "REEMPLAZAR", t = "TERMINAL",
    }
    lualine.setup({
        options = {
            theme = catppuccin_ok and "catppuccin" or "auto",
            globalstatus = true,
            section_separators = { left = "", right = "" },
            component_separators = { left = "│", right = "│" },
            disabled_filetypes = { statusline = { "alpha", "NvimTree", "Trouble" } },
        },
        sections = {
            lualine_a = { { "mode", fmt = function(mode) return mode_names[vim.fn.mode()] or mode end } },
            lualine_b = { "branch", "diff", "diagnostics" },
            lualine_c = { { "filename", path = 1, symbols = { modified = " ●", readonly = " ", unnamed = "[Sin nombre]" } } },
            lualine_x = { "encoding", "fileformat", "filetype" },
            lualine_y = { "progress" },
            lualine_z = { "location" },
        },
        winbar = {
            lualine_c = { { "filename", path = 3, symbols = { modified = " ●" } } },
            lualine_x = { "filetype" },
        },
        inactive_winbar = { lualine_c = { { "filename", path = 1 } } },
    })
end

-- Pestañas de archivos con iconos y estado Git.
local bufferline_ok, bufferline = pcall(require, "bufferline")
if bufferline_ok then
    bufferline.setup({
        options = {
            mode = "buffers", numbers = "none", diagnostics = "nvim_lsp",
            diagnostics_indicator = function(_, _, diagnostics)
                local icons = { error = " ", warning = " ", info = " " }
                local result = {}
                for name, count in pairs(diagnostics) do
                    if icons[name] then result[#result + 1] = icons[name] .. count end
                end
                return table.concat(result, " ")
            end,
            show_buffer_icons = true, show_buffer_close_icons = false,
            show_close_icon = false, separator_style = "slant",
            indicator = { style = "underline" }, always_show_bufferline = true,
            max_name_length = 28, truncate_names = true,
            modified_icon = "●", color_icons = true,
            offsets = {
                { filetype = "NvimTree", text = "EXPLORADOR DEL PROYECTO", text_align = "left", separator = true },
            },
        },
    })
end

-- Cyber-Lounge: solo bajo petición con :Alpha o Espacio + L.
local alpha_ok = pcall(require, "alpha")
if alpha_ok then
    local dashboard = require("alpha.themes.dashboard")
    dashboard.section.header.val = {
        " ",
        "   ▄███████▄  ▄█   ▄█▄    ▄████████    ▄████████ ",
        "  ███    ███ ███ ▄███▀   ███    ███   ███    ███ ",
        "  ███    ███ ███▐██▀     ███    █▀    ███    █▀  ",
        "  ███    ███ ▄█████▀     ███         ▄███▄▄▄     ",
        "  ███    ███ ▀█████▄     ███        ▀▀███▀▀▀     ",
        "  ███    ███ ███▐██▄     ███    █▄    ███    ███ ",
        "   ▀███████▀  ███ ▀███▄   ████████   ██████████ ",
        " ",
        "          C Y B E R  /  L O U N G E",
    }
    dashboard.section.buttons.val = {
        dashboard.button("f", "  Buscar archivo", "<cmd>Telescope find_files<CR>"),
        dashboard.button("p", "  Buscar en el proyecto", "<cmd>Telescope live_grep<CR>"),
        dashboard.button("e", "  Explorador de archivos", "<cmd>NvimTreeToggle<CR>"),
        dashboard.button("g", "  Panel de Git", "<cmd>Neogit<CR>"),
        dashboard.button("?", "  Guía de atajos", "<cmd>Guia<CR>"),
    }
    dashboard.section.footer.val = { "ENTORNO DE DESARROLLO  •  JEEM244", "ESPACIO = MENÚ DE ATAJOS" }
    dashboard.config.layout = {
        { type = "padding", val = 2 }, dashboard.section.header,
        { type = "padding", val = 2 }, dashboard.section.buttons,
        { type = "padding", val = 2 }, dashboard.section.footer,
    }
    dashboard.config.opts.margin = 4
    require("alpha").setup(dashboard.config)
end
