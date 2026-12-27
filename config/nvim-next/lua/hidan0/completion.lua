-- <C-n>/<C-p> select, <C-y> accepts, <C-e> closes, <C-Space> opens the menu or
-- the documentation, <C-k> toggles the signature.
require("blink.cmp").setup({
    keymap = { preset = "default" },
    completion = {
        accept = { auto_brackets = { enabled = false } },
        documentation = { auto_show = false },
    },
    signature = { enabled = true },
    sources = { default = { "lsp", "path", "buffer" } },
    cmdline = { enabled = false }, -- native, see below
})

-- Command line: <Tab> opens the menu, fuzzy and short.
vim.o.wildoptions = "pum,fuzzy"
vim.o.pumheight = 12
