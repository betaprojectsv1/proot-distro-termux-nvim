return {
    {
        'akinsho/toggleterm.nvim', 
        version = "*",
        -- Aquí añadimos la configuración
        config = function()
            -- 1. Configuración principal de Toggleterm
            require('toggleterm').setup({
                size = 20, -- Tamaño de la ventana (20 líneas de alto)
                open_mapping = [[<C-t>]], -- Mapeo para abrir/cerrar (lo usaremos para ambos)
                hide_numbers = true, -- Oculta los números de línea en la terminal
                direction = 'float', -- Terminal flotante (se ve mejor)
                close_on_exit = true, -- Cierra la terminal cuando el proceso termina
            })

            -- 2. Mapeos de Teclas para Control+t y Control+x

            -- Mapeo para ABRIR/CERRAR (Toggle) con Control + t
            -- El comando :ToggleTerm se encarga de abrir si está cerrada, y cerrar si está abierta.
            vim.api.nvim_set_keymap('n', '<C-t>', ':ToggleTerm<CR>', { noremap = true, silent = true })
            vim.api.nvim_set_keymap('t', '<C-t>', '<C-\\><C-n>:ToggleTerm<CR>', { noremap = true, silent = true })

            -- Mapeo para CERRAR SOLO con Control + x
            -- Este mapeo solo es necesario en el MODO TERMINAL (modo 't').
            -- Cierra la terminal y regresa al modo normal.
            vim.api.nvim_set_keymap('t', '<C-x>', '<C-\\><C-n>:q<CR>', { noremap = true, silent = true })
        end
    },
}
