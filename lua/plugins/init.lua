return {
  {
    "stevearc/conform.nvim",
    opts = require "configs.conform",
  },

  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  {
    "A7lavinraj/assistant.nvim",
    branch = "stable",
    lazy = false,
    keys = {
      { "<leader>a", "<cmd>Assistant<cr>", desc = "Run Code (Assistant)" },
    },
    opts = {
      commands = {
        cpp = {
          extension = "cpp",
          template = "~/.config/nvim/templates/cpp.cpp",
          compile = {
            main = "g++",
            args = {
              "$FILENAME_WITH_EXTENSION",
              "-std=gnu++17",
              "-O2",
              "-Wall",
              "-Wextra",
              "-o",
              "$FILENAME_WITHOUT_EXTENSION",
            },
          },
          execute = {
            main = "./$FILENAME_WITHOUT_EXTENSION",
            args = nil,
          },
        },

        python = {
          extension = "py",
          template = nil,
          compile = nil,
          execute = {
            main = "python3",
            args = { "$FILENAME_WITH_EXTENSION" },
          },
        },
      },
    },
  },
}
