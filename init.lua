require('vim._core.ui2').enable()

require("core.options")
require("core.keymaps")
require("core.functionalities")
require("config.filetypes")

vim.pack.add({
    "https://github.com/nvim-lua/plenary.nvim"
})

-- Plugins --
require("plugins.mini-icons")
require("plugins.oil")
require("plugins.autopairs")
require("plugins.surround")
require("plugins.comfy-line-numbers")
require("plugins.comment")
require("plugins.flash")
require("plugins.lualine")
require("plugins.outline")
require("plugins.render-markdown")
require("plugins.tmux-navigation")
require("plugins.lsp")
require("plugins.conform")
require("plugins.blink-cmp")
require("plugins.which-key")
require("plugins.gitsigns")
require("plugins.fugitive")
require("plugins.vim-table-mode")

require("plugins.trouble")
require("plugins.treesitter")
require("plugins.quicker")

require("plugins.bullets")
require("plugins.snacks")
require("plugins.dap")
require("plugins.laravel")
require("plugins.dotnet")
require("plugins.opencode")
require("plugins.claudecode")
-- obsidian.nvim refuses to start without its vault, so skip it when there is none.
if vim.fn.isdirectory(vim.fn.expand("~/Documents/vault")) == 1 then
    require("plugins.obsidian-new")
end

require("plugins.colorscheme.ayu")

require("plugins.copilot")
require("plugins.tint")

-- FUN
-- require("plugins.smear_cursor")
