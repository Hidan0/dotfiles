local profile = require("hidan0.profile")

local parsers = {
    "bash",
    "c",
    "cmake",
    "cpp",
    "css",
    "diff",
    "dockerfile",
    "gitcommit",
    "gitignore",
    "html",
    "javascript",
    "json",
    "kdl",
    "lua",
    "make",
    "markdown",
    "markdown_inline",
    "python",
    "rust",
    "scss",
    "toml",
    "tsx",
    "typescript",
    "typst",
    "vim",
    "vimdoc",
    "vue",
    "wgsl",
    "yaml",
    "zig",
}

-- By far the heaviest to compile (over 2 GB of RAM), only used to render math.
if profile.math then
    table.insert(parsers, "latex")
end

-- Compiling parsers needs the tree-sitter CLI and a C compiler; without them
-- the bundled parsers and the regex syntax still work.
if vim.fn.executable("tree-sitter") == 1 then
    -- The default is 100 jobs at once, enough to run out of memory.
    require("nvim-treesitter").install(parsers, { max_jobs = 2 })
end

vim.api.nvim_create_autocmd("FileType", {
    desc = "Start treesitter where a parser exists",
    callback = function(args)
        pcall(vim.treesitter.start, args.buf)
    end,
})
