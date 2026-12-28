-- Debugger core (nvim-dap, dap-ui, listeners, <leader>d keymaps) lives in plugins/dap.lua.
vim.pack.add({
    "https://github.com/GustavEikaas/easy-dotnet.nvim",
})

require("easy-dotnet").setup({
    picker = "snacks",
})

-- .NET project --
vim.keymap.set("n", "<leader>Dr", "<cmd>Dotnet run<cr>", { desc = "Dotnet run" })
vim.keymap.set("n", "<leader>Db", "<cmd>Dotnet build<cr>", { desc = "Dotnet build" })
vim.keymap.set("n", "<leader>Dt", "<cmd>Dotnet testrunner<cr>", { desc = "Dotnet test runner" })
vim.keymap.set("n", "<leader>Dw", "<cmd>Dotnet watch<cr>", { desc = "Dotnet watch" })
vim.keymap.set("n", "<leader>Dd", "<cmd>Dotnet debug<cr>", { desc = "Dotnet debug" })
vim.keymap.set("n", "<leader>Ds", "<cmd>Dotnet secrets<cr>", { desc = "Dotnet user secrets" })
vim.keymap.set("n", "<leader>Dp", "<cmd>Dotnet add package<cr>", { desc = "Dotnet add package" })
