local profile = require("hidan0.profile")

-- line numbers
vim.o.number = true
vim.o.relativenumber = true

-- tabs & indentation
vim.o.tabstop = 2
vim.o.shiftwidth = 2
vim.o.softtabstop = 2
vim.o.expandtab = false

vim.o.wrap = false

-- search
vim.o.ignorecase = true
vim.o.smartcase = true

-- appearance
vim.o.background = "dark"
vim.o.signcolumn = "yes"
vim.o.scrolloff = 8
vim.o.sidescrolloff = 8
vim.o.colorcolumn = "88"
vim.o.winborder = "rounded"

-- indent guides
vim.o.list = true
local function indent_guides()
    local width = vim.fn.shiftwidth()
    vim.opt_local.listchars = {
        tab = "│ ",
        leadmultispace = "│" .. string.rep(" ", width - 1),
        nbsp = "␣",
    }
end
vim.api.nvim_create_autocmd({ "BufWinEnter", "FileType" }, { callback = indent_guides })
vim.api.nvim_create_autocmd("OptionSet", { pattern = { "shiftwidth", "tabstop" }, callback = indent_guides })

-- CursorHold delay, also used by the diagnostics under the cursor line
vim.o.updatetime = 300

-- splits
vim.o.splitright = true
vim.o.splitbelow = true

-- backups and undo
vim.o.swapfile = false
vim.o.undodir = vim.fs.normalize("~/.vim/undodir")
vim.o.undofile = true

-- folding (treesitter; LSP takes over on attach, see plugins/lsp.lua)
vim.o.foldcolumn = "1"
vim.o.foldlevel = 99
vim.o.foldlevelstart = 99
vim.o.foldmethod = "expr"
vim.o.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.o.foldtext = ""
vim.opt.fillchars = { foldopen = "", foldclose = "", foldsep = " ", foldinner = " " }
-- Sessions (:restart, ZR) would bring back the old fold options over these.
vim.opt.sessionoptions:remove("folds")

-- spelling
vim.o.spelllang = profile.spelllang
vim.o.spellsuggest = "best,9"
vim.o.spell = true

-- project-local config (.nvim.lua)
vim.o.exrc = true

-- experimental message and command line UI
if profile.ui2 then
    require("vim._core.ui2").enable({})
end

vim.api.nvim_create_autocmd({ "TextYankPost", "TextPutPost" }, {
    desc = "Highlight yanked and pasted text",
    callback = function()
        vim.hl.hl_op()
    end,
})
