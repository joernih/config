return {
  {
    "olimorris/codecompanion.nvim",
    version = "^19.0.0",
    opts = {},
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
    },
  },
  {
    "R-nvim/R.nvim",
    enabled = true,
    lazy = false,
    config = function()
      require("r").setup({
        R_args = { "--no-save" },
        debug = false,
        debug_jump = false,
        debug_center = true,
        hook = {
          on_filetype = function()
            vim.keymap.set("n", "<CR>", "<Plug>RDSendLine", { buffer = true })
            vim.keymap.set("v", "<CR>", "<Plug>RSendSelection", { buffer = true })
          end,
        },
      })
    end,
  },
  {
    "dhruvasagar/vim-table-mode",
  },
  {
    "quarto-dev/quarto-nvim",
    dependencies = {
      "jmbuhr/otter.nvim",
      "nvim-treesitter/nvim-treesitter",
    },
  },
  {
    "geg2102/nvim-python-repl",
    ft = { "python", "lua", "scala" },
    config = function()
      require("nvim-python-repl").setup({
        execute_on_send = false,
        vsplit = false,
      })
    end,
  },
  {
    "saghen/blink.cmp",
    opts = function(_, opts)
      vim.g.completion_enabled = false

      opts.enabled = function()
        return vim.g.completion_enabled
      end
    end,
    keys = {
      {
        "<leader>ua",
        function()
          vim.g.completion_enabled = not vim.g.completion_enabled
          vim.notify(vim.g.completion_enabled and "Autocomplete enabled" or "Autocomplete disabled")
        end,
        desc = "Toggle autocomplete",
      },
    },
  },
  {
    "akinsho/bufferline.nvim",
    event = "VeryLazy",
    keys = {
      { "<Tab>",   "<Cmd>BufferLineCycleNext<CR>", desc = "Next tab" },
      { "<S-Tab>", "<Cmd>BufferLineCyclePrev<CR>", desc = "Prev tab" },
    },
    opts = {
      options = {
        mode = "tabs",
        show_buffer_close_icons = false,
        show_close_icon = false,
      },
    },
  },
  -- gp.nvim (fjernet duplikat, lagt ft her)
  {
    "robitx/gp.nvim",
    ft = { "python", "lua", "scala" },
    config = function()
      local conf = {
        -- For customization, refer to Install > Configuration in the Documentation/Readme
      }
      require("gp").setup(conf)
      -- Setup shortcuts here (see Usage > Shortcuts in the Documentation/Readme)
    end,
  },
  {
    "coder/claudecode.nvim",
    dependencies = { "folke/snacks.nvim" },
    config = true,
    keys = {
      { "<leader>a",  nil,                              desc = "AI/Claude Code" },
      { "<leader>ac", "<cmd>ClaudeCode<cr>",            desc = "Toggle Claude" },
      { "<leader>af", "<cmd>ClaudeCodeFocus<cr>",       desc = "Focus Claude" },
      { "<leader>ar", "<cmd>ClaudeCode --resume<cr>",   desc = "Resume Claude" },
      { "<leader>aC", "<cmd>ClaudeCode --continue<cr>", desc = "Continue Claude" },
      { "<leader>am", "<cmd>ClaudeCodeSelectModel<cr>", desc = "Select Claude model" },
      { "<leader>ab", "<cmd>ClaudeCodeAdd %<cr>",       desc = "Add current buffer" },
      { "<leader>as", "<cmd>ClaudeCodeSend<cr>",        mode = "v",                  desc = "Send to Claude" },
      {
        "<leader>as",
        "<cmd>ClaudeCodeTreeAdd<cr>",
        desc = "Add file",
        ft = { "NvimTree", "neo-tree", "oil", "minifiles", "netrw" },
      },
      -- Diff management
      { "<leader>aa", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "Accept diff" },
      { "<leader>ad", "<cmd>ClaudeCodeDiffDeny<cr>",   desc = "Deny diff" },
    },
  },
}
