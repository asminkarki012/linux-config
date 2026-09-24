-- lua/plugins/terminal.lua

-- Opens (or toggles) a terminal at the given position.
-- A count before the keys picks the terminal number: 2<leader>Th = horizontal #2
local function term(pos, size)
  return function()
    Snacks.terminal(nil, {
      count = vim.v.count1,
      env = { TERM_POS = pos }, -- keeps horizontal/vertical/float terminals separate
      win = { position = pos, height = size.height, width = size.width },
    })
  end
end

return {
  {
    "folke/snacks.nvim",
    keys = {
      { "<leader>Th", term("bottom", { height = 0.3 }), desc = "Terminal (horizontal)" },
      { "<leader>Tv", term("right", { width = 0.4 }), desc = "Terminal (vertical)" },
      { "<leader>Tf", term("float", {}), desc = "Terminal (float)" },

      -- toggle all terminals: hide if any is visible, otherwise show all
      {
        "<leader>Ta",
        function()
          local terms = Snacks.terminal.list()
          local any_visible = false
          for _, t in ipairs(terms) do
            if t:win_valid() then
              any_visible = true
              break
            end
          end
          for _, t in ipairs(terms) do
            if any_visible then
              t:hide()
            else
              t:show()
            end
          end
        end,
        desc = "Toggle all terminals",
      },

      -- close all terminals (kills their shells)
      {
        "<leader>Tx",
        function()
          for _, t in ipairs(Snacks.terminal.list()) do
            t:close()
          end
        end,
        desc = "Close all terminals",
      },
    },
  },
  {
    "folke/which-key.nvim",
    opts = {
      spec = {
        { "<leader>T", group = "Terminal" },
      },
    },
  },
}
