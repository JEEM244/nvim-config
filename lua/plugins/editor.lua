-- File explorer
local tree_ok, tree = pcall(require, "nvim-tree")
if tree_ok then
    tree.setup({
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
    })
end

-- Telescope
local telescope_ok, telescope = pcall(require, "telescope")
if telescope_ok then
    telescope.setup({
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
    })
end

-- Terminal
local terminal_ok, toggleterm = pcall(require, "toggleterm")
if terminal_ok then
    toggleterm.setup({
        size = 16,
        open_mapping = [[<C-\>]],
        hide_numbers = true,
        shade_terminals = true,
        shading_factor = 2,
        direction = "float",
        float_opts = { border = "curved", width = 110, height = 28 },
        close_on_exit = false,
        shell = vim.o.shell,
    })
end

-- Which-key
local wk_ok, wk = pcall(require, "which-key")
if wk_ok then
    wk.setup({})
end
