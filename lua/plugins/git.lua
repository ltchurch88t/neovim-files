return {
  -- Neogit: full git UI (staging, commit, push, log). Pairs with gitsigns,
  -- which stays responsible for the gutter + per-hunk actions (<leader>h*).
  -- Diffview provides the side-by-side diff and file-history views.
  {
    "NeogitOrg/neogit",
    cmd = "Neogit",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "sindrets/diffview.nvim",
      "nvim-telescope/telescope.nvim",
    },
    keys = {
      { "<leader>gg", "<cmd>Neogit<CR>",                desc = "Neogit (status)" },
      { "<leader>gc", "<cmd>Neogit commit<CR>",         desc = "Neogit commit" },
      { "<leader>gd", "<cmd>DiffviewOpen<CR>",          desc = "Diff view (working tree)" },
      { "<leader>gh", "<cmd>DiffviewFileHistory %<CR>", desc = "File history (current file)" },
    },
    config = function()
      require("neogit").setup({})
    end,
  },
}
