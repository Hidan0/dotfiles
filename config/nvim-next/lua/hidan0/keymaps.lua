vim.g.mapleader = " "
vim.g.maplocalleader = ","

local map = vim.keymap.set

map("i", "jk", "<Esc>")

map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")

-- Buffers
map("n", "<leader>bk", "<Cmd>bd<CR>", { desc = "Unload buffer" })
map("n", "<leader>bK", "<Cmd>bd!<CR>", { desc = "Force unload buffer" })

-- cut, delete & paste
map("n", "x", '"_x', { desc = "Delete char without yanking" })
map("x", "<leader>p", [["_dP]], { desc = "Paste without yanking" })
map({ "n", "v" }, "<leader>y", [["+y]], { desc = "Copy into system clipboard" })
map("n", "<leader>Y", [["+yy]], { desc = "Copy entire line into system clipboard" })
map("v", "<leader>Y", [["+Y]], { desc = "Copy entire lines into system clipboard" })
map("v", "<leader>d", [["_d]], { desc = "Delete section without yanking" })

-- Move lines and selections
map("n", "<M-j>", "<Cmd>silent! move .+1<CR>", { desc = "Move line down" })
map("n", "<M-k>", "<Cmd>silent! move .-2<CR>", { desc = "Move line up" })
map("n", "<M-h>", "<<", { desc = "Move line left" })
map("n", "<M-l>", ">>", { desc = "Move line right" })
map("x", "<M-j>", ":<C-u>silent! '<,'>move '>+1<CR>gv", { desc = "Move selection down", silent = true })
map("x", "<M-k>", ":<C-u>silent! '<,'>move '<-2<CR>gv", { desc = "Move selection up", silent = true })
map("x", "<M-h>", "<gv", { desc = "Move selection left" })
map("x", "<M-l>", ">gv", { desc = "Move selection right" })

-- Toggles
map("n", "<leader>ts", "<Cmd>setlocal spell! spell?<CR>", { desc = "Toggle spelling" })
map("n", "<leader>tl", "<Cmd>setlocal wrap! wrap?<CR>", { desc = "Toggle line wrap" })

-- Undo tree (bundled, loaded on first use)
map("n", "<leader>su", function()
    vim.cmd.packadd("nvim.undotree")
    vim.cmd.Undotree()
end, { desc = "Undo tree" })
