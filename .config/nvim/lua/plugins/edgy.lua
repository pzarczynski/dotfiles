return {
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

      opts.right = vim.tbl_filter(function(view)
        return view.ft ~= "snacks_terminal"
      end, opts.right or {})
    end,
  },
}
