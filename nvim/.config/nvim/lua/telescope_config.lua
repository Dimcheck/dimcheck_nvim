local telescope = require('telescope')
local builtin = require('telescope.builtin')
local actions = require('telescope.actions')

telescope.setup({
    defaults = {
        mappings = {
            i = {
                ["<CR>"] = actions.select_tab,
            },
            n = {
                ["<CR>"] = actions.select_tab,
            },
        },
        file_ignore_patterns = {
            "node_modules",
            "%.git/"
        }
    }
})

-- Keybindings
vim.keymap.set('n', '<C-p>', builtin.find_files, {
    desc = 'Find files'
})

vim.keymap.set('n', '<leader>fg', builtin.live_grep, {
    desc = 'Live grep'
})

vim.keymap.set('n', '<leader>fb', builtin.buffers, {
    desc = 'Find buffers'
})

vim.keymap.set('n', '<leader>fh', builtin.help_tags, {
    desc = 'Find help tags'
})
