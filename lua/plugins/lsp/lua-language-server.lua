-- ~/.config/nvim/lua/plugins/lsp/lua-language-server.lua

return {
  config = {
    settings = {
      Lua = {
        -- Permite que el LSP reconozca la API de Neovim
        diagnostics = {
          globals = { 'vim' },
        },
        -- Configuración de análisis del espacio de trabajo
        workspace = {
          library = {
            -- Añade los archivos de runtime de Neovim a la biblioteca del LSP
            [vim.fn.expand("$VIMRUNTIME/lua")] = true,
            [vim.fn.expand("$VIMRUNTIME/lua/vim/lsp")] = true,
          },
          -- Deshabilita la recolección de telemetría
          telemetry = {
            enable = false,
          },
        },
        -- Configuración de formateo (opcional)
        format = {
          enable = true,
          defaultEngine = 'lua-format', -- Asegúrate de que lua-format esté instalado via Mason si lo usas
        },
      },
    },
  },
}
