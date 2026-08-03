-- Clear highlights on search when pressing <Esc> in normal mode
--  See `:help hlsearch`
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })

vim.keymap.set('n', '<C-d>', '<C-d>zz')
vim.keymap.set('n', '<C-u>', '<C-u>zz')

for i = 1, 9 do
    vim.keymap.set('n', '<leader>' .. i, i .. 'gt', { desc = 'Go to tab ' .. i })
end

-- vim.keymap.set('n', '<leader>e', ':Neotree action=focus<CR>', { desc = 'Show file explorer' })
vim.keymap.set('n', '<leader>e', ':Neotree toggle<CR>', { desc = 'Show file explorer' })

vim.keymap.set('n', '<C-a>', 'ggVG')

vim.keymap.set('n', '<C-s>', ':lua vim.lsp.buf.format()<CR>:wa<CR>')

vim.keymap.set('t', '<Esc>', [[<C-\><C-n>]], { noremap = true, silent = true })

vim.keymap.set('n', '<leader>x', ':tabclose<CR>', { desc = 'Close tab' })

vim.keymap.set('n', '<leader>d', function()
    local wins = vim.api.nvim_tabpage_list_wins(0)

    if #wins < 2 then
        vim.cmd("CodeDiff")
        vim.notify("Diff requires at least 2 windows opened", vim.log.levels.WARN)
        return
    end

    vim.cmd("Neotree close")

    local buf1 = vim.api.nvim_win_get_buf(wins[1])
    local buf2 = vim.api.nvim_win_get_buf(wins[2])

    local path1 = vim.api.nvim_buf_get_name(buf1)
    local path2 = vim.api.nvim_buf_get_name(buf2)

    if path1 == "" or path2 == "" then
        vim.notify("One of the buffers has no file path", vim.log.levels.ERROR)
        return
    end

    vim.cmd({
        cmd = "CodeDiff",
        args = { "file", path1, path2 }
    })
end, { desc = "CodeDiff toggle" }) -- vim.keymap.set('n', '<leader>d', function()
