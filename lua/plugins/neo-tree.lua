return {
  -- Neo-tree: file explorer sidebar.
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons", -- file icons
      "MunifTanjim/nui.nvim",
    },
    cmd = "Neotree",
    keys = {
      { "<leader>e", "<cmd>Neotree toggle<CR>",         desc = "Toggle file explorer" },
      { "<leader>E", "<cmd>Neotree reveal<CR>",         desc = "Reveal current file in explorer" },
      { "<leader>ge", "<cmd>Neotree git_status<CR>",    desc = "Git status (Neo-tree)" },
      { "<leader>be", "<cmd>Neotree buffers<CR>",       desc = "Buffers (Neo-tree)" },
    },
    config = function()
      require("neo-tree").setup({
        close_if_last_window = true, -- close Neo-tree if it's the last window
        filesystem = {
          follow_current_file = { enabled = true }, -- highlight the open buffer
          use_libuv_file_watcher = true,            -- react to external file changes
          filtered_items = {
            hide_dotfiles = false,
            hide_gitignored = false,
          },
        },
        window = {
          width = 32,
        },
      })
    end,
  },
}
