-- Explorador de proyecto, búsqueda, terminal y ayuda.
return {
    {
        "nvim-tree/nvim-tree.lua",
        lazy = false,
        dependencies = { "nvim-tree/nvim-web-devicons" },
        opts = {
            hijack_cursor = true,
            sync_root_with_cwd = true,
            respect_buf_cwd = true,
            update_focused_file = { enable = true, update_root = false },
            view = {
                width = 34,
                side = "left",
                preserve_window_proportions = true,
            },
            renderer = {
                root_folder_label = ":~:s?$?/…?",
                highlight_git = true,
                highlight_opened_files = "name",
                indent_markers = { enable = true },
                icons = {
                    show = {
                        file = true, folder = true, folder_arrow = true,
                        git = true, diagnostics = true,
                    },
                    glyphs = {
                        default = "󰈔",
                        symlink = "󰌷",
                        bookmark = "󰆤",
                        modified = "●",
                        folder = {
                            arrow_closed = "", arrow_open = "",
                            default = "", open = "", empty = "",
                            empty_open = "", symlink = "", symlink_open = "",
                        },
                        git = {
                            unstaged = "✗", staged = "✓", unmerged = "",
                            renamed = "➜", untracked = "★", deleted = "",
                            ignored = "◌",
                        },
                    },
                },
            },
            filters = { dotfiles = false, custom = { "^.git$" } },
            git = { enable = true, ignore = false },
            diagnostics = {
                enable = true,
                show_on_dirs = true,
                icons = {
                    hint = "󰌵", info = "", warning = "", error = "",
                },
            },
            actions = {
                open_file = { quit_on_open = false, resize_window = true },
            },
        },
        config = function(_, opts)
            require("nvim-tree").setup(opts)
            local tree_api = require("nvim-tree.api")

            -- Muestra el explorador al iniciar y conserva el foco del editor.
            local group = vim.api.nvim_create_augroup("JEEM244ProjectExplorer", { clear = true })
            vim.api.nvim_create_autocmd("VimEnter", {
                group = group,
                once = true,
                callback = function()
                    vim.schedule(function()
                        if vim.fn.argc() > 0 then
                            pcall(tree_api.tree.open, { find_file = true, focus = false })
                        else
                            pcall(tree_api.tree.open, { focus = false })
                        end
                    end)
                end,
            })
        end,
    },

    {
        "nvim-telescope/telescope.nvim",
        cmd = "Telescope",
        dependencies = { "nvim-lua/plenary.nvim" },
        opts = {
            defaults = {
                prompt_prefix = "    BUSCAR: ",
                selection_caret = " 󰜴 ",
                path_display = { "smart" },
                sorting_strategy = "ascending",
                layout_strategy = "horizontal",
                layout_config = {
                    horizontal = { prompt_position = "top", preview_width = 0.58 },
                    width = 0.88,
                    height = 0.82,
                },
                border = true,
                winblend = 3,
                file_ignore_patterns = {
                    "node_modules", ".git/", "vendor", "dist", "build", ".next",
                },
            },
            pickers = {
                find_files = { prompt_title = "ARCHIVOS DEL PROYECTO" },
                live_grep = { prompt_title = "BUSCAR EN EL CÓDIGO" },
                buffers = { prompt_title = "ARCHIVOS ABIERTOS" },
                oldfiles = { prompt_title = "ARCHIVOS RECIENTES" },
                commands = { prompt_title = "COMANDOS DE NEOVIM" },
            },
        },
    },

    {
        "akinsho/toggleterm.nvim",
        cmd = { "ToggleTerm", "TermExec" },
        keys = { [[<C-\>]] },
        opts = {
            size = 16,
            open_mapping = [[<C-\>]],
            hide_numbers = true,
            shade_terminals = true,
            shading_factor = 2,
            direction = "float",
            float_opts = { border = "curved", width = 118, height = 30 },
            close_on_exit = false,
            shell = vim.o.shell,
        },
    },

    {
        "folke/which-key.nvim",
        event = "VeryLazy",
        opts = {
            preset = "helix",
            delay = 250,
            icons = {
                mappings = false,
                breadcrumb = "»",
                separator = "➜",
                group = "+",
            },
            win = { border = "rounded", padding = { 1, 2 } },
            layout = { spacing = 3, align = "left" },
            expand = 0,
        },
        config = function(_, opts)
            local wk = require("which-key")
            wk.setup(opts)
            wk.add({
                { "<leader>b", group = "Archivos abiertos" },
                { "<leader>c", group = "Código / LSP" },
                { "<leader>d", group = "Diagnóstico" },
                { "<leader>f", group = "Buscar" },
                { "<leader>g", group = "Git" },
                { "<leader>s", group = "Dividir ventanas" },
                { "<leader>t", group = "Terminal" },
                { "<leader>x", group = "Problemas / símbolos" },
            })
        end,
    },

    {
        "sudormrfbin/cheatsheet.nvim",
        cmd = { "Cheatsheet", "CheatsheetEdit" },
        dependencies = {
            "nvim-telescope/telescope.nvim",
            "nvim-lua/popup.nvim",
            "nvim-lua/plenary.nvim",
        },
        config = function()
            require("cheatsheet").setup({
                bundled_cheatsheets = true,
                bundled_plugin_cheatsheets = true,
                include_only_installed_plugins = true,
            })
        end,
    },
}
