return {
  {
    "projekt0n/github-nvim-theme",
    name = "github-theme",
    lazy = false,
    priority = 1000,
    config = function()
      require("github-theme").setup({
        options = {
          transparent = false,
          dim_inactive = false,
          hide_end_of_buffer = true,
        },
      })
      vim.cmd.colorscheme("github_dark_default")
    end,
  },
}
