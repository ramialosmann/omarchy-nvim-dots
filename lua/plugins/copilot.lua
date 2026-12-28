vim.g.copilot_enabled = false -- off by default; :Copilot enable to turn on

vim.pack.add({
    "https://github.com/github/copilot.vim"
})

-- Ctrl + L instead of tab
vim.g.copilot_to_tab_map = true

vim.keymap.set("i", "<C-l>", 'copilot#Accept("\\<CR>")', {
    expr = true,
    replace_keycodes = false,
    desc = "Accept Copilot Suggestion"
})


-- Optional extras
vim.keymap.set("i", "<C-;>", "<Plug>(copilot-accept-word)")   -- accept one word
vim.keymap.set("i", "<M-]>", "<Plug>(copilot-next)")           -- next suggestion
vim.keymap.set("i", "<M-[>", "<Plug>(copilot-previous)")       -- prev suggestion



