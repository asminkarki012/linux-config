return {
  {
    "stevearc/overseer.nvim",
    cmd = {
      "OverseerOpen",
      "OverseerClose",
      "OverseerToggle",
      "OverseerRun",
      "OverseerShell",
      "OverseerTaskAction",
    },
    opts = {},
    keys = {
      {
        "<leader>oo",
        "<cmd>OverseerToggle<cr>",
        desc = "Toggle Tasks",
      },
      {
        "<leader>or",
        "<cmd>OverseerRun<cr>",
        desc = "Run Task",
      },
      {
        "<leader>os",
        "<cmd>OverseerShell<cr>",
        desc = "Run Shell Task",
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
