return {
  {
    "Shatur/neovim-ayu",
    main = "ayu",
    opts = {
      mirage = false,
      terminal = true,
    },
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "ayu-dark",
    },
  },
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        layouts = {
          sidebar = {
            layout = { width = 0.18 },
          },
        },
      },
      terminal = {
        win = {
          position = "right",
          width = 0.3,
        },
      },
    },
  },
  {
    "hedyhli/outline.nvim",
    opts = {
      outline_window = {
        position = "left",
        focus_on_open = false,
      },
    },
  },
  {
    "folke/edgy.nvim",
    opts = function(_, opts)
      opts.left = {
        {
          title = "Explorer",
          ft = "neo-tree",
          filter = function(buf)
            return vim.b[buf].neo_tree_source == "filesystem"
          end,
          pinned = true,
          open = "Neotree position=left",
          size = { height = 0.55 },
        },
        {
          title = "Outline",
          ft = "Outline",
          pinned = true,
          open = "OutlineOpen",
          size = { height = 0.45 },
        },
      }
    end,
  },
}
