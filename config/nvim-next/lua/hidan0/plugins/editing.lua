local profile = require("hidan0.profile")

require("mini.surround").setup()

require("oil").setup({ view_options = { show_hidden = true } })
vim.keymap.set("n", "<leader>e", "<Cmd>Oil<CR>", { desc = "Open Oil" })

-- Only what the language servers do not format; everything else falls back to
-- the server.
local prettier = { "prettier" }
-- Only on request: a save must not reflow someone else's Cargo.toml or script.
local manual = { toml = true, sh = true, bash = true }
require("conform").setup({
    formatters_by_ft = {
        css = prettier,
        html = prettier,
        javascript = prettier,
        javascriptreact = prettier,
        json = prettier,
        jsonc = prettier,
        lua = { "stylua" },
        markdown = prettier,
        scss = prettier,
        typescript = prettier,
        typescriptreact = prettier,
        vue = prettier,
        yaml = prettier,
    },
    default_format_opts = { lsp_format = "fallback", timeout_ms = 1000 },
    format_on_save = function(buf)
        if profile.format_on_save and not manual[vim.bo[buf].filetype] then
            return {}
        end
    end,
})

vim.keymap.set({ "n", "v" }, "<leader>F", function()
    require("conform").format()
end, { desc = "Format file or selection" })
