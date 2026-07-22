return {
  -- Local custom plugin: a categorized, fuzzy-searchable keymap cheatsheet.
  -- Lives in plugins-local/keymap-cheatsheet/; loaded on-demand by <leader>?.
  {
    dir = vim.fn.stdpath("config") .. "/plugins-local/keymap-cheatsheet",
    name = "keymap-cheatsheet",
    dependencies = { "nvim-telescope/telescope.nvim" },
    keys = {
      {
        "<leader>?",
        function()
          require("keymap-cheatsheet").open()
        end,
        desc = "Keymap cheatsheet",
      },
    },
  },
}
