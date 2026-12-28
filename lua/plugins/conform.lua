-- Formatting (the "Prettier for Neovim") -- manual trigger via <leader>gf
vim.pack.add({
    "https://github.com/stevearc/conform.nvim"
})

require("conform").setup({
    formatters_by_ft = {
        lua = { "stylua" },
        javascript = { "prettier" },
        javascriptreact = { "prettier" },
        typescript = { "prettier" },
        typescriptreact = { "prettier" },
        json = { "prettier" },
        jsonc = { "prettier" },
        css = { "prettier" },
        scss = { "prettier" },
        html = { "prettier" },
        yaml = { "prettier" },
        markdown = { "prettier" },
        graphql = { "prettier" },
        cs = { "csharpier" },
        php = { "pint" },
        blade = { "blade-formatter" },
    },
    formatters = {
        csharpier = { args = { "format", "--stdin-path", "$FILENAME" } },
    },
    -- No format_on_save: manual only.
})

-- Format the current buffer. Falls back to LSP formatting if no formatter matches.
vim.keymap.set({ "n", "v" }, "<leader>gf", function()
    require("conform").format({ async = true, lsp_format = "fallback" })
end, { desc = "Format buffer" })
