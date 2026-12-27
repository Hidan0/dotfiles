-- Cache compiled Lua modules: faster startup.
vim.loader.enable()

require("hidan0.options")
require("hidan0.keymaps")
require("hidan0.pack")

require("hidan0.plugins.ui")
require("hidan0.plugins.snacks")
require("hidan0.plugins.editing")
require("hidan0.plugins.git")
require("hidan0.plugins.syntax")
require("hidan0.plugins.lsp")
require("hidan0.completion")
require("hidan0.plugins.markdown")

require("hidan0.terminal")

if require("hidan0.profile").notes then
    require("hidan0.notes")
end
