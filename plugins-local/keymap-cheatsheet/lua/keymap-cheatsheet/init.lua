-- keymap-cheatsheet: a Telescope picker (bound to <leader>?) that lists your
-- keymaps grouped by function. It's a curated reference table — keep the
-- `sections` list below in sync when you add/change mappings.
local M = {}

-- Each section is { "Category", { { "keys", "description" }, ... } }.
-- Order here is the order shown before you start typing to fuzzy-filter.
local sections = {
  { "General", {
    { "<leader>nh", "Clear search highlight" },
    { "<C-h/j/k/l>", "Move between windows" },
    { "<leader>sv", "Split vertically" },
    { "<leader>sh", "Split horizontally" },
    { "<leader>sc", "Close split" },
    { "<S-l> / <S-h>", "Next / previous buffer" },
    { "<leader>bd", "Delete buffer" },
    { "J / K (visual)", "Move selection down / up" },
    { "<leader>?", "This cheatsheet" },
  } },

  { "Find (Telescope)", {
    { "<leader>ff", "Find files" },
    { "<leader>fg", "Live grep (ripgrep)" },
    { "<leader>fb", "Find buffers" },
    { "<leader>fh", "Find help tags" },
    { "<leader>fr", "Recent files" },
    { "<leader>fw", "Grep word under cursor" },
    { "<leader>fd", "Find diagnostics" },
    { "<leader>ft", "Find todos" },
  } },

  { "Explorer (Neo-tree)", {
    { "<leader>e", "Toggle file explorer" },
    { "<leader>E", "Reveal current file" },
    { "<leader>ge", "Git status (Neo-tree)" },
    { "<leader>be", "Buffers (Neo-tree)" },
  } },

  { "LSP", {
    { "gd", "Go to definition" },
    { "gD", "Go to declaration" },
    { "gr", "References" },
    { "gi", "Go to implementation" },
    { "K", "Hover docs" },
    { "<leader>rn", "Rename symbol" },
    { "<leader>ca", "Code action" },
    { "<leader>d", "Line diagnostics" },
    { "[d / ]d", "Previous / next diagnostic" },
    { "<leader>o", "Toggle symbols outline" },
  } },

  { "Code (Format/Lint)", {
    { "<leader>cf", "Format buffer (auto on save)" },
    { "<leader>cl", "Lint buffer (auto on save)" },
    { ":FormatDisable", "Turn off format-on-save" },
    { ":FormatEnable", "Turn format-on-save back on" },
  } },

  { "Diagnostics (Trouble)", {
    { "<leader>xx", "Diagnostics" },
    { "<leader>xX", "Buffer diagnostics" },
    { "<leader>xq", "Quickfix list" },
    { "<leader>xl", "Location list" },
    { "<leader>xt", "Todos" },
  } },

  { "Git", {
    { "]h / [h", "Next / previous hunk" },
    { "<leader>hp", "Preview hunk" },
    { "<leader>hs", "Stage hunk" },
    { "<leader>hr", "Reset hunk" },
    { "<leader>hb", "Blame line" },
    { "<leader>gg", "Neogit (status)" },
    { "<leader>gc", "Neogit commit" },
    { "<leader>gd", "Diff view (working tree)" },
    { "<leader>gh", "File history (current file)" },
  } },

  { "Motion / Navigation", {
    { "s + 2 chars", "Flash jump" },
    { "S", "Flash Treesitter" },
    { "af / if", "Function text object (outer/inner)" },
    { "ac / ic", "Class text object (outer/inner)" },
    { "aa / ia", "Parameter text object (outer/inner)" },
    { "]f / [f", "Next / previous function" },
    { "]c / [c", "Next / previous class" },
    { "]t / [t", "Next / previous todo comment" },
    { "n / N", "Search next / prev (centered)" },
    { "<C-d> / <C-u>", "Half-page down / up (centered)" },
  } },

  { "Editing", {
    { "gcc", "Toggle comment line" },
    { "gc (visual)", "Toggle comment selection" },
    { "ysiw)", "Surround word with ()" },
    { 'cs"\'', "Change surrounding \" to '" },
    { "dst", "Delete surrounding tag" },
    { "S (visual)", "Surround selection" },
  } },

  { "Session", {
    { "<leader>qs", "Restore session (cwd)" },
    { "<leader>ql", "Restore last session" },
    { "<leader>qd", "Stop saving session" },
  } },

  { "Terminal", {
    { "<C-\\>", "Toggle terminal" },
    { "<leader>tf", "Terminal (float)" },
    { "<leader>th", "Terminal (horizontal)" },
    { "<leader>tv", "Terminal (vertical)" },
  } },
}

function M.open()
  local pickers = require("telescope.pickers")
  local finders = require("telescope.finders")
  local conf = require("telescope.config").values
  local actions = require("telescope.actions")
  local themes = require("telescope.themes")
  local entry_display = require("telescope.pickers.entry_display")

  -- Flatten sections into a single list of entries for the finder.
  local items = {}
  for _, section in ipairs(sections) do
    local category = section[1]
    for _, m in ipairs(section[2]) do
      items[#items + 1] = { category = category, keys = m[1], desc = m[2] }
    end
  end

  -- Three aligned columns: category | keys | description.
  local displayer = entry_display.create({
    separator = "  ",
    items = {
      { width = 22 },
      { width = 18 },
      { remaining = true },
    },
  })

  local function make_display(entry)
    return displayer({
      { entry.value.category, "Type" },
      { entry.value.keys, "Constant" },
      { entry.value.desc, "Comment" },
    })
  end

  pickers.new(themes.get_dropdown({
    layout_config = { width = 0.75, height = 0.8 },
  }), {
    prompt_title = "Keymaps (by function)",
    finder = finders.new_table({
      results = items,
      entry_maker = function(item)
        return {
          value = item,
          display = make_display,
          -- Everything is searchable: type "git", "format", "<leader>f", etc.
          ordinal = table.concat({ item.category, item.keys, item.desc }, " "),
        }
      end,
    }),
    sorter = conf.generic_sorter({}),
    attach_mappings = function(prompt_bufnr)
      -- This is a reference view; <CR> just closes it (no command is run).
      actions.select_default:replace(function()
        actions.close(prompt_bufnr)
      end)
      return true
    end,
  }):find()
end

return M
