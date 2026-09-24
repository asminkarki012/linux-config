local function load_project_debugger()
  -- CodeLLDB is only needed for Rust. Python and Node use their own
  -- adapters configured by the LazyVim language extras.
  if vim.bo.filetype ~= "rust" then
    return
  end

  local ok, dap = pcall(require, "dap")
  if not ok then
    return
  end

  local codelldb = vim.fn.stdpath("data")
    .. "/mason/packages/codelldb/extension/adapter/codelldb"

  if vim.fn.filereadable(codelldb) == 0 then
    vim.notify(
      "CodeLLDB was not found at " .. codelldb .. ". Install it with :Mason.",
      vim.log.levels.ERROR
    )
    return
  end

  dap.adapters.codelldb = {
    type = "server",
    port = "${port}",
    executable = {
      command = codelldb,
      args = { "--port", "${port}" },
    },
  }

  -- nvim-dap discovers .vscode/launch.json configurations automatically
  -- when starting a session; no deprecated load_launchjs() call is needed.
end

return {
  {
    "mfussenegger/nvim-dap",
    -- nvim-dap has no setup() function; prevent Lazy from generating one.
    config = function() end,
  },
  {
    "igorlfs/nvim-dap-view",
    lazy = false,
    dependencies = {
      "mfussenegger/nvim-dap",
    },
    opts = {
      -- Show the DAP console as a tab alongside scopes, watches, and breakpoints.
      winbar = {
        sections = { "watches", "scopes", "exceptions", "breakpoints", "threads", "repl", "console" },
      },
    },
    keys = {
      {
        "<leader>db",
        function()
          require("dap").toggle_breakpoint()
        end,
        desc = "Toggle Breakpoint",
      },
      {
        "<leader>dB",
        function()
          require("dap").set_breakpoint(vim.fn.input("Breakpoint condition: "))
        end,
        desc = "Breakpoint Condition",
      },
      {
        "<leader>dc",
        function()
          load_project_debugger()
          require("dap").continue()
        end,
        desc = "Debug Continue / Launch",
      },
      {
        "<leader>dX",
        function()
          require("dap").clear_breakpoints()
        end,
        desc = "Clear All Breakpoints",
      },
      {
        "<leader>di",
        function()
          require("dap").step_into()
        end,
        desc = "Step Into",
      },
      {
        "<leader>dO",
        function()
          require("dap").step_over()
        end,
        desc = "Step Over",
      },
      {
        "<leader>do",
        function()
          require("dap").step_out()
        end,
        desc = "Step Out",
      },
      {
        "<leader>dP",
        function()
          require("dap").pause()
        end,
        desc = "Pause",
      },
      {
        "<leader>dt",
        function()
          require("dap").terminate()
        end,
        desc = "Terminate",
      },
      {
        "<leader>dh",
        "<cmd>DapViewHover<cr>",
        mode = { "n", "x" },
        desc = "Hover Expression",
      },
      {
        "<leader>dW",
        "<cmd>DapViewWatch<cr>",
        mode = { "n", "x" },
        desc = "Add Watch Expression",
      },
      {
        "<leader>dV",
        "<cmd>DapViewVirtualTextToggle<cr>",
        desc = "Toggle Virtual Text",
      },
      {
        "<leader>du",
        "<cmd>DapViewOpen<cr>",
        desc = "Open DAP View",
      },
      {
        "<leader>dU",
        "<cmd>DapViewClose<cr>",
        desc = "Close DAP View",
      },
    },
  },
}
