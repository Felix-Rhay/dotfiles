-- Set <space> as the leader key
-- See `:help mapleader`
--  NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
vim.g.mapleader = ' '

require("config.options")
require("config.keymaps")
require("config.diagnostics")
require("config.lazy")
require("config.tabline")
require("config.autocmds")

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "svelte", "javascript", "typescript", "html", "css" },
  callback = function()
    vim.treesitter.start()
  end,
})
