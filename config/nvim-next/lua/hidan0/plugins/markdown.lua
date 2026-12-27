local profile = require("hidan0.profile")

require("render-markdown").setup({
    render_modes = true,
    latex = { enabled = false }, -- math is rendered by snacks
    indent = { enabled = false },
})

if not profile.notes then
    return
end

local function in_vault()
    return vim.fs.relpath(profile.vault, vim.api.nvim_buf_get_name(0)) ~= nil
end

require("img-clip").setup({
    default = {
        use_absolute_path = false,
        relative_to_current_file = function()
            return not in_vault()
        end,
        drag_and_drop = { enabled = false }, -- would intercept vim.paste()
        dir_path = function()
            return in_vault() and profile.vault .. "/assets/imgs/" or vim.fn.expand("%:t:r") .. "-imgs"
        end,
        prompt_for_file_name = false,
        file_name = "%Y%m%d_%H%M%S",
    },
    filetypes = {
        markdown = {
            url_encode_path = true,
            template = function()
                return in_vault() and "![[$FILE_NAME]]" or "![$CURSOR](./$FILE_PATH)"
            end,
        },
    },
})
vim.keymap.set("n", "<leader>nip", "<Cmd>PasteImage<CR>", { desc = "Paste image from system clipboard" })
