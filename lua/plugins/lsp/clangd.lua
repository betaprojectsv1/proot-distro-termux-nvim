return {
  config = {
    -- El comando exacto para iniciar clangd.
    -- Asume que 'clangd' está disponible en el PATH de su entorno (proot-distro).
    cmd = { "clangd" },

    -- Ajustes para el servidor clangd
    settings = {
      -- Las configuraciones específicas del servidor (opcional)
      clangd = {
        -- Argumentos que se pasan al proceso clangd
        arguments = {
          -- Permite que clangd sugiera correcciones de código
          "-enable-suggest-fixits",
          -- Define el estándar de C por defecto (puede ajustarlo según sus necesidades)
          "-std=c11",
          -- Permite que clangd obtenga banderas de compilación si no hay compile_commands.json
          -- "-compile-flags-from-compilation-database=true",
        },
      },
    },

    -- Define cómo nvim-lspconfig identifica la carpeta raíz de su proyecto.
    -- clangd busca estos archivos para saber las banderas de compilación.
    root_dir = require("lspconfig.util").root_pattern(
      "compile_commands.json", -- El archivo clave para proyectos CMake/Bear
      "compile_flags.txt",
      ".git"
    ),

    -- (Opcional) Esta es una función que se ejecuta al iniciar clangd,
    -- ideal para mapeos de teclas o autocomandos específicos.
    on_attach = function(client, bufnr)
      -- Por ejemplo, mapeos de teclas específicos para C/C++ aquí.
    end,
  },
}
