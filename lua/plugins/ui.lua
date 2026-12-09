-- Theme
local ok, cyberdream = pcall(require, "cyberdream")
if ok then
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

-- Statusline
local lualine_ok, lualine = pcall(require, "lualine")
if lualine_ok then
    lualine.setup({
        options = {
            theme = "auto",
            globalstatus = true,
            section_separators = { left = "", right = "" },
            component_separators = { left = "│", right = "│" },
        },
        sections = {
            lualine_a = { "mode" },
            lualine_b = { "branch", "diff", "diagnostics" },
            lualine_c = { { "filename", path = 1 } },
            lualine_x = { "encoding", "filetype" },
            lualine_y = { "progress" },
            lualine_z = { "location" },
        },
    })
end

-- Bufferline
local bufferline_ok, bufferline = pcall(require, "bufferline")
if bufferline_ok then
    bufferline.setup({
        options = {
            mode = "buffers",
            diagnostics = "nvim_lsp",
            separator_style = "slant",
            show_buffer_close_icons = true,
            show_close_icon = false,
            always_show_bufferline = true,
        },
    })
end

-- Dashboard
local alpha_ok, alpha = pcall(require, "alpha")
if alpha_ok then
    local dashboard = require("alpha.themes.dashboard")
    dashboard.section.header.val = {
        " ███╗   ██╗██╗   ██╗██╗███╗   ███╗",
        " ████╗  ██║██║   ██║██║████╗ ████║",
        " ██╔██╗ ██║██║   ██║██║██╔████╔██║",
        " ██║╚██╗██║╚██╗ ██╔╝██║██║╚██╔╝██║",
        " ██║ ╚████║ ╚████╔╝ ██║██║ ╚═╝ ██║",
        " ╚═╝  ╚═══╝  ╚═══╝  ╚═╝╚═╝     ╚═╝",
        "          J E E M  /  C Y B E R",
    }
    dashboard.section.buttons.val = {
        dashboard.button("f", "  Find file", "<cmd>Telescope find_files<CR>"),
        dashboard.button("r", "  Recent files", "<cmd>Telescope oldfiles<CR>"),
        dashboard.button("n", "  New file", "<cmd>ene | startinsert<CR>"),
        dashboard.button("e", "  File explorer", "<cmd>NvimTreeToggle<CR>"),
        dashboard.button("q", "  Quit", "<cmd>qa<CR>"),
    }
    alpha.setup(dashboard.config)
end
