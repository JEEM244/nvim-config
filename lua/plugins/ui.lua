-- Interfaz: tema, estado, buffers y lobby manual.
return {
    {
        "folke/tokyonight.nvim",
        lazy = false,
        priority = 1000,
        opts = {
            style = "storm",
            transparent = false,
            dim_inactive = true,
            terminal_colors = true,
            styles = {
                comments = { italic = true },
                keywords = { italic = true },
                sidebars = "dark",
                floats = "dark",
            },
        },
        config = function(_, opts)
            require("tokyonight").setup(opts)
            vim.cmd.colorscheme("tokyonight")
        end,
    },

    {
        "nvim-lualine/lualine.nvim",
        event = "VeryLazy",
        opts = {
            options = {
                theme = "tokyonight",
                globalstatus = true,
                icons_enabled = false,
                section_separators = "",
                component_separators = "",
                disabled_filetypes = {
                    statusline = { "alpha", "NvimTree" },
                },
            },
            -- Solo modo, rama, diagnósticos y posición.
            sections = {
                lualine_a = { "mode" },
                lualine_b = { "branch" },
                lualine_c = {
                    {
                        "diagnostics",
                        sources = { "nvim_diagnostic" },
                        symbols = {
                            error = "E:",
                            warn = "W:",
                            info = "I:",
                            hint = "H:",
                        },
                    },
                },
                lualine_x = {},
                lualine_y = {},
                lualine_z = { "location" },
            },
            inactive_sections = {
                lualine_a = {},
                lualine_b = {},
                lualine_c = {},
                lualine_x = {},
                lualine_y = {},
                lualine_z = { "location" },
            },
        },
    },

    {
        "akinsho/bufferline.nvim",
        version = "*",
        lazy = false,
        dependencies = { "nvim-tree/nvim-web-devicons" },
        opts = {
            options = {
                mode = "buffers",
                diagnostics = false,
                show_buffer_icons = false,
                show_buffer_close_icons = false,
                show_close_icon = false,
                always_show_bufferline = true,
                separator_style = "thin",
                indicator = { style = "underline" },
            },
        },
    },

    {
        "goolord/alpha-nvim",
        cmd = "Alpha",
        config = function()
            local dashboard = require("alpha.themes.dashboard")

            dashboard.section.header.val = {
                "   ┌──────────────────────────────────────────┐",
                "   │             C Y B E R  /  L O U N G E    │",
                "   └──────────────────────────────────────────┘",
                "",
                "             un espacio para concentrarte",
            }
            dashboard.section.header.opts.hl = "Title"

            dashboard.section.buttons.val = {
                dashboard.button("f", "Buscar archivo", "<cmd>Telescope find_files<CR>"),
                dashboard.button("r", "Archivos recientes", "<cmd>Telescope oldfiles<CR>"),
                dashboard.button("e", "Explorador del proyecto", "<cmd>NvimTreeToggle<CR>"),
                dashboard.button("?", "Abrir guía personal", "<cmd>CheatsheetGuide<CR>"),
                dashboard.button("/", "Buscar atajos", "<cmd>Cheatsheet<CR>"),
                dashboard.button("l", "Volver al último archivo", "<cmd>buffer #<CR>"),
                dashboard.button("q", "Salir de Neovim", "<cmd>qa<CR>"),
            }

            dashboard.section.footer.val = "sin prisa · vuelve al código cuando estés listo"
            dashboard.section.footer.opts.hl = "Comment"

            dashboard.config.layout = {
                { type = "padding", val = 2 },
                dashboard.section.header,
                { type = "padding", val = 2 },
                dashboard.section.buttons,
                { type = "padding", val = 1 },
                dashboard.section.footer,
            }
            dashboard.config.opts.margin = 4

            -- Evita que Alpha reemplace el inicio normal de Neovim.
            dashboard.config.opts.autostart = false

            require("alpha").setup(dashboard.config)
        end,
    },
}
