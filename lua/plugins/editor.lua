-- Navegación, terminal y ayuda visual.
return {
    {
        "nvim-tree/nvim-tree.lua",
        cmd = {
            "NvimTreeToggle",
            "NvimTreeOpen",
            "NvimTreeClose",
            "NvimTreeFocus",
            "NvimTreeFindFile",
        },
        dependencies = { "nvim-tree/nvim-web-devicons" },
        opts = {
            hijack_cursor = true,
            sync_root_with_cwd = true,
            respect_buf_cwd = true,
            view = { width = 34, side = "left" },
            renderer = {
                root_folder_label = false,
                highlight_git = true,
                indent_markers = { enable = true },
                icons = {
                    show = { file = true, folder = true, folder_arrow = true, git = true },
                },
            },
            filters = { dotfiles = false },
            git = { enable = true, ignore = false },
            actions = { open_file = { quit_on_open = false } },
        },
    },

    {
        "nvim-telescope/telescope.nvim",
        cmd = "Telescope",
        dependencies = { "nvim-lua/plenary.nvim" },
        opts = {
            defaults = {
                prompt_prefix = "    ",
                selection_caret = "  ",
                path_display = { "smart" },
                sorting_strategy = "ascending",
                layout_config = {
                    horizontal = { prompt_position = "top", preview_width = 0.55 },
                    width = 0.88,
                    height = 0.82,
                },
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
            float_opts = { border = "curved", width = 110, height = 28 },
            close_on_exit = false,
            shell = vim.o.shell,
        },
    },

    {
        "folke/which-key.nvim",
        event = "VeryLazy",
        opts = {
            preset = "modern",
            delay = 350,
            spec = {
                { "<leader>b", group = "Buffers" },
                { "<leader>f", group = "Buscar" },
                { "<leader>g", group = "Git" },
                { "<leader>s", group = "Ventanas" },
                { "<leader>t", group = "Terminal" },
                { "<leader>c", group = "Código" },
            },
            win = {
                border = "rounded",
                padding = { 1, 2 },
                title = true,
                title_pos = "center",
            },
            layout = {
                width = { min = 20 },
                spacing = 2,
            },
            icons = {
                mappings = false,
                breadcrumb = "»",
                separator = "›",
                group = "+",
            },
            plugins = {
                marks = true,
                registers = true,
                spelling = { enabled = true, suggestions = 15 },
                presets = {
                    operators = true,
                    motions = true,
                    text_objects = true,
                    windows = true,
                    nav = true,
                    z = true,
                    g = true,
                },
            },
        },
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
