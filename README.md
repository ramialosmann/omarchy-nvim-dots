# Neovim dots for Omarchy

![Two files side by side, the unfocused one dimmed](preview.png)

My Neovim setup on [Omarchy](https://omarchy.org). Plain Lua, no plugin manager to install: Neovim's own `vim.pack` does the work. The background stays see-through, and the window you aren't in fades back.

## Install

Needs Neovim 0.12 or newer, `git`, `ripgrep`, `fd`, `lazygit`, the `tree-sitter` CLI, a C compiler and a Nerd Font.

```sh
mv ~/.config/nvim ~/.config/nvim.bak
git clone https://github.com/ramialosmann/omarchy-nvim-dots ~/.config/nvim
nvim
```

The first start downloads the plugins, parsers and language servers, so give it a minute.

## Keys

The leader key is `Space`, and `jk` leaves insert mode.

| Key | What it does |
| --- | --- |
| `-` | Browse files like a buffer (Oil) |
| `Space f f` | Find a file |
| `Space f s` | Search text |
| `Space f b` | Switch buffer |
| `s` | Jump anywhere on screen (Flash) |
| `gd` / `K` | Go to definition / show docs |
| `Space c a` | Code actions |
| `Space g f` | Format |
| `Space x x` | All problems in the project |
| `Space o` | Outline of the file |
| `Space l g` | Lazygit |
| `Space t t` | Terminal |
| `Space a c` | Claude Code |
| `Space d t` / `Space d c` | Breakpoint / start debugging |
| `Ctrl+H/J/K/L` | Move between splits and tmux panes |

![Finding a file with a live preview](assets/find.png)

## What's inside

- **Languages:** TypeScript, PHP and Laravel, .NET, Python, C and C++, Lua, CSS and Tailwind, Docker, GitLab CI and Helm.
- **AI:** Claude Code and opencode. Copilot is installed but off until you run `:Copilot enable`.
- **Clipboard:** copying works over SSH and inside tmux too.
- **Notes:** Obsidian support, on only if you have a vault at `~/Documents/vault`. Change the path in `init.lua` and `lua/plugins/obsidian-new.lua`.
- **Line numbers:** relative ones that only use the digits 1 to 5, so your left hand never leaves its side.

## Good to know

- `easy-dotnet` tries to install a .NET tool on its own. If you don't write C#, remove `require("plugins.dotnet")` from `init.lua`.
- Your status line and colors come from Ayu. Other color schemes are in `lua/plugins/colorscheme/`.

## Credits

Based on [Ripply's dotfiles](https://github.com/Ripply3000/dotfiles), shared with permission and reworked for Linux. Thank you, Ripply.
