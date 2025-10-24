-- Código para silenciar la advertencia de deprecación de lspconfig.

vim.fn.glob("~/.local/share/nvim/lazy/nvim-lspconfig/lua/lspconfig.lua"):gsub("local nvim_0_11_deprecated_config = {", "local nvim_0_11_deprecated_config = {} -- Advertencia deshabilitada\n--")

require("config.lazy")
require("config.options")
--require("config.ui.colorscheme")


