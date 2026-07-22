return {
  -- toggleterm: a togglable terminal for the dev server / tests. <C-\> toggles
  -- the last terminal; the <leader>t* maps open specific layouts.
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    keys = {
      { [[<C-\>]], desc = "Toggle terminal" },
      { "<leader>tf", "<cmd>ToggleTerm direction=float<CR>",           desc = "Terminal (float)" },
      { "<leader>th", "<cmd>ToggleTerm direction=horizontal<CR>",      desc = "Terminal (horizontal)" },
      { "<leader>tv", "<cmd>ToggleTerm direction=vertical size=80<CR>", desc = "Terminal (vertical)" },
    },
    config = function()
      require("toggleterm").setup({
        open_mapping = [[<C-\>]],
        direction = "float",
        float_opts = { border = "curved" },
      })

      -- Make <C-h/j/k/l> escape the terminal into window navigation, matching
      -- the normal-mode window maps in config/keymaps.lua.
      vim.api.nvim_create_autocmd("TermOpen", {
        pattern = "term://*toggleterm#*",
        callback = function()
          local o = { buffer = 0 }
          vim.keymap.set("t", "<C-h>", [[<Cmd>wincmd h<CR>]], o)
          vim.keymap.set("t", "<C-j>", [[<Cmd>wincmd j<CR>]], o)
          vim.keymap.set("t", "<C-k>", [[<Cmd>wincmd k<CR>]], o)
          vim.keymap.set("t", "<C-l>", [[<Cmd>wincmd l<CR>]], o)
        end,
      })
    end,
  },
}
