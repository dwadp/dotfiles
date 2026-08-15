-- load defaults i.e lua_lsp
local nvlsp = require "nvchad.configs.lspconfig"
nvlsp.defaults()

local home = vim.fn.expand "$HOME"

local servers = {
  "html",
  "cssls",
  "gopls",
  "rust_analyzer",
  "zls",
  "emmet_ls",
  "yamlls",
  "intelephense",
  "sqls",
  "taplo",
  "ansiblels",
  "bashls",
  "cmake",
  "dockerls",
  "jsonls",
  "ts_ls",
  "clangd",
  "ty",
  "ruff",
}

-- zls needs a custom cmd path, override it before enabling
local zls_path = vim.fn.exepath "zls"
if zls_path == "" then
  zls_path = home .. "/.local/bin/zls"
end

vim.lsp.config("zls", {
  cmd = { zls_path },
  filetypes = { "zig" },
  root_markers = { "build.zig", ".git" },
})

vim.lsp.enable(servers)
