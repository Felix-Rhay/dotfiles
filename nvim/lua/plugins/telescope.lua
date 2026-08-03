return {
    "nvim-telescope/telescope.nvim",
    dependencies = {
        "BurntSushi/ripgrep",
        "nvim-lua/plenary.nvim",
        "sharkdp/fd",
        { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    },
    config = function()
        local telescope = require("telescope");
        local actions = require("telescope.actions")
        local action_state = require("telescope.actions.state")
        telescope.setup({
            defaults = {
                layout_strategy = "horizontal",
                layout_config = {
                    width = 0.95,
                    height = 0.95,
                    preview_width = 0.70,
                },
                path_display = { "smart" },
                mappings = {
                    i = {
                        ["<C-t>"] = function(prompt_bufnr)
                            local entry = action_state.get_selected_entry()
                            local path = entry.path or entry.filename or entry[1]

                            actions.close(prompt_bufnr)

                            -- revenir à la fenêtre précédente (code)
                            vim.cmd("wincmd p")

                            -- nouveau tab
                            vim.cmd("tabnew")

                            -- ouvrir fichier
                            vim.cmd("edit " .. vim.fn.fnameescape(path))

                            -- rouvrir neo-tree
                            vim.cmd("Neotree show left")
                        end
                    }
                }
            },
            pickers = {
                oldfiles = { previewer = false, path_display = {}, },
                buffers = { previewer = false, path_display = {}, },
            },
        });

        local map = vim.keymap.set
        map('n', '<C-f>',
            "<cmd>lua require'telescope.builtin'.find_files({ find_command = {'rg', '--files', '--hidden', '-g', '!.git' }})<cr>",
            { desc = 'Find file' })
        map('n', '<leader>fb', '<cmd>Telescope buffers<cr>', { desc = 'Buffers' })
        map('n', '<leader>fg', '<cmd>Telescope live_grep<cr>', { desc = 'Grep' })
        map('n', '<leader>fj', '<cmd>Telescope jumplist<cr>', { desc = 'Jump list' })
        map('n', '<leader>fr', '<cmd>Telescope oldfiles<cr>', { desc = 'Recent files' })
    end,
}
