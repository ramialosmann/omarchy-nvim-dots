-- dim inactive windows by darkening their fg colors (works with transparent bg)
vim.pack.add({
    "https://github.com/levouh/tint.nvim",
})

require("tint").setup({
    tint = -45,       -- darker = more negative
    saturation = 0.6, -- 1.0 keeps full color
})
