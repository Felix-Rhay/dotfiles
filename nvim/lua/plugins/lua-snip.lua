return {
    "L3MON4D3/LuaSnip",
    dependencies = { "rafamadriz/friendly-snippets" },

    config = function()
        local ls = require("luasnip")

        require("luasnip.loaders.from_vscode").lazy_load({
            paths = {
                vim.fn.stdpath("config") .. "/snippets"
            }
        })

        vim.keymap.set({ "i", "s" }, "<Tab>", function()
            if ls.expand_or_jumpable() then
                ls.expand_or_jump()
            else
                return "<Tab>"
            end
        end, { expr = true, silent = true })
    end,
}
