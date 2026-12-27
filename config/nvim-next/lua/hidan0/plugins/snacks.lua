local profile = require("hidan0.profile")

require("snacks").setup({
    bigfile = { enabled = true },
    dashboard = {
        enabled = true,
        preset = {
            header = [[
       ⡰⠀⠀⠀⠀⠀⢀⠀⢀⣠⠂⠀⢀⠀⣠⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀ ⣀⣼⠃⢀⢠⣄⣾⣶⣿⣆⣾⣿⢂⣶⣿⣿⡃⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀ ⢠⣶⡿⠃⣠⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡟⢁⣴⣤⣾⣤⣶⠞⠁⠀
⠀ ⣬⣾⡿⠁⢀⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡥⠀⠀⠀
 ⣠⣿⣿⠃⠀⢸⣿⡟⣿⠟⠉⠛⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠟⠀⠀⠀⠀⠀
⢠⣾⣿⡟⠀⠀⠀⠿⠁⠿⠀⠀⠀⠘⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣶⣾⣷⣖⣀⣀
⠘⣿⣿⡇⠀⠀⠀⠀⠀⠀⢀⣀⣀⣤⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠉⠁
⢺⣿⣿⣇⠀⠀⠀⠀⠀⠀⡠⢾⣿⠟⠉⠉⢸⣿⣿⣿⣿⣿⣿⣿⣿⣏⡉⠀⠀⠀
⢨⣿⣿⣿⡀⠀⠀⠀⠀⠀⠀⠁⠃⠀⠀⣴⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⡆⠀⠀
⠘⢿⣿⣿⣷⡄⠀⠀⠀⠀⠀⠀⠀⠀⢸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠙⠋⠉⠁⠀
⠀⠺⣿⣿⣿⣿⣦⣄⠀⠀⠀⠀⠀⠀⢸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡅⠀⠀⠀⠀
⠀⠀⠠⣿⣿⣿⣿⣿⣿⣶⣦⣤⣶⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⡅⠈⠈⠀⠀⠀⠀
⠀⠀⠀⠈⠩⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠛⠻⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠻⠿⠿⣿⣿⣿⣿⣿⣿⣿⣿⠛⠻⡏⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠉⠀⠙⠉⠀⠘⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀]],
        },
        -- The default "startup" section needs lazy.nvim.
        sections = {
            { section = "header" },
            { section = "keys", gap = 1, padding = 1 },
        },
    },
    image = {
        enabled = profile.math,
        math = { enabled = true, latex = { font_size = "normalsize" } },
        img_dirs = { "assets/imgs" },
    },
    picker = {
        enabled = true,
        sources = { files = { layout = "ivy" } },
    },
})

local function pick(lhs, source, desc, opts, mode)
    vim.keymap.set(mode or "n", lhs, function()
        Snacks.picker[source](opts)
    end, { desc = desc })
end

-- Files
pick("<leader>ff", "files", "Find files")
pick("<leader>fs", "grep", "Grep files")
pick("<leader>fc", "files", "Find config files", { cwd = vim.fn.stdpath("config") })
pick("<leader>fb", "buffers", "Find buffers")

-- Git
pick("<leader>gb", "git_branches", "Git branches")
pick("<leader>gs", "git_status", "Git status")
pick("<leader>gd", "git_diff", "Git diff (hunks)")
pick("<leader>gf", "git_log_file", "Git log of this file")
vim.keymap.set({ "n", "v" }, "<leader>gB", function()
    Snacks.gitbrowse()
end, { desc = "Open in the browser" })

-- Search
pick("<leader>sg", "grep", "Grep")
pick("<leader>sb", "lines", "Buffer lines")
pick("<leader>sw", "grep_word", "Visual selection or word", nil, { "n", "x" })
pick("<leader>sd", "diagnostics", "Diagnostics")
pick("<leader>sD", "diagnostics_buffer", "Buffer diagnostics")
pick("<leader>sh", "help", "Help pages")
pick("<leader>sk", "keymaps", "Keymaps")
pick("<leader>sm", "marks", "Marks")

-- LSP: native keys, opened in a picker
pick("gd", "lsp_definitions", "Go to definition")
pick("gD", "lsp_declarations", "Go to declaration")
pick("grr", "lsp_references", "References")
pick("gri", "lsp_implementations", "Go to implementation")
pick("grt", "lsp_type_definitions", "Go to type definition")
pick("<leader>ss", "lsp_symbols", "LSP symbols")
pick("<leader>sS", "lsp_workspace_symbols", "LSP workspace symbols")
