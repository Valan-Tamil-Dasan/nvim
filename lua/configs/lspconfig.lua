require("nvchad.configs.lspconfig").defaults()

local servers = {
  "html",
  "cssls",
  "tailwindcss",
  "emmet_ls",
  "tsserver",
  "pyright",
  "clangd", -- C++,
  "ruff",
}

vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers 
