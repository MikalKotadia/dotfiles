require "nvchad.mappings"
local map = vim.keymap.set

map("n", ";", ":", { desc = "Enter command mode" })
map("v", ">", ">gv", { desc = "indent" })
-- Telescope
map("n", "<leader>fs", function()
    require('telescope.builtin').lsp_document_symbols({ symbols = { 'function', 'class', 'method' } })
end, { desc = "Telescope Find Symbols" })

map("n", "<leader>fv", function()
    require('telescope.builtin').lsp_document_symbols({ symbols = { 'variables' } })
end, { desc = "Telescope Find Variables" })

map("n", "<leader>fg", ":Telescope git_files<cr>", { desc = "Telescope Find Git Files" })
map("n", "<leader>ff", ":Telescope find_files<cr>", { desc = "Telescope Find Files" })
map("n", "<leader>fe", ":Telescope diagnostics<cr>", { desc = "Telescope LSP Diagnostics" })
map("n", "<leader>td", ":TodoTelescope<cr>", { desc = "Telescope TODO" })
map("n", "gd", ":Telescope lsp_definitions<cr>", { desc = "Telescope LSP Definition" })
map("n", "gr", ":Telescope lsp_references<cr>", { desc = "Telescope LSP References" })
map("n", "gs", ":Telescope git_status<cr>", { desc = "Telescope Git Status" })




-- LSP Config
vim.keymap.set("n", "<leader>fm", function()
  require("conform").format({ async = true, lsp_fallback = true })
end, { desc = "Format with Conform" })

map("v", "<leader>fm", function()
    require("conform").format({ async = true, lsp_fallback = true })
end, { desc = "Format with Conform" })

map("n", "gD", function()
    vim.lsp.buf.declaration()
end, { desc = "LSP Declaration" })

map("n", "<leader>ra", function()
    vim.lsp.buf.rename()
end, { desc = "LSP Rename" })

map("n", "<leader>ca", function()
    vim.lsp.buf.code_action()
end, { desc = "LSP code action" })

map("v", "<leader>ca", function()
    vim.lsp.buf.code_action()
end, { desc = "LSP code action" })

map("n", "K", function()
    vim.lsp.buf.hover()
end, { desc = "LSP Hover" })




map('v', "<leader>tc", ":s/\\%V\\<./\\u&/g<cr>", { desc = "Title Case" })

map("n", "<leader>rp", ':!python "%"<cr>', { desc = "Run current python file" })

-- Compliling documents
map("n", "<leader>col", ':!pdflatex "%"<cr>', { desc = "Compile current latex file" })
map("n", "<leader>com", ':!pandoc "%" -o "%:r"<cr>', { desc = "Compile current markdown file" })

map("n", "<leader>gpt", ':call codeium#Chat()<cr>', { desc = "Open Codeium Chat" })

-- Defaults
map("n", "<A-i>", function()
    require("nvchad.term").toggle({ pos = "sp", id = 'abc' })
end, { desc = "Terminal toggle floating" })

-- misc
map("n", "<leader>cc", function()
    local mc_ns = vim.api.nvim_create_namespace("nvim.multicursor")
    vim.api.nvim_buf_clear_namespace(0, mc_ns, 0, -1)
end, { desc = "Clear multicursors" })

map("n", "<leader>ax", ":bufdo bwipeout<cr>", { desc = "Buffer Close All" })
map("n", "<leader>gb", ":G blame_line<cr>", { desc = "Git Blame Line" })


-- Disable mappings
local nomap = vim.keymap.del

nomap("i", "<C-k>")
nomap("n", "<C-k>")
