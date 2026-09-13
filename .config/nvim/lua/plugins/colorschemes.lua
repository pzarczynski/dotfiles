-- Options:
--   "gruvbox-hard"
--   "gruvbox-material-hard"
--   "ayu-dark"
--   "ayu-mirage"
--   "kanagawa-wave"
--   "kanagawa-dragon"
--   "rose-pine"
--   "melange"
--   "everforest-hard"
--   "tokyonight-storm"
local DEFAULT = "gruvbox-hard"

return {
  {
    "ellisonleao/gruvbox.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      contrast = "hard",
      terminal_colors = true,
      italic = {
        comments = true,
        emphasis = true,
        strings = false,
      },
    },
  },

  {
    "f4z3r/gruvbox-material.nvim",
    name = "gruvbox-material",
    lazy = false,
    priority = 1000,
    opts = {
      contrast = "hard",
      italics = true,
    },
  },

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
    "rebelot/kanagawa.nvim",
    name = "kanagawa",
    lazy = false,
    priority = 1000,
    opts = {
      theme = "wave",
      transparent = false,
      dimInactive = false,
      terminalColors = true,
      commentStyle = { italic = true },
      keywordStyle = { italic = true },
    },
  },

  {
    "rose-pine/neovim",
    name = "rose-pine",
    lazy = false,
    priority = 1000,
    opts = {
      variant = "main",
      dark_variant = "main",
      styles = {
        bold = true,
        italic = true,
        transparency = false,
      },
    },
  },

  {
    "savq/melange-nvim",
    name = "melange",
    lazy = false,
    priority = 1000,
  },

  {
    "sainnhe/everforest",
    name = "everforest",
    lazy = false,
    priority = 1000,
    init = function()
      vim.g.everforest_background = "hard"
      vim.g.everforest_enable_italic = true
      vim.g.everforest_better_performance = 1
    end,
  },

  {
    "folke/tokyonight.nvim",
    name = "tokyonight",
    lazy = false,
    priority = 1000,
    opts = {
      style = "storm",
      transparent = false,
      styles = {
        comments = { italic = true },
        keywords = { italic = true },
      },
    },
  },

  {
    "LazyVim/LazyVim",
    opts = function()
      local schemes = {
        ["gruvbox-hard"] = function()
          vim.cmd.colorscheme("gruvbox")
        end,

        ["gruvbox-material-hard"] = function()
          vim.cmd.colorscheme("gruvbox-material")
        end,

        ["ayu-dark"] = function()
          require("ayu").setup({
            mirage = false,
            terminal = true,
          })
          vim.cmd.colorscheme("ayu")
        end,

        ["ayu-mirage"] = function()
          require("ayu").setup({
            mirage = true,
            terminal = true,
          })
          vim.cmd.colorscheme("ayu")
        end,

        ["kanagawa-wave"] = function()
          vim.cmd.colorscheme("kanagawa-wave")
        end,

        ["kanagawa-dragon"] = function()
          vim.cmd.colorscheme("kanagawa-dragon")
        end,

        ["rose-pine"] = function()
          vim.cmd.colorscheme("rose-pine")
        end,

        ["melange"] = function()
          vim.cmd.colorscheme("melange")
        end,

        ["everforest-hard"] = function()
          vim.cmd.colorscheme("everforest")
        end,

        ["tokyonight-storm"] = function()
          vim.cmd.colorscheme("tokyonight-storm")
        end,
      }

      vim.schedule(function()
        local load = schemes[DEFAULT]
        if not load then
          vim.notify(("Unknown colorscheme: %q"):format(DEFAULT), vim.log.levels.ERROR)
          return
        end
        load()
      end)
    end,
  },
}
