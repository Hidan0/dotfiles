require("hidan0.keymaps")
require("hidan0.options")
require("hidan0.lazy")

-- Highlight yanked and pasted text.
vim.api.nvim_create_autocmd({ "TextYankPost", "TextPutPost" }, {
    desc = "Highlight yanked and pasted text",
    callback = function()
        vim.hl.hl_op()
    end,
})

require("hidan0.terminal")
require("hidan0.notes")
