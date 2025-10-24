return {

  config = {
    -- Ajustes específicos del servidor ZLS (Zig Language Server)
    settings = {
      -- El campo 'zls' contiene las configuraciones que el servidor ZLS entiende.
      zls = {
      },
    },
    
    root_dir = require("lspconfig.util").root_pattern(
      "build.zig",
      ".git",
      "zig.mod",
      "zig.lock"
    ),
    
  },
}
