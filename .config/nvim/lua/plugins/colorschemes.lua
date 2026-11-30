return {
  {
    "Shatur/neovim-ayu",
    name = "ayu",
    lazy = false,
    priority = 1000,
    opts = {
      mirage = false,
      terminal = true,
      overrides = {},
    },
  },

  {
    "LazyVim/LazyVim",
    opts = function()
      vim.schedule(function()
        require("ayu").setup({
          mirage = false,
          terminal = true,
        })
        vim.cmd.colorscheme("ayu")
      end)
    end,
  },
}
