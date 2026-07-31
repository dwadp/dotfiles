require "nvchad.mappings"

-- Delete default key mappings
vim.keymap.del("n", "<leader>h", { desc = "terminal new horizontal term" })
vim.keymap.del("n", "<leader>v", { desc = "terminal new vertical term" })

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

map("n", "<leader>q", "<cmd> q <cr>", { desc = "close the current window" })

-- toggleable
map({ "n", "t" }, "<leader>tv", function()
  require("nvchad.term").toggle { pos = "vsp", id = "vtoggleTerm" }
end, { desc = "terminal toggleable vertical term" })

map({ "n", "t" }, "<leader>th", function()
  require("nvchad.term").toggle { pos = "sp", id = "htoggleTerm" }
end, { desc = "terminal toggleable horizontal term" })

map("n", "<leader>tt", function()
  require("nvchad.themes").open()
end, { desc = "telescope nvchad themes" })

-- Line
map("n", "<A-k>", ":m .-2<cr>==", { desc = "move current line up" }) -- Alt-k
map("n", "<A-j>", ":m .+1<cr>==", { desc = "move current line down" }) -- Alt-j
map("v", "<A-k>", ":m '<-2<cr>gv=gv", { desc = "move line up (v)" }) -- Alt-k (v)
map("v", "<A-j>", ":m '>+1<cr>gv=gv", { desc = "move line down (v)" }) -- Alt-j (v)

-- Map Ctrl+S to save the file on all modes
map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")

-- Indentation
map("v", "<", "<gv", { desc = "Indent left" }) -- Right Indentation
map("v", ">", ">gv", { desc = "Indent right" }) -- Left Indentation

-- Some LSP telescope mappings
map(
  "n",
  "<leader>lds",
  "<cmd>lua require('telescope.builtin').lsp_document_symbols() <cr>",
  { desc = "list all document symbols of the current buffer" }
)

map(
  "n",
  "<leader>lws",
  "<cmd>lua require('telescope.builtin').lsp_dynamic_workspace_symbols() <cr>",
  { desc = "list all document symbols of the current workspace" }
)

-- Flash
local flash = require "flash"
map({ "n", "x", "o" }, "zk", function()
  flash.jump()
end, { desc = "Flash" })

map({ "n", "x", "o" }, "ZK", function()
  flash.treesitter()
end, { desc = "Flash Treesitter" })

map("o", "r", function()
  flash.remote()
end, { desc = " Remote Flash" })

map({ "o", "x" }, "R", function()
  flash.treesitter_search()
end, { desc = "Treesitter Search" })

map("c", "<c-s>", function()
  flash.toggle()
end, { desc = "Toggle Flash Search" })

require "configs.git"
require "configs.term"
