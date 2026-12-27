local profile = require("hidan0.profile")

if profile.mason then
    require("mason").setup()

    -- mason package names, installed when missing
    local tools = {
        "bash-language-server",
        "clangd",
        "json-lsp",
        "lua-language-server",
        "markdown-oxide",
        "prettier",
        "ruff",
        "rust-analyzer",
        "shellcheck",
        "shfmt",
        "stylua",
        "tinymist",
        "tombi",
        "ty",
        "vtsls",
        "vue-language-server",
        "yaml-language-server",
        "zls",
    }
    local registry = require("mason-registry")
    local missing = vim.tbl_filter(function(tool)
        return not registry.is_installed(tool)
    end, tools)
    if #missing > 0 then
        registry.refresh(function()
            for _, tool in ipairs(missing) do
                registry.get_package(tool):install()
            end
        end)
    end
end

vim.lsp.config("lua_ls", {
    settings = {
        Lua = {
            runtime = { version = "LuaJIT" },
            workspace = { checkThirdParty = false, library = { vim.env.VIMRUNTIME } },
            hint = { enable = true, arrayIndex = "Enable", setType = true },
        },
    },
})

vim.lsp.config("clangd", {
    cmd = {
        "clangd",
        "--background-index",
        "--log=error",
        "--header-insertion=never",
        -- Lets clangd ask the cross compiler for its system headers.
        "--query-driver=**/arm-none-eabi-g*",
    },
})

vim.lsp.config("rust_analyzer", {
    settings = {
        ["rust-analyzer"] = {
            check = { command = "clippy" },
            completion = { callable = { snippets = "none" } },
            inlayHints = { maxLength = 25 },
        },
    },
})

-- rust-analyzer extension: recursive expansion of the macro under the cursor.
local function expand_macro()
    local client = vim.lsp.get_clients({ bufnr = 0, name = "rust_analyzer" })[1]
    if not client then
        return vim.notify("rust-analyzer is not attached", vim.log.levels.WARN)
    end
    local params = vim.lsp.util.make_position_params(0, client.offset_encoding)
    ---@diagnostic disable-next-line: param-type-mismatch
    client:request("rust-analyzer/expandMacro", params, function(err, result)
        if err or not result then
            return vim.notify(err and err.message or "No macro under the cursor", vim.log.levels.WARN)
        end
        vim.cmd("botright vnew")
        local buf = vim.api.nvim_get_current_buf()
        vim.bo[buf].buftype = "nofile"
        vim.bo[buf].bufhidden = "wipe"
        local text = "// " .. result.name .. "\n\n" .. result.expansion
        vim.api.nvim_buf_set_lines(buf, 0, -1, false, vim.split(text, "\n"))
        vim.bo[buf].modifiable = false
        pcall(vim.treesitter.start, buf, "rust")
        vim.wo[0][0].spell = false
        vim.keymap.set("n", "q", "<Cmd>close<CR>", { buf = buf, desc = "Close expansion" })
    end)
end

vim.api.nvim_create_autocmd("FileType", {
    pattern = "rust",
    callback = function(args)
        vim.keymap.set("n", "<localleader>e", expand_macro, { buf = args.buf, desc = "Expand macro" })
    end,
})

-- vtsls handles the TypeScript inside .vue files, vue_ls the rest.
vim.lsp.config("vtsls", {
    filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact", "vue" },
    settings = {
        vtsls = {
            tsserver = {
                globalPlugins = {
                    {
                        name = "@vue/typescript-plugin",
                        location = vim.fs.joinpath(
                            vim.fn.stdpath("data"),
                            "mason/packages/vue-language-server/node_modules/@vue/language-server"
                        ),
                        languages = { "vue" },
                        configNamespace = "typescript",
                    },
                },
            },
        },
    },
})

-- tinymist treats the focused file as the whole document, so a chapter reports
-- every label and citation defined elsewhere as missing. Pin the nearest
-- main.typ above the buffer instead; without one, go back to the focused file.
vim.lsp.config("tinymist", {
    -- Its INFO log on stderr ends up in lsp.log as errors.
    cmd_env = { TINYMIST_LOG = "tinymist=warn,sync_ls=warn" },
    settings = {
        formatterMode = "typstyle",
        formatterPrintWidth = 88,
        formatterProseWrap = true,
    },
})

local pinned = {} -- client id -> main file, false when unpinned
local function pin_typst_main(client, buf)
    local dir = vim.fs.root(buf, "main.typ")
    local main = dir and vim.fs.joinpath(dir, "main.typ") or false
    if (pinned[client.id] or false) ~= main then
        pinned[client.id] = main
        client:exec_cmd({
            title = "Pin main file",
            command = "tinymist.pinMain",
            arguments = { main or vim.NIL },
        }, { bufnr = buf })
    end
end

vim.api.nvim_create_autocmd({ "LspAttach", "BufEnter" }, {
    pattern = "*.typ",
    callback = function(args)
        for _, client in ipairs(vim.lsp.get_clients({ bufnr = args.buf, name = "tinymist" })) do
            pin_typst_main(client, args.buf)
        end
    end,
})

vim.api.nvim_create_autocmd("FileType", {
    pattern = "typst",
    callback = function(args)
        vim.keymap.set("n", "<localleader>p", function()
            local client = vim.lsp.get_clients({ bufnr = args.buf, name = "tinymist" })[1]
            if client then
                client:exec_cmd({ title = "Preview", command = "tinymist.startDefaultPreview" }, { bufnr = args.buf })
            end
        end, { buf = args.buf, desc = "Typst live preview in the browser" })
    end,
})

-- Logs every operation through window/logMessage, which once grew lsp.log to
-- 14 GB.
vim.lsp.config("markdown_oxide", {
    handlers = { ["window/logMessage"] = function() end },
})

vim.lsp.enable(profile.servers)

vim.lsp.inlay_hint.enable(true)
vim.keymap.set("n", "<leader>ti", function()
    vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
end, { desc = "Toggle inlay hints" })

vim.api.nvim_create_autocmd("LspAttach", {
    desc = "Prefer LSP folds when available (markdown stays on treesitter)",
    callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        if
            not client
            or vim.bo[args.buf].filetype == "markdown"
            or not client:supports_method("textDocument/foldingRange")
        then
            return
        end
        -- Switch only once the server answers with some folds: until then
        -- vim.lsp.foldexpr() finds none, and lua_ls takes several seconds.
        local params = { textDocument = vim.lsp.util.make_text_document_params(args.buf) }
        client:request("textDocument/foldingRange", params, function(_, ranges)
            if ranges and #ranges > 0 then
                for _, win in ipairs(vim.fn.win_findbuf(args.buf)) do
                    vim.wo[win][0].foldexpr = "v:lua.vim.lsp.foldexpr()"
                end
            end
        end, args.buf)
    end,
})

vim.api.nvim_create_autocmd("FileType", {
    pattern = { "c", "cpp" },
    callback = function(args)
        vim.keymap.set("n", "<localleader>h", "<Cmd>LspClangdSwitchSourceHeader<CR>", {
            buf = args.buf,
            desc = "Switch source/header",
        })
    end,
})
