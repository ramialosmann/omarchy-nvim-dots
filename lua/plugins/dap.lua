-- Debugger core. Language adapters live here; language plugins stay in their own files.
vim.pack.add({
    "https://github.com/mfussenegger/nvim-dap",
    "https://github.com/nvim-neotest/nvim-nio",
    "https://github.com/rcarriga/nvim-dap-ui",
})

local dap, dapui = require("dap"), require("dapui")

dapui.setup()

dap.listeners.before.attach.dapui_config = function()
    dapui.open()
end
dap.listeners.before.launch.dapui_config = function()
    dapui.open()
end
dap.listeners.before.event_terminated.dapui_config = function()
    dapui.close()
end
dap.listeners.before.event_exited.dapui_config = function()
    dapui.close()
end

-- PHP / Xdebug. "launch" is vscode-php-debug's name for listening; 9003 is Xdebug 3.
-- pathMappings is only needed under Sail/Docker, where paths differ from the host.
dap.adapters.php = {
    type = "executable",
    command = vim.fn.stdpath("data") .. "/mason/bin/php-debug-adapter",
}

dap.configurations.php = {
    {
        type = "php",
        request = "launch",
        name = "Listen for Xdebug",
        port = 9003,
    },
}

-- .NET adapters are registered by easy-dotnet (see dotnet.lua).

vim.keymap.set("n", "<leader>dt", function() dap.toggle_breakpoint() end, { desc = "Toggle breakpoint" })
vim.keymap.set("n", "<leader>dc", function() dap.continue() end, { desc = "Continue" })
vim.keymap.set("n", "<leader>dx", function() dap.terminate() end, { desc = "Terminate" })
vim.keymap.set("n", "<leader>do", function() dap.step_over() end, { desc = "Step over" })
vim.keymap.set("n", "<leader>di", function() dap.step_into() end, { desc = "Step into" })
vim.keymap.set("n", "<leader>dO", function() dap.step_out() end, { desc = "Step out" })
vim.keymap.set("n", "<leader>du", function() dapui.toggle() end, { desc = "Toggle DAP UI" })
