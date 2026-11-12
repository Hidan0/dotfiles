-- Enable Inlay Hints
vim.lsp.inlay_hint.enable(true)

vim.keymap.set("n", "<leader>ti", function()
    vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
end, { desc = "Toggle LSP inlay hints" })

-- Prefer LSP folds when the server provides them (markdown stays on treesitter)
vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        local win = vim.fn.bufwinid(args.buf)
        if
            client
            and win ~= -1
            and vim.bo[args.buf].filetype ~= "markdown"
            and client:supports_method("textDocument/foldingRange")
        then
            vim.wo[win][0].foldexpr = "v:lua.vim.lsp.foldexpr()"
        end
    end,
})

return {
    {
        "mason-org/mason.nvim",
        config = function()
            require("mason").setup()
        end,
    },
    {
        "neovim/nvim-lspconfig",
        dependencies = {
            "saghen/blink.cmp",
            {
                "folke/lazydev.nvim",
                ft = "lua", -- only load on lua files
                opts = {
                    library = {
                        -- See the configuration section for more details
                        -- Load luvit types when the `vim.uv` word is found
                        { path = "${3rd}/luv/library", words = { "vim%.uv" } },
                    },
                },
            },
        },
        config = function()
            -- Lua
            vim.lsp.config("lua_ls", {
                settings = {
                    Lua = {
                        hint = {
                            enable = true,
                            arrayIndex = "Enable",
                            await = true,
                            paramName = "All",
                            paramType = true,
                            semicolon = "Disable",
                            setType = true,
                        },
                    },
                },
            })

            -- Rust
            vim.lsp.config("rust_analyzer", {
                settings = {
                    ["rust-analyzer"] = {
                        checkOnSave = true,
                        check = {
                            command = "clippy",
                        },
                        completion = {
                            callable = {
                                snippets = "none",
                            },
                        },
                        inlayHints = {
                            bindingModeHints = {
                                enable = false,
                            },
                            chainingHints = {
                                enable = true,
                            },
                            closingBraceHints = {
                                enable = true,
                                minLines = 25,
                            },
                            closureReturnTypeHints = {
                                enable = "never",
                            },
                            lifetimeElisionHints = {
                                enable = "never",
                                useParameterNames = false,
                            },
                            maxLength = 25,
                            parameterHints = {
                                enable = true,
                            },
                            reborrowHints = {
                                enable = "never",
                            },
                            renderColons = true,
                            typeHints = {
                                enable = true,
                                hideClosureInitialization = false,
                                hideNamedConstructor = false,
                            },
                        },
                    },
                },
            })

            -- typst
            vim.lsp.config("tinymist", {
                settings = {
                    formatterMode = "typstyle",
                },
            })

            -- markdown_oxide logs every operation via window/logMessage, which
            -- bloated ~/.local/state/nvim/lsp.log to ~14GB. Drop its log
            -- messages (this client only) to keep the log from ballooning.
            vim.lsp.config("markdown_oxide", {
                handlers = {
                    ["window/logMessage"] = function() end,
                },
            })

            -- Enable language servers
            vim.lsp.enable({
                "lua_ls",
                "rust_analyzer",
                "tinymist",
                "markdown_oxide",
                "zls",
            })
        end,
    },
    {
        "vxpm/ferris.nvim",
        opts = {},
    },
}
