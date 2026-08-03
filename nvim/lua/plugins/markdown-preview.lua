return {
    "iamcco/markdown-preview.nvim",

    ft = { "markdown" },

    build = "cd app && yarn install",

    config = function()
        vim.g.mkdp_filetypes = { "markdown" }
        vim.g.mkdp_auto_start = 0
        vim.g.mkdp_auto_close = 0
    end,
}
