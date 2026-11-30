-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
vim.g.lazyvim_python_lsp = "pyrefly"
vim.g.ai_cmp = false
vim.g.autoformat = true

vim.opt.wrap = true
vim.opt.linebreak = true
vim.opt.breakindent = true
vim.opt.showbreak = "`->"
vim.opt.breakindentopt = "shift:2,min:20"

vim.diagnostic.config({
  true,
  update_in_insert = true,
  virtual_text = {
    spacing = 4,
    prefix = "●",
  },
  underline = true,
  signs = true,
  severity_sort = true,
  float = {
    border = "rounded",
    source = "if_many",
  },
})
