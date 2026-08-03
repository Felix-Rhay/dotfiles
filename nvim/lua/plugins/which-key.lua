return {
    "folke/which-key.nvim",
    event = "VeryLazy",
    config = function()
        local wk = require("which-key")

        wk.setup()

        for i = 1, 9 do
            vim.keymap.set('n', '<leader>' .. i, i .. 'gt', { desc = 'Go to tab ' .. i })
            wk.add({ "<leader>" .. i, i .. "gt", hidden = true })
        end
    end,
}
