-- Reúne las especificaciones por área para mantener la configuración ordenada.
local plugins = {}

vim.list_extend(plugins, require("plugins.ui"))
vim.list_extend(plugins, require("plugins.editor"))
vim.list_extend(plugins, require("plugins.coding"))
vim.list_extend(plugins, require("plugins.ide"))
vim.list_extend(plugins, require("plugins.git"))

return plugins
