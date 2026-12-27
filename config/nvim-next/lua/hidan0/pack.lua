local profile = require("hidan0.profile")

local function gh(repo, version)
    return { src = "https://github.com/" .. repo, version = version }
end

-- Must be registered before the first add(), or it misses fresh installs.
vim.api.nvim_create_autocmd("PackChanged", {
    desc = "Update treesitter parsers together with the plugin",
    callback = function(ev)
        if ev.data.spec.name == "nvim-treesitter" and ev.data.kind == "update" then
            if not ev.data.active then
                vim.cmd.packadd("nvim-treesitter")
            end
            -- Not :TSUpdate, which compiles up to 100 parsers at once.
            require("nvim-treesitter").update(nil, { max_jobs = 2, summary = true })
        end
    end,
})

local plugins = {
    -- ui
    { src = "https://github.com/catppuccin/nvim", name = "catppuccin" },
    gh("nvim-tree/nvim-web-devicons"),
    gh("folke/which-key.nvim"),
    gh("folke/snacks.nvim"),
    -- editing
    gh("stevearc/oil.nvim"),
    gh("stevearc/conform.nvim"),
    gh("saghen/blink.cmp", vim.version.range("1.*")), -- downloads its matcher from the release
    gh("nvim-mini/mini.surround", vim.version.range("*")),
    gh("lewis6991/gitsigns.nvim"),
    -- languages
    gh("nvim-treesitter/nvim-treesitter", "main"),
    gh("neovim/nvim-lspconfig"),
    -- markdown
    gh("MeanderingProgrammer/render-markdown.nvim"),
    gh("bullets-vim/bullets.vim"),
}

if profile.mason then
    table.insert(plugins, gh("mason-org/mason.nvim"))
end
if profile.notes then
    table.insert(plugins, gh("HakonHarnes/img-clip.nvim"))
end

vim.pack.add(plugins, { confirm = false })
