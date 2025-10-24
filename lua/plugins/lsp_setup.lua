return {
    {
        "neovim/nvim-lspconfig", -- Main Plugin
        event = "BufReadPre",
        dependencies = {
            -- Gestión de Servidores (¡Nueva Adición!)
            "williamboman/mason.nvim",
            "williamboman/mason-lspconfig.nvim",
            
            -- Autocomplete (Tus plugins)
            "hrsh7th/nvim-cmp",
            "hrsh7th/cmp-nvim-lsp",
            "L3MON4D3/LuaSnip",
            "saadparwaiz1/cmp_luasnip",
            
            -- Advanced UI plugins (Tus plugins)
            "onsails/lspkind.nvim",
            "j-hui/fidget.nvim",
        },
        config = function()
            local lspconfig = require("lspconfig")
            local cmp = require("cmp")
            local luasnip = require("luasnip")

            -- 1. Configuración de nvim-cmp
            cmp.setup({
                snippet = { expand = function(args) luasnip.lsp_expand(args.body) end, },
                mapping = cmp.mapping.preset.insert({
                    ["<C-Space>"] = cmp.mapping.complete(),
                    ["<CR>"] = cmp.mapping.confirm({ select = true }),
                    ["<C-n>"] = cmp.mapping.select_next_item({ behavior = cmp.SelectBehavior.Insert }),
                    ["<C-p>"] = cmp.mapping.select_prev_item({ behavior = cmp.SelectBehavior.Insert }),
                }),
                sources = cmp.config.sources({
                    { name = "nvim_lsp" },
                    { name = "luasnip" },
                    { name = "buffer" },
                    { name = "path" },
                }),
                formatting = {
                    format = require("lspkind").cmp_format, -- Integrar lspkind
                },
            })

            -- 2. Configuración de Mason y Fidget
            require("mason").setup({
                -- Asegúrate de que los servidores estén instalados automáticamente
                ensure_installed = { "lua-language-server", "zls" }, 
            })
            require("fidget").setup({})

            -- 3. Configuración del 'on_attach' y servidores con Mason
            local on_attach = function(client, bufnr)
                -- Aquí puedes añadir tus mapeos de teclado para 'gd', 'K', etc.
            end

            local servers = require("mason-lspconfig").get_installed_servers()
            
            for _, server_name in ipairs(servers) do
                local final_config = {
                    on_attach = on_attach,
                    capabilities = require("cmp_nvim_lsp").default_capabilities(),
                }
                
                -- Carga la configuración modular (tu patrón original)
                -- Asegúrate de que tus archivos estén en ~/.config/nvim/lua/plugins/lsp/
                local config_ok, server_config = pcall(require, "plugins.lsp." .. server_name)
                
                if config_ok and server_config and type(server_config) == 'table' then
                    -- Fusionar la configuración específica del servidor
                    final_config = vim.tbl_deep_extend("force", final_config, server_config)
                end
                
                lspconfig[server_name].setup(final_config)
            end
        end,
    },
}
