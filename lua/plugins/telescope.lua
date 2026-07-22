return {
  {
    "nvim-telescope/telescope.nvim",
    branch = "0.1.x",
    dependencies = {
      "nvim-lua/plenary.nvim",          -- required
      "nvim-tree/nvim-web-devicons",    -- icons in results
      {
        -- Native fzf sorter for much faster fuzzy matching. Builds with `make`.
        "nvim-telescope/telescope-fzf-native.nvim",
        build = "make",
      },
    },
    cmd = "Telescope",
    keys = {
      { "<leader>ff", "<cmd>Telescope find_files<CR>",  desc = "Find files" },
      { "<leader>fg", "<cmd>Telescope live_grep<CR>",   desc = "Live grep (ripgrep)" },
      { "<leader>fb", "<cmd>Telescope buffers<CR>",     desc = "Find buffers" },
      { "<leader>fh", "<cmd>Telescope help_tags<CR>",   desc = "Find help" },
      { "<leader>fr", "<cmd>Telescope oldfiles<CR>",    desc = "Recent files" },
      { "<leader>fw", "<cmd>Telescope grep_string<CR>", desc = "Grep word under cursor" },
      { "<leader>fd", "<cmd>Telescope diagnostics<CR>", desc = "Find diagnostics" },
    },
    config = function()
      local telescope = require("telescope")
      telescope.setup({
        defaults = {
          path_display = { "truncate" },
          mappings = {
            i = {
              ["<C-j>"] = require("telescope.actions").move_selection_next,
              ["<C-k>"] = require("telescope.actions").move_selection_previous,
              ["<C-q>"] = require("telescope.actions").send_selected_to_qflist,
            },
          },
        },
      })
      pcall(telescope.load_extension, "fzf")
    end,
  },
}
