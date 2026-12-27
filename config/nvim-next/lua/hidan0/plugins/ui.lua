local severity = vim.diagnostic.severity
vim.diagnostic.config({
    signs = {
        text = {
            [severity.ERROR] = " ",
            [severity.WARN] = " ",
            [severity.HINT] = "󰠠 ",
            [severity.INFO] = " ",
        },
    },
    virtual_lines = { current_line = true },
    severity_sort = true,
})

require("catppuccin").setup({ flavour = "mocha", auto_integrations = true })
vim.cmd.colorscheme("catppuccin-nvim")

require("which-key").setup({ preset = "modern", delay = 600 })

-- Default statusline, with the git branch in front.
local default = vim.api.nvim_get_option_info2("statusline", {}).default
vim.o.statusline = "%{empty(get(b:, 'gitsigns_head', '')) ? '' : ' ' . b:gitsigns_head . ' │ '}" .. default
