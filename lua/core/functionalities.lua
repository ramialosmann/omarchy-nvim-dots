-- highlight on yank
vim.api.nvim_create_autocmd("TextYankPost", {
    callback = function()
        vim.highlight.on_yank()
    end,
})

-- Diagnostics: Neovim 0.11+ ships virtual_text off, so error text was invisible --
-- underline and a signcolumn mark were the only cues.
vim.diagnostic.config({
    virtual_text = { spacing = 2, prefix = "●" },
    severity_sort = true,
})
