local map = vim.keymap.set

-- ======= ALL =======
--
map({ "n", "x", "i" }, 
    "<A-Left>", 
    "<Home>", 
    { desc = "goto start of line", }
)
map({ "n", "x", "i" }, 
    "<A-Right>", 
    "<End>", 
    { desc = "goto end of line", }
)

-- ======= NORMAL =======
--
map({ "n", }, 
    "<Esc>", 
    "<cmd>nohlsearch<CR>", 
    { desc = "clear search highlighting", }
)
map({ "n", }, 
    "<leader>w", 
    "<cmd>write<CR>", 
    { desc = "write buffer", }
)
map({ "n", }, 
    "<leader>q", 
    "<cmd>copen<CR>", 
    { desc = "quickfix list", }
)
map({ "n", }, 
    "<leader>e", 
    vim.diagnostic.open_float, 
    { desc = "diagnostic details", }
)
map({ "n", }, 
    "<leader>ff", 
    function()
        MiniPick.builtin.files()
    end, 
    { desc = "find files" }
)
map({ "n", }, 
    "<leader>fg", 
    function()
        MiniPick.builtin.grep_live()
    end, 
    { desc = "Search project" }
)
map({ "n", }, 
    "<leader>fb", 
    function()
        MiniPick.builtin.buffers()
    end, 
    { desc = "Find buffer" }
)

-- ======= NORMAL & VISUAL =======
--
map({ "n", "x" }, 
    "<S-Up>", 
    "5k", 
    { desc = "move 5 up", }
)
map({ "n", "x" }, 
    "<S-Down>", 
    "5j", 
    { desc = "move 5 down", }
)

-- ======= INSERT =======
--
map({ "i", }, 
    "<S-Up>", 
    "<C-o>5k", 
    { desc = "move 5 up", }
)
map({ "i", }, 
    "<S-Down>", 
    "<C-o>5j", 
    { desc = "move 5 down", }
)
