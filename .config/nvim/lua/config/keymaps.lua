local map = vim.keymap.set

-- Ctrl-A: select whole file
map("n", "<C-a>", "ggVG", { desc = "Select all" })

-- Clipboard behavior
map("v", "<C-c>", '"+y', { desc = "Copy selection" })
map("v", "<C-x>", '"+x', { desc = "Cut selection" })

-- Ctrl-X in normal mode: cut current line, like VS Code
map("n", "<C-x>", '"+dd', { desc = "Cut line" })

-- Ctrl-V: paste from desktop clipboard
map({ "n", "v" }, "<C-v>", '"+p', { desc = "Paste" })
map("i", "<C-v>", "<C-r>+", { desc = "Paste" })

-- Toggle Snacks terminal from normal, insert, or terminal mode
map("n", "<C-`>", function()
  Snacks.terminal()
end, { desc = "Toggle terminal" })

map("i", "<C-`>", function()
  vim.cmd("stopinsert")
  Snacks.terminal()
end, { desc = "Toggle terminal" })

map("t", "<C-`>", [[<C-\><C-n><cmd>lua Snacks.terminal()<cr>]], {
  desc = "Toggle terminal",
})

vim.keymap.set("n", "<leader>e", "<cmd>Neotree toggle<cr>", {
  desc = "Explorer",
})

vim.keymap.set("n", "<leader>o", "<cmd>Outline<cr>", {
  desc = "Code outline",
})
