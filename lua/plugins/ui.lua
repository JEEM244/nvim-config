-- Identidad visual propia: grafito oscuro, aqua y acentos fríos.
-- La idea es mantener la pantalla despejada; no imitar la interfaz de VS Code.
local catppuccin_ok, catppuccin = pcall(require, "catppuccin")
if catppuccin_ok then
    catppuccin.setup({
        flavour = "mocha",
        transparent_background = false,
        show_end_of_buffer = false,
        term_colors = true,
        integrations = {
            bufferline = true, native_lsp = { enabled = true },
            telescope = true, treesitter = true, which_key = true,
            nvimtree = true, indent_blankline = { enabled = true },
            dap = true, dap_ui = true,
        },
        custom_highlights = function()
            return {
                Normal = { fg = "#d7e2e8", bg = "#101820" },
                NormalNC = { fg = "#b9c8d0", bg = "#0d141b" },
                CursorLine = { bg = "#192630" },
                LineNr = { fg = "#526673" },
                CursorLineNr = { fg = "#72e0d0", bold = true },
                WinSeparator = { fg = "#263943" },
                FloatBorder = { fg = "#4bbcad", bg = "#101820" },
                Pmenu = { fg = "#d7e2e8", bg = "#17232c" },
                PmenuSel = { fg = "#0c151b", bg = "#72e0d0", bold = true },
                Search = { fg = "#f4fbfa", bg = "#28645f" },
                Visual = { bg = "#24434a" },
                StatusLine = { fg = "#c9d8df", bg = "#101820" },
                StatusLineNC = { fg = "#71838e", bg = "#0d141b" },
                DiagnosticVirtualTextError = { fg = "#ff8295", bg = "#2b1c25" },
                DiagnosticVirtualTextWarn = { fg = "#e8c879", bg = "#292519" },
                DiagnosticVirtualTextInfo = { fg = "#7dcfff", bg = "#192733" },
                DiagnosticVirtualTextHint = { fg = "#72e0d0", bg = "#192a2b" },
                NvimTreeNormal = { fg = "#b9c8d0", bg = "#0d141b" },
                NvimTreeRootFolder = { fg = "#72e0d0", bold = true },
                NvimTreeFolderIcon = { fg = "#67c9d0" },
                BufferLineBufferSelected = { fg = "#72e0d0", bg = "#192630", bold = true },
                BufferLineBufferVisible = { fg = "#b9c8d0", bg = "#131e26" },
            }
        end,
    })
    vim.cmd.colorscheme("catppuccin")
else
    local cyberdream_ok = pcall(require, "cyberdream")
    if cyberdream_ok then vim.cmd.colorscheme("cyberdream") end
end

-- Barra de estado compacta: solo muestra lo que ayuda mientras programas.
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
            theme = "auto",
            globalstatus = true,
            section_separators = { left = "", right = "" },
            component_separators = { left = "│", right = "│" },
            disabled_filetypes = { statusline = { "NvimTree", "Trouble" } },
        },
        sections = {
            lualine_a = { { "mode", fmt = function(mode) return mode_names[vim.fn.mode()] or mode end } },
            lualine_b = { "branch", "diff" },
            lualine_c = { { "filename", path = 1, symbols = { modified = " ●", readonly = " ", unnamed = "[Sin nombre]" } } },
            lualine_x = { "diagnostics", "filetype" },
            lualine_y = { "progress" },
            lualine_z = { "location" },
        },
    })
end

-- Pestañas discretas: aparecen cuando hay más de un archivo abierto.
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
            show_close_icon = false, separator_style = "thin",
            indicator = { style = "underline" }, always_show_bufferline = false,
            max_name_length = 28, truncate_names = true,
            modified_icon = "●", color_icons = true,
            offsets = {
                { filetype = "NvimTree", text = "PROYECTO", text_align = "left", separator = true },
            },
        },
    })
end
