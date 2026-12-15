local languages = {
    'python',
    'javascript',
    'typescript',
    'typescriptreact',
    'html',
    'css',
    'lua',
    'vim',
    'vimdoc',
    'bash',
    'json',
    'yaml',
    'sql',
    'c',
    'cpp'
}

vim.api.nvim_create_autocmd('FileType', {
    pattern = languages,
    callback = function()
        vim.treesitter.start()
    end,
})
