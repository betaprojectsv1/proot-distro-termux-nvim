return {
    {
        'nvim-telescope/telescope.nvim',
        tag = '0.1.8',
        dependencies = {
            'nvim-lua/plenary.nvim'
        },
        
        -- Añade la sección 'config' para establecer las opciones y mapeos
        config = function()
            local builtin = require("telescope.builtin")
            
            -- Configuración de Telescope (opcional, pero buena práctica)
            require("telescope").setup({
                defaults = {
                    -- Puedes añadir opciones predeterminadas aquí
                },
            })

            -- Mapeo de Teclas: Ctrl + s para encontrar archivos
            -- Usamos el modo normal ('n')
            vim.api.nvim_set_keymap(
                'n', 
                '<C-s>', 
                '<cmd>lua require("telescope.builtin").find_files()<CR>', 
                { noremap = true, silent = true }
            )

            -- Recomendación: Mapeo común para la búsqueda de texto (live_grep)
            vim.api.nvim_set_keymap(
                'n', 
                '<leader>g', 
                '<cmd>lua require("telescope.builtin").live_grep()<CR>', 
                { noremap = true, silent = true }
            )
        end
    }
}
