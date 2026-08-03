return {
    'Ferouk/bearded-nvim',
    name = 'bearded',
    priority = 1000,
    build = function()
        local doc = vim.fs.joinpath(vim.fn.stdpath 'data', 'lazy', 'bearded', 'doc')
        pcall(vim.cmd, 'helptags ' .. doc)
    end,
    config = function()
        require('bearded').setup {
            flavor = 'vivid-black',
            transparent = true,
            bold = true,
            italic = true,
        }

        vim.cmd.colorscheme("bearded")

        vim.api.nvim_set_hl(0, "Visual", { bg = "#3E4452", fg = nil, })
        vim.api.nvim_set_hl(0, "NeoTreeFileNameOpened", { fg = "#FF478D", bold = true, })
        -- Lua
        vim.api.nvim_set_hl(0, "PmenuSel", { bg = "#141417", fg = "#FF478D" })

        vim.api.nvim_set_hl(0, "Pmenu", { bg = "#141417", fg = "#C5C5CB" })

        vim.api.nvim_set_hl(0, "Search", { bg = "#28A9FF", fg = "#FFFFFF" })

        vim.api.nvim_set_hl(0, "IncSearch", { bg = "#28A9FF", fg = "#FFFFFF" })

        vim.api.nvim_set_hl(0, "CurSearch", { bg = "#FF478D", fg = "#28A9FF" })

        vim.api.nvim_set_hl(0, "TabLineSel", { fg = "#FF478D", })

        vim.api.nvim_set_hl(0, "DiffAdd", {
            bg = "#002600",
        })

        vim.api.nvim_set_hl(0, "DiffDelete", {
            bg = "#4F1010",
            fg = "#1e1e1e"
        })

        vim.api.nvim_set_hl(0, "DiffChange", {
            bg = "#1e1e1e",
        })

        vim.api.nvim_set_hl(0, "DiffText", {
            bg = "#272A33",
            bold = true,
        })
    end,
}
