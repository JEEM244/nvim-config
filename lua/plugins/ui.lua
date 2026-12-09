-- Theme: soft contrast with focused cyber accents.
-- Keep cyberdream as a fallback if Catppuccin is not installed yet.
local catppuccin_ok, catppuccin = pcall(require, "catppuccin")
if catppuccin_ok then
    catppuccin.setup({
        flavour = "mocha",
        transparent_background = false,
        show_end_of_buffer = false,
        term_colors = true,
        integrations = {
            alpha = true,
            bufferline = true,
            native_lsp = { enabled = true },
            telescope = { enabled = true },
            treesitter = true,
            which_key = true,
        },
    })
    vim.cmd.colorscheme("catppuccin")
else
    local cyberdream_ok, cyberdream = pcall(require, "cyberdream")
    if cyberdream_ok then
        cyberdream.setup({
            transparent = false,
            italic_comments = true,
            hide_fillchars = true,
            borderless_telescope = false,
            terminal_colors = true,
            theme = {
                variant = "default",
                highlights = {
                    Comment = { fg = "#6272a4", italic = true },
                },
            },
        })
        vim.cmd.colorscheme("cyberdream")
    end
end

-- Statusline: only the information that helps while coding.
local lualine_ok, lualine = pcall(require, "lualine")
if lualine_ok then
    lualine.setup({
        options = {
            theme = catppuccin_ok and "catppuccin" or "auto",
            globalstatus = true,
            section_separators = "",
            component_separators = { left = "│", right = "│" },
            disabled_filetypes = { statusline = { "alpha" } },
        },
        sections = {
            lualine_a = { "mode" },
            lualine_b = { "branch", "diagnostics" },
            lualine_c = { { "filename", path = 1, symbols = { modified = " ●", readonly = " " } } },
            lualine_x = { "filetype" },
            lualine_y = { "progress" },
            lualine_z = { "location" },
        },
    })
end

-- Bufferline: familiar tabs, without decorative icons or close buttons.
local bufferline_ok, bufferline = pcall(require, "bufferline")
if bufferline_ok then
    bufferline.setup({
        options = {
            mode = "buffers",
            numbers = "none",
            diagnostics = false,
            show_buffer_icons = false,
            show_buffer_close_icons = false,
            show_close_icon = false,
            indicator = { style = "none" },
            separator_style = "thin",
            always_show_bufferline = true,
            max_name_length = 28,
            truncate_names = true,
            modified_icon = "●",
            color_icons = false,
        },
    })
end

-- The lobby is intentional: it opens only with <leader>L or :Alpha.
local alpha_ok, alpha = pcall(require, "alpha")
if alpha_ok then
    local dashboard = require("alpha.themes.dashboard")
    dashboard.section.header.val = {
        " ",
        "       .     *       .       ",
        "   .      N E O V I M      * ",
        "       *      /      .        ",
        "   C Y B E R   L O U N G E    ",
        " ",
    }

    dashboard.section.buttons.val = {
        dashboard.button("r", "  Return to last buffer", "<cmd>buffer #<CR>"),
        dashboard.button("f", "  Find a file", "<cmd>Telescope find_files<CR>"),
        dashboard.button("p", "  Search project", "<cmd>Telescope live_grep<CR>"),
        dashboard.button("e", "  Open file explorer", "<cmd>NvimTreeToggle<CR>"),
        dashboard.button("?", "  Keymap guide", "<cmd>Cheatsheet<CR>"),
        dashboard.button("h", "  Neovim help", "<cmd>Telescope help_tags<CR>"),
    }

    dashboard.section.footer.val = {
        "A quiet place between lines of code.",
        "",
        "LEADER  Space     GUIDE  <leader>?",
    }

    dashboard.config.layout = {
        { type = "padding", val = 3 },
        dashboard.section.header,
        { type = "padding", val = 2 },
        dashboard.section.buttons,
        { type = "padding", val = 2 },
        dashboard.section.footer,
    }
    dashboard.config.opts.margin = 5
    alpha.setup(dashboard.config)
end

-- Small, consistent floating-window borders.
vim.api.nvim_set_hl(0, "FloatBorder", { link = "FloatBorder" })
