vim.pack.add({
    "https://github.com/neovim/nvim-lspconfig",
    "https://github.com/williamboman/mason.nvim",
    "https://github.com/williamboman/mason-lspconfig.nvim",
})

require("mason").setup({})
require("mason-lspconfig").setup({
    ensure_installed = {
        "lua_ls",
        "phpactor",
        "bashls",
        "marksman",
        "ansiblels",
        "eslint",
        "cssls",
        -- "terraformls",
        "dockerls",
        "docker_compose_language_service",
        "pyright",
        "gitlab_ci_ls",
        "helm_ls",
        -- "intelephense",
        "ts_ls",
        "clangd",
        -- "volar",
        -- "pylyzer",
        "tailwindcss",
    },
})

vim.lsp.enable('lua_ls')
vim.lsp.enable('phpactor')
-- vim.lsp.enable('bashls')
-- vim.lsp.enable('marksman')
-- vim.lsp.enable('ansiblels')
vim.lsp.enable('eslint')
vim.lsp.enable('cssls')
-- vim.lsp.enable('stimulus_ls')
-- -- vim.lsp.enable('terraformls')
-- vim.lsp.enable('terraform_lsp')
vim.lsp.enable('dockerls')
vim.lsp.enable('docker_compose_language_service')
-- vim.lsp.enable('pyright')
vim.lsp.enable('gitlab_ci_ls')
vim.lsp.enable('ts_ls')
vim.lsp.config('clangd', {
    cmd = { "clangd", "--query-driver=" .. vim.env.HOME .. "/.platformio/packages/toolchain-xtensa-esp32s3/bin/xtensa-esp32s3-elf-*", "--background-index" },
})
vim.lsp.enable('clangd')
vim.lsp.enable('tailwindcss')

-- local capabilities = require("blink-cmp").get_lsp_capabilities()

vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
vim.keymap.set("n", "gd", vim.lsp.buf.definition, {})
-- vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, {})
