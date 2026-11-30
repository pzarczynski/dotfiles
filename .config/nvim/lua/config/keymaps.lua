local map = vim.keymap.set

-- Select whole file
map("n", "<C-a>", "ggVG", { desc = "Select all" })

-- Clipboard behavior
map("v", "<C-c>", '"+y', { desc = "Copy seection" })
map("v", "<C-x>", '"+x', { desc = "Cut selection" })
map("n", "<C-x>", '"+dd', { desc = "Cut line" })
map("i", "<C-v>", "<C-r>+", { desc = "Paste" })

vim.keymap.set("n", "<leader>o", "<cmd>Outline<cr>", {
  desc = "Code outline",
})
