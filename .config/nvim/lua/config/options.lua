-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
vim.g.lazyvim_python_lsp = "basedpyright"
vim.g.lazyvim_python_ruff = "ruff"

vim.opt.wrap = true
vim.opt.linebreak = true
vim.opt.breakindent = true
vim.opt.showbreak = "↳ "
vim.opt.breakindentopt = "shift:2,min:20"

vim.opt.mouse = "a"
vim.opt.number = true
vim.opt.relativenumber = false
vim.opt.cursorline = true
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8
vim.opt.signcolumn = "yes"
vim.opt.clipboard = "unnamedplus"

vim.g.autoformat = true

vim.diagnostic.config({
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

vim.g.ai_cmp = false

vim.api.nvim_create_user_command("PdfOpen", function(opts)
  local file = opts.args ~= "" and opts.args or vim.fn.expand("%:p")
  vim.fn.jobstart({ "zathura", file }, { detach = true })
end, {
  nargs = "?",
  complete = "file",
  desc = "Open a PDF in Zathura",
})
