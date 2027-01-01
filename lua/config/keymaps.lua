-- Custom product-engineering keymaps.
-- LazyVim defaults remain available; these are additive.

local map = vim.keymap.set
local opts = { silent = true }

-- Diagnostics
map("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Line diagnostics" })
map("n", "<leader>cD", vim.diagnostic.setloclist, { desc = "Diagnostics to location list" })
map("n", "[d", vim.diagnostic.goto_prev, { desc = "Previous diagnostic" })
map("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic" })

-- Manual formatting: global autoformat remains disabled by default.
map({ "n", "v" }, "<leader>cf", function()
  require("conform").format({ async = true, lsp_format = "fallback" })
end, { desc = "Format file or selection" })

-- Git and project navigation
map("n", "<leader>gg", function()
  Snacks.lazygit()
end, { desc = "Lazygit" })
map("n", "<leader>gB", function()
  Snacks.gitbrowse()
end, { desc = "Browse remote" })
map("n", "<leader>fp", function()
  Snacks.picker.projects()
end, { desc = "Projects" })
map("n", "<leader>fR", function()
  Snacks.picker.recent()
end, { desc = "Recent files" })

-- Buffers and windows
map("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Previous buffer" })
map("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next buffer" })
map("n", "<leader>bd", "<cmd>bdelete<cr>", { desc = "Delete buffer" })
map("n", "<leader>wv", "<cmd>vsplit<cr>", { desc = "Vertical split" })
map("n", "<leader>wh", "<cmd>split<cr>", { desc = "Horizontal split" })

-- Terminal
map("n", "<leader>ft", function()
  Snacks.terminal()
end, { desc = "Terminal" })

-- Keep visual selections when indenting.
map("v", "<", "<gv", opts)
map("v", ">", ">gv", opts)
