-- Treesitter syntax highlighting (legacy-compatible configuration API).
local ts_ok, ts = pcall(require, "nvim-treesitter.configs")
if ts_ok then
    ts.setup({
        ensure_installed = {
            "lua", "vim", "vimdoc", "query", "bash", "powershell",
            "html", "css", "javascript", "typescript", "tsx", "json",
            "php", "python", "c_sharp", "sql", "markdown", "markdown_inline",
        },
        highlight = { enable = true },
        indent = { enable = true },
        auto_install = true,
    })
end

-- Completion
local cmp_ok, cmp = pcall(require, "cmp")
if cmp_ok then
    local luasnip_ok, luasnip = pcall(require, "luasnip")
    if luasnip_ok then
        require("luasnip.loaders.from_vscode").lazy_load()
    end

    cmp.setup({
        snippet = {
            expand = function(args)
                if luasnip_ok then luasnip.lsp_expand(args.body) end
            end,
        },
        mapping = cmp.mapping.preset.insert({
            ["<C-Space>"] = cmp.mapping.complete(),
            ["<CR>"] = cmp.mapping.confirm({ select = false }),
            ["<Tab>"] = cmp.mapping(function(fallback)
                if cmp.visible() then
                    cmp.select_next_item()
                elseif luasnip_ok and luasnip.expand_or_jumpable() then
                    luasnip.expand_or_jump()
                else
                    fallback()
                end
            end, { "i", "s" }),
            ["<S-Tab>"] = cmp.mapping(function(fallback)
                if cmp.visible() then
                    cmp.select_prev_item()
                elseif luasnip_ok and luasnip.jumpable(-1) then
                    luasnip.jump(-1)
                else
                    fallback()
                end
            end, { "i", "s" }),
        }),
        sources = cmp.config.sources({
            { name = "nvim_lsp" },
            { name = "luasnip" },
            { name = "path" },
            { name = "buffer" },
        }),
    })
end

-- Autopairs
local pairs_ok, autopairs = pcall(require, "nvim-autopairs")
if pairs_ok then
    autopairs.setup({})
    local cmp_status, cmp_plugin = pcall(require, "cmp")
    if cmp_status then
        local cmp_autopairs = require("nvim-autopairs.completion.cmp")
        cmp_plugin.event:on("confirm_done", cmp_autopairs.on_confirm_done())
    end
end

-- Comment toggling
local comment_ok, comment = pcall(require, "Comment")
if comment_ok then comment.setup() end

-- Install language servers through Mason.
local mason_ok, mason = pcall(require, "mason")
if mason_ok then
    mason.setup({
        ui = {
            border = "rounded",
            icons = {
                package_installed = "✓",
                package_pending = "➜",
                package_uninstalled = "✗",
            },
        },
    })
end

local mason_lsp_ok, mason_lsp = pcall(require, "mason-lspconfig")
if mason_lsp_ok then
    mason_lsp.setup({
        ensure_installed = {
            "lua_ls", "pyright", "ts_ls", "html", "cssls",
            "jsonls", "intelephense", "powershell_es",
        },
        automatic_enable = false,
    })
end

-- Instalar herramientas de formato desde Mason.
local tool_installer_ok, tool_installer = pcall(require, "mason-tool-installer")
if tool_installer_ok then
    tool_installer.setup({
        ensure_installed = { "prettier", "stylua", "black", "php-cs-fixer" },
        auto_update = false,
        run_on_start = true,
        start_delay = 3000,
    })
end

-- LSP configuration.
local capabilities = vim.lsp.protocol.make_client_capabilities()
local cmp_lsp_ok, cmp_lsp = pcall(require, "cmp_nvim_lsp")
if cmp_lsp_ok then
    capabilities = cmp_lsp.default_capabilities(capabilities)
end

local servers = {
    lua_ls = {},
    pyright = {},
    ts_ls = {},
    html = {},
    cssls = {},
    jsonls = {},
    intelephense = {},
    powershell_es = {},
}

for server, config in pairs(servers) do
    config.capabilities = capabilities

    -- Neovim 0.11+: use the native LSP configuration API.
    if vim.lsp.config and vim.lsp.enable then
        vim.lsp.config(server, config)
        vim.lsp.enable(server)
    else
        -- Neovim 0.10 compatibility.
        local lspconfig_ok, lspconfig = pcall(require, "lspconfig")
        if lspconfig_ok then
            local ok_server, server_config = pcall(function()
                return lspconfig[server]
            end)
            if ok_server and server_config then
                server_config.setup(config)
            end
        end
    end
end

-- Diagnostics appearance.
vim.diagnostic.config({
    virtual_text = false,
    signs = true,
    underline = false,
    update_in_insert = false,
    severity_sort = true,
    float = { border = "rounded", source = "if_many" },
})
