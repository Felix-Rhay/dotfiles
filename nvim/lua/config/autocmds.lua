vim.api.nvim_create_autocmd("BufEnter", {
    callback = function()
        local neo_tree_windows = {}

        for _, win in ipairs(vim.api.nvim_list_wins()) do
            local buf = vim.api.nvim_win_get_buf(win)
            local filetype = vim.bo[buf].filetype

            if filetype == "neo-tree" then
                table.insert(neo_tree_windows, win)
            end
        end

        -- Si on entre dans un vrai fichier, fermer Neo-tree
        if vim.bo.filetype ~= "neo-tree" then
            for _, win in ipairs(neo_tree_windows) do
                vim.api.nvim_win_close(win, true)
            end
        end
    end,
})
