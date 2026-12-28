vim.pack.add({
    "https://github.com/nvim-mini/mini.icons",
})

require("mini.icons").setup()
-- let plugins that ask for nvim-web-devicons transparently use mini.icons
MiniIcons.mock_nvim_web_devicons()
