-- Identidad visual Cyber-Lounge: azul profundo con acentos cian y violeta.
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
                    statusline = { "alpha", "NvimTree", "Trouble" },
                },
            },
            sections = {
                lualine_a = {
                    {
                        "mode",
                        fmt = function(mode)
                            local names = {
                                n = "NORMAL", i = "INSERTAR", v = "VISUAL",
                                V = "LÍNEA", c = "COMANDO", R = "REEMPLAZAR",
                                t = "TERMINAL",
                            }
                            return names[vim.fn.mode()] or mode
                        end,
                    },
                },
                lualine_b = { "branch" },
                lualine_c = {
                    {
                        "diagnostics",
                        sources = { "nvim_diagnostic" },
                        symbols = {
                            error = "E:", warn = "W:", info = "I:", hint = "H:",
                        },
                    },
                },
                lualine_x = {},
                lualine_y = {},
                lualine_z = { "location" },
            },
            inactive_sections = {
                lualine_a = {}, lualine_b = {}, lualine_c = {},
                lualine_x = {}, lualine_y = {}, lualine_z = { "location" },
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
                numbers = "none",
                diagnostics = false,
                show_buffer_icons = false,
                show_buffer_close_icons = false,
                show_close_icon = false,
                separator_style = "thin",
                indicator = { style = "underline" },
                always_show_bufferline = true,
            },
        },
    },

    {
        "goolord/alpha-nvim",
        cmd = "Alpha",
        config = function()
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
            dashboard.section.header.opts.hl = "Title"
            dashboard.section.buttons.val = {
                dashboard.button("f", "  Buscar archivo", "<cmd>Telescope find_files<CR>"),
                dashboard.button("p", "  Buscar en el proyecto", "<cmd>Telescope live_grep<CR>"),
                dashboard.button("e", "  Explorador de archivos", "<cmd>NvimTreeToggle<CR>"),
                dashboard.button("g", "  Panel de Git", "<cmd>Neogit<CR>"),
                dashboard.button("?", "  Guía personal", "<cmd>Guia<CR>"),
                dashboard.button("/", "  Buscar atajos", "<cmd>Cheatsheet<CR>"),
                dashboard.button("l", "  Volver al último archivo", "<cmd>buffer #<CR>"),
                dashboard.button("q", "  Salir de Neovim", "<cmd>qa<CR>"),
            }
            dashboard.section.footer.val = {
                "ENTORNO DE DESARROLLO  •  JEEM244",
                "ESPACIO = MENÚ DE ATAJOS",
            }
            dashboard.section.footer.opts.hl = "Comment"
            dashboard.config.layout = {
                { type = "padding", val = 2 },
                dashboard.section.header,
                { type = "padding", val = 2 },
                dashboard.section.buttons,
                { type = "padding", val = 2 },
                dashboard.section.footer,
            }
            dashboard.config.opts.margin = 4
            -- El lobby solo se abre con :Alpha o Espacio + L.
            dashboard.config.opts.autostart = false
            require("alpha").setup(dashboard.config)
        end,
    },
}
