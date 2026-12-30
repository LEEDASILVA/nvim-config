# nvim-config

My personal Neovim configuration, written in Lua and managed with [lazy.nvim](https://github.com/folke/lazy.nvim).

It includes:

- **LSP, completion and snippets** for TypeScript, Svelte, HTML, CSS, Tailwind, GraphQL, Prisma, Go, Python and Lua
- **Formatting on save** and on-demand linting
- **Fuzzy finding** with Telescope and a file explorer with nvim-tree
- **Git signs**, hunk staging and blame
- **Markdown rendering** inside the editor, including images and Mermaid diagrams
- **A built-in cheat sheet** you can open or search with a keymap
- The [kanagawa](https://github.com/rebelot/kanagawa.nvim) color scheme

## Requirements

Neovim **0.12 or newer** (tested on 0.13), plus:

| Tool                                     | Used for                             |
| ---------------------------------------- | ------------------------------------ |
| `git`, `curl`, `tar`, `unzip`            | Downloading plugins and tools        |
| `gcc`, `make`                            | Building parsers and native plugins  |
| `tree-sitter-cli` 0.26.1+ (not npm)      | Installing syntax parsers            |
| `node` and `npm`                         | Most language servers and formatters |
| `go`                                     | The Go language server               |
| `ripgrep`                                | Searching text in a project          |
| `wl-clipboard` (or `xclip` on X11)       | Using the system clipboard           |
| A [Nerd Font](https://www.nerdfonts.com) | Icons                                |

On Arch Linux (install Node with your preferred version manager, or add `nodejs npm`):

```sh
sudo pacman -S neovim git curl tar unzip base-devel tree-sitter-cli go ripgrep wl-clipboard ttf-jetbrains-mono-nerd
```

Optional:

- `black` and `isort` to format Python: `:MasonInstall black isort`
- `imagemagick` and a terminal with the kitty graphics protocol to show images
- `mmdc` ([mermaid-cli](https://github.com/mermaid-js/mermaid-cli)) and Chrome or Chromium to show Mermaid diagrams

## Installation

Back up any existing configuration first:

```sh
mv ~/.config/nvim ~/.config/nvim.bak
```

Then clone the repository and start Neovim:

```sh
git clone https://github.com/LEEDASILVA/nvim-config.git ~/.config/nvim
nvim
```

The first start downloads the plugins and parsers. Language servers and tools are installed once you open a file. Follow the progress with `:Lazy` and `:Mason`, and restart Neovim when they finish.

To build the spelling dictionary, run this once inside Neovim:

```vim
:mkspell! ~/.config/nvim/spell/en.utf-8.add
```

## Usage

The leader key is `Space`. Press it and wait to see the available keymaps.

| Key                         | Action                          |
| --------------------------- | ------------------------------- |
| `<leader>cs`                | Open the cheat sheet            |
| `<leader>fk`                | Search the cheat sheet          |
| `<leader>ff` / `<leader>fs` | Find files / search text        |
| `<leader>ee`                | Toggle the file explorer        |
| `gd` / `gR` / `K`           | Definition / references / docs  |
| `<leader>ca` / `<leader>rn` | Code action / rename            |
| `<leader>mp`                | Format the file or selection    |
| `<leader>l`                 | Lint the file                   |
| `<leader>sv` / `<leader>sh` | Split vertically / horizontally |
| `<leader>ws` / `<leader>wr` | Save / restore the session      |

The full list is in the [cheat sheet](cheatsheets/nvim-cheatsheet.md).

## Maintenance

| Command         | Action                                          |
| --------------- | ----------------------------------------------- |
| `:Lazy update`  | Update plugins (then commit `lazy-lock.json`)   |
| `:Lazy restore` | Go back to the versions in `lazy-lock.json`     |
| `:TSUpdate`     | Update syntax parsers                           |
| `:Mason`        | Manage language servers, formatters and linters |
| `:checkhealth`  | Find problems with the setup                    |

If a tool fails to install in Mason, check that `node -v` and `npm -v` work in the terminal you start Neovim from.

## Structure

```text
init.lua                 entry point
lazy-lock.json           pinned plugin versions
cheatsheets/             the built-in cheat sheet
spell/                   personal spelling word list
lua/lee/
├── lazy.lua             plugin manager setup
├── core/                options, keymaps and cheat sheet window
└── plugins/             one file per plugin
    └── lsp/             language servers and Mason tools
```

To add a plugin, create a new file in `lua/lee/plugins/`. It is loaded automatically.
