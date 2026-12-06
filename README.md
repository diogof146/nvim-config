# Neovim configuration

https://github.com/user-attachments/assets/971e0058-fd3b-49bd-b533-8a42df7c3620

The editor setup I've used for almost everything since my first year. In my first semester I watched someone write code with only the keyboard, jumping around files and running commands that fast, and I wanted to work like that, so I spent the winter break building this.

It goes together with my [dotfiles](https://github.com/diogof146/dotfiles), which set up the terminal and everything around it. It changes all the time, so some of this README is probably out of date already.

Every keybind is in [keybinds.md](./keybinds.md), grouped by what it does. A lot of stock Vim keys are changed, so read its first section before trying this config.

## Requirements

- Neovim 0.11 or later (the LSP setup uses `vim.lsp.config`)
- Git, npm and ripgrep
- A Nerd Font

## Installing

Back up your current config, clone this one in its place and start Neovim. lazy.nvim installs itself and then every plugin.

```bash
mv ~/.config/nvim ~/.config/nvim.backup
git clone https://github.com/diogof146/nvim-config.git ~/.config/nvim
nvim
```

Language servers are installed through Mason: run `:Mason` and install the ones you need. Their settings are in `lua/lsp/`, one file per server (Lua, Python, TypeScript, HTML/CSS, Tailwind, C/C++, Swift, PHP, Bash, JSON, YAML, TOML, XML and Markdown). Java and C# are set up separately, in `lua/plugins/jdtls.lua` and `lua/plugins/roslyn.lua`.

## Layout

```
init.lua         bootstraps lazy.nvim and loads everything
lua/config/      options, keymaps and autocommands
lua/plugins/     one file per plugin
lua/lsp/         one file per language server
lua/themes/      colour schemes, including my own, made with lush.nvim
spell/           English and Portuguese spell files
keybinds.md      every keybind, since there are a lot of them
```

## Plugins

| Area | Plugins |
| :--- | :--- |
| Plugin and server management | [lazy.nvim](https://github.com/folke/lazy.nvim), [mason.nvim](https://github.com/williamboman/mason.nvim) |
| Completion and snippets | [blink.cmp](https://github.com/saghen/blink.cmp), [LuaSnip](https://github.com/L3MON4D3/LuaSnip), [friendly-snippets](https://github.com/rafamadriz/friendly-snippets) |
| Languages | [nvim-jdtls](https://github.com/mfussenegger/nvim-jdtls), [roslyn.nvim](https://github.com/seblyng/roslyn.nvim), [nvim-unity-sync](https://github.com/apyra/nvim-unity-sync), [xcodebuild.nvim](https://github.com/wojciech-kulik/xcodebuild.nvim), [VimTeX](https://github.com/lervag/vimtex), [tailwind-tools.nvim](https://github.com/luckasRanarison/tailwind-tools.nvim), [lazydev.nvim](https://github.com/folke/lazydev.nvim) |
| Linting and formatting | [none-ls.nvim](https://github.com/nvimtools/none-ls.nvim), [tiny-inline-diagnostic.nvim](https://github.com/rachartier/tiny-inline-diagnostic.nvim) |
| Treesitter | [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter), [context](https://github.com/nvim-treesitter/nvim-treesitter-context), [textobjects](https://github.com/nvim-treesitter/nvim-treesitter-textobjects), [nvim-ts-autotag](https://github.com/windwp/nvim-ts-autotag), [nvim-treesitter-endwise](https://github.com/RRethy/nvim-treesitter-endwise), [rainbow-delimiters.nvim](https://github.com/HiPhish/rainbow-delimiters.nvim) |
| Finding and moving | [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim), [neo-tree.nvim](https://github.com/nvim-neo-tree/neo-tree.nvim), [leap.nvim](https://codeberg.org/andyg/leap.nvim), [project.nvim](https://github.com/ahmedkhalf/project.nvim), [neoscroll.nvim](https://github.com/karb94/neoscroll.nvim) |
| Editing | [nvim-autopairs](https://github.com/windwp/nvim-autopairs), [nvim-surround](https://github.com/kylechui/nvim-surround), [substitute.nvim](https://github.com/gbprod/substitute.nvim), [mini.move](https://github.com/echasnovski/mini.move), [neogen](https://github.com/danymat/neogen), [undo-glow.nvim](https://github.com/y3owk1n/undo-glow.nvim) |
| Git | [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim), [git-conflict.nvim](https://github.com/akinsho/git-conflict.nvim), [codediff.nvim](https://github.com/esmuellert/codediff.nvim) |
| Debugging | [nvim-dap](https://github.com/mfussenegger/nvim-dap), [nvim-dap-ui](https://github.com/rcarriga/nvim-dap-ui), [nvim-dap-python](https://github.com/mfussenegger/nvim-dap-python) |
| Interface | [dashboard-nvim](https://github.com/nvimdev/dashboard-nvim), [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim), [bufferline.nvim](https://github.com/akinsho/bufferline.nvim), [noice.nvim](https://github.com/folke/noice.nvim), [toggleterm.nvim](https://github.com/akinsho/toggleterm.nvim), [mini.icons](https://github.com/echasnovski/mini.icons), [nvim-colorizer.lua](https://github.com/norcalli/nvim-colorizer.lua), [lush.nvim](https://github.com/rktjmp/lush.nvim) |
| Other | [Recover.vim](https://github.com/chrisbra/Recover.vim) |

## Author

[Diogo Ferreira](https://diogof146.com)
