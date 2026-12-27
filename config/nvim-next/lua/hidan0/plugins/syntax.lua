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
    "latex",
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

-- Compiling parsers needs the tree-sitter CLI and a C compiler; without them
-- the bundled parsers and the regex syntax still work.
if vim.fn.executable("tree-sitter") == 1 then
    require("nvim-treesitter").install(parsers)
end

vim.api.nvim_create_autocmd("FileType", {
    desc = "Start treesitter where a parser exists",
    callback = function(args)
        pcall(vim.treesitter.start, args.buf)
    end,
})
