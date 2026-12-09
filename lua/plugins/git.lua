-- Git signs in the sign column.
local signs_ok, gitsigns = pcall(require, "gitsigns")
if signs_ok then
    gitsigns.setup({
        signs = {
            add = { text = "▎" },
            change = { text = "▎" },
            delete = { text = "" },
            topdelete = { text = "" },
            changedelete = { text = "▎" },
            untracked = { text = "┆" },
        },
        current_line_blame = false,
    })
end

-- Neogit is optional; it opens a full Git interface.
local neogit_ok, neogit = pcall(require, "neogit")
if neogit_ok then
    neogit.setup({ })
end
