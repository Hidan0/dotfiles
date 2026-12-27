-- Every home/work difference lives here: the rest of the config only reads
-- these flags. Select with NVIM_PROFILE=home|work; without it, Windows is work.
local name = vim.env.NVIM_PROFILE
if name ~= "home" and name ~= "work" then
    name = vim.fn.has("win32") == 1 and "work" or "home"
end

local vault = vim.fs.normalize("~/notes/second_brain")

-- Keeps the servers whose program is on PATH, so a machine can add them one at
-- a time. Takes server name -> executable.
local function installed(servers)
    local names = vim.tbl_filter(function(server)
        return vim.fn.executable(servers[server]) == 1
    end, vim.tbl_keys(servers))
    table.sort(names)
    return names
end

local profiles = {
    home = {
        notes = vim.fn.isdirectory(vault) == 1,
        ui2 = true,
        math = true,
        mason = true,
        format_on_save = true,
        spelllang = "en,it,cjk",
        servers = {
            "bashls",
            "clangd",
            "jsonls",
            "lua_ls",
            "markdown_oxide",
            "ruff",
            "rust_analyzer",
            "tinymist",
            "tombi",
            "ty",
            "vtsls",
            "vue_ls",
            "yamlls",
            "zls",
        },
    },
    work = {
        notes = false,
        ui2 = false,
        math = false,
        mason = false, -- tools come from MSYS2 pacman and rustup
        format_on_save = false, -- reformatting legacy C would pollute diffs
        spelllang = "en",
        servers = installed({
            bashls = "bash-language-server",
            clangd = "clangd",
            jsonls = "vscode-json-language-server",
            ruff = "ruff",
            rust_analyzer = "rust-analyzer",
            tombi = "tombi",
            ty = "ty",
            yamlls = "yaml-language-server",
        }),
    },
}

local profile = profiles[name]
profile.name = name
profile.vault = vault
return profile
