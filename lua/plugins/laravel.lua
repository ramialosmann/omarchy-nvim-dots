-- plenary is added in init.lua; nvim-nio in plugins/dap.lua (required before this).
vim.pack.add({
    "https://github.com/MunifTanjim/nui.nvim",
    "https://github.com/adalessa/laravel.nvim",
})

local laravel = require("laravel")

laravel.setup({
    features = {
        pickers = { provider = "snacks" },
    },
})

vim.g.Laravel = laravel

-- The plugin registers its own keymaps under <leader>l:
--   ll master picker   la artisan   lr routes   lm make   lc custom commands
--   lo resources       lt code actions          lu artisan hub   lp command center
--   lh artisan docs    <c-g> view finder        gf laravel-aware goto-file
-- None of these clash with <leader>lg (lazygit), so both coexist.
