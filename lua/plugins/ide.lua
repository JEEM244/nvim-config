-- Herramientas del IDE: problemas, indentación, TODO, colores, formato y depuración.
return {
    {
        "folke/trouble.nvim",
        cmd = "Trouble",
        opts = {
            auto_close = false,
            auto_open = false,
            auto_preview = false,
            focus = false,
            follow = true,
            indent_guides = true,
            multiline = true,
            warn_no_results = false,
            open_no_results = false,
            win = { border = "rounded" },
        },
    },

    {
        "lukas-reineke/indent-blankline.nvim",
        main = "ibl",
        event = "VeryLazy",
        opts = {
            indent = { char = "│", tab_char = "│" },
            scope = {
                enabled = true,
                char = "┃",
                show_start = false,
                show_end = false,
            },
            exclude = {
                filetypes = { "help", "alpha", "NvimTree", "Trouble" },
            },
        },
    },

    {
        "folke/todo-comments.nvim",
        event = { "BufReadPre", "BufNewFile" },
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-telescope/telescope.nvim",
        },
        opts = {
            signs = true,
            sign_priority = 8,
            keywords = {
                FIX = { icon = " ", color = "error", alt = { "BUG", "FIXME", "ISSUE" } },
                TODO = { icon = " ", color = "info" },
                HACK = { icon = " ", color = "warning" },
                WARN = { icon = " ", color = "warning", alt = { "WARNING", "XXX" } },
                PERF = { icon = "󰅒 ", alt = { "OPTIM", "PERFORMANCE" } },
                NOTE = { icon = "󰍨 ", color = "hint", alt = { "INFO" } },
            },
            highlight = { before = "", keyword = "wide", after = "fg" },
        },
        config = function(_, opts)
            require("todo-comments").setup(opts)
            pcall(require("telescope").load_extension, "todo")
        end,
    },

    {
        "NvChad/nvim-colorizer.lua",
        event = { "BufReadPre", "BufNewFile" },
        main = "colorizer",
        opts = {
            user_default_options = {
                RGB = true,
                RRGGBB = true,
                names = false,
                RRGGBBAA = true,
                AARRGGBB = false,
                rgb_fn = true,
                hsl_fn = true,
                css = true,
                css_fn = true,
                mode = "background",
            },
        },
    },

    {
        "stevearc/conform.nvim",
        event = { "BufReadPre", "BufNewFile" },
        cmd = "ConformInfo",
        opts = {
            formatters_by_ft = {
                lua = { "stylua" },
                javascript = { "prettier" },
                javascriptreact = { "prettier" },
                typescript = { "prettier" },
                typescriptreact = { "prettier" },
                html = { "prettier" },
                css = { "prettier" },
                json = { "prettier" },
                yaml = { "prettier" },
                markdown = { "prettier" },
                php = { "php_cs_fixer" },
                python = { "black" },
                cs = { "csharpier" },
            },
            format_on_save = false,
            default_format_opts = { lsp_format = "fallback" },
        },
    },

    {
        "mfussenegger/nvim-dap",
        event = "VeryLazy",
        dependencies = {
            {
                "rcarriga/nvim-dap-ui",
                main = "dapui",
                dependencies = { "nvim-neotest/nvim-nio" },
                opts = {
                    icons = {
                        expanded = "▾",
                        collapsed = "▸",
                        current_frame = "▸",
                    },
                    layouts = {
                        {
                            elements = {
                                { id = "scopes", size = 0.45 },
                                { id = "watches", size = 0.25 },
                                { id = "stacks", size = 0.30 },
                            },
                            size = 42,
                            position = "left",
                        },
                        {
                            elements = {
                                { id = "repl", size = 0.5 },
                                { id = "console", size = 0.5 },
                            },
                            size = 12,
                            position = "bottom",
                        },
                    },
                },
            },
            {
                "theHamsta/nvim-dap-virtual-text",
                main = "nvim-dap-virtual-text",
                opts = {
                    enabled = true,
                    enabled_commands = true,
                    highlight_changed_variables = true,
                },
            },
        },
        config = function()
            local dap = require("dap")
            local dapui = require("dapui")

            dap.listeners.after.event_initialized["dapui_config"] = function()
                dapui.open()
            end
            dap.listeners.before.event_terminated["dapui_config"] = function()
                dapui.close()
            end
            dap.listeners.before.event_exited["dapui_config"] = function()
                dapui.close()
            end
        end,
    },
}
