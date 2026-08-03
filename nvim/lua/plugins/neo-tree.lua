return {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-tree/nvim-web-devicons",
        "MunifTanjim/nui.nvim",
    },
    opts = {
        filesystem = {
            filtered_items = {
                hide_dotfiles = false,
                hide_gitignored = true,
            },
            follow_current_file = {
                enabled = true,
                leave_dirs_open = true,
            },
            hijack_netrw_behavior = "open_default",
            use_libuv_file_watcher = true,
            window = { width = "20%" },
        },
        default_component_configs = {
            name = {
                -- clé pour changer le highlight du fichier ouvert
                highlight_opened_files = "NeoTreeFileNameOpened",
            },
        },

        event_handlers = {
            {
                event = "neo_tree_buffer_enter",
                handler = function(arg)
                    vim.cmd [[setlocal relativenumber]]
                end,
            },
        },

        window = {
            mappings = {
                ["<C-f>"] = function()
                    require("telescope.builtin").find_files()
                end,
                ["t"] = function(state)
                    local node = state.tree:get_node()
                    local path = node:get_id()

                    vim.cmd("winc p")
                    vim.cmd("tabnew")
                    vim.cmd("Neotree show left")
                    vim.cmd("edit " .. vim.fn.fnameescape(path))
                end,
            },
        },
    },
}
