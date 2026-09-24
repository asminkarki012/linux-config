return {
  {
    "nvim-treesitter/nvim-treesitter-context",
    event = "VeryLazy",
    opts = {
      enable = true,
      max_lines = 4,
      trim_scope = "outer",
      mode = "cursor",
    },
    keys = {
      {
        "<leader>ut",
        "<cmd>TSContext toggle<cr>",
        desc = "Toggle Treesitter Context",
      },
    },
  },
}
