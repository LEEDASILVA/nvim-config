# 🧠 Neovim Cheat Sheet

> `<leader>` = `Space` · `<leader>cs` opens this sheet · `<leader>fk` fuzzy-searches it
> Inside this window: `/` to search, `q` or `Esc` to close
> Forgot a key? Press `<leader>` and wait: which-key lists everything under it

## 🗺️ Leader Groups

| Key         | Group                       |
| ----------- | --------------------------- |
| `<leader>f` | Find (Telescope)            |
| `<leader>e` | Explorer (nvim-tree)        |
| `<leader>s` | Splits                      |
| `<leader>t` | Tabs                        |
| `<leader>w` | Window maximize & sessions  |
| `<leader>h` | Git hunks (gitsigns)        |
| `<leader>m` | Format / markdown render    |
| `<leader>c` | Code actions & cheat sheet  |
| `<leader>r` | Rename symbol / restart LSP |
| `<leader>d` | Line diagnostics popup      |
| `<leader>l` | Lint current file           |
| `<leader>?` | Keymaps for this buffer     |

---

## ✍️ Insert Mode

| Key | Action                     |
| --- | -------------------------- |
| `i` | Insert before cursor       |
| `I` | Insert at start of line    |
| `a` | Append after cursor        |
| `A` | Append at end of line      |
| `o` | Open line below and insert |
| `O` | Open line above and insert |

## ⛵ Motions

| Key         | Action                                  |
| ----------- | --------------------------------------- |
| `h j k l`   | Left, down, up, right                   |
| `w` / `e`   | Next word start / word end              |
| `b` / `ge`  | Previous word start / word end          |
| `0` / `^`   | Line start (column 0 / first character) |
| `$`         | End of line                             |
| `gg` / `G`  | Top / bottom of file                    |
| `%`         | Jump to matching bracket                |
| `{` / `}`   | Previous / next paragraph               |
| `]]` / `[[` | Next / previous section (header in .md) |
| `zz`        | Center current line on screen           |
| `<C-d>`     | Scroll half page down                   |
| `<C-u>`     | Scroll half page up                     |
| `<C-o>`     | Jump back                               |
| `<C-i>`     | Jump forward                            |

## 🔍 Search

| Key          | Action                                    |
| ------------ | ----------------------------------------- |
| `/pattern`   | Search forward                            |
| `?pattern`   | Search backward                           |
| `n` / `N`    | Next / previous match                     |
| `*` / `#`    | Search word under cursor forward/backward |
| `<leader>nh` | Clear search highlight                    |

## ✂️ Editing

| Key          | Action                                  |
| ------------ | --------------------------------------- |
| `x`          | Delete character                        |
| `r`          | Replace character                       |
| `dd`         | Delete line                             |
| `yy`         | Yank line (system clipboard)            |
| `p` / `P`    | Paste after / before cursor             |
| `u`          | Undo (history kept after closing file)  |
| `<C-r>`      | Redo                                    |
| `.`          | Repeat last change                      |
| `ciw`        | Change inner word                       |
| `di(`        | Delete inside parentheses               |
| `<A-j>`      | Move line (or selection) down           |
| `<A-k>`      | Move line (or selection) up             |
| `s{motion}`  | Substitute motion with register         |
| `ss`         | Substitute line with register           |
| `S`          | Substitute to end of line with register |
| `s` (visual) | Substitute selection with register      |

## 📋 Visual Mode

| Key         | Action                            |
| ----------- | --------------------------------- |
| `v`         | Character-wise selection          |
| `V`         | Line-wise selection               |
| `<C-v>`     | Block (column) selection          |
| `>` / `<`   | Indent / unindent                 |
| `y` `d` `c` | Yank / delete / change selection  |
| `<C-Space>` | Start / grow treesitter selection |
| `<BS>`      | Shrink treesitter selection       |

---

## 🔭 Find (Telescope)

| Key               | Action                             |
| ----------------- | ---------------------------------- |
| `<leader>ff`      | Find files in cwd                  |
| `<leader>fr`      | Recent files                       |
| `<leader>fs`      | Live grep string in cwd            |
| `<leader>fc`      | Grep string under cursor           |
| `<leader>fb`      | Open buffers                       |
| `<leader>ft`      | Open tabs                          |
| `<leader>fT`      | TODO comments                      |
| `<leader>fh`      | Help tags                          |
| `<leader>fk`      | Search this cheat sheet            |
| `<C-j>` / `<C-k>` | Next / previous result (in picker) |
| `<C-d>`           | Delete buffer (in buffer picker)   |

## 🌳 File Explorer (nvim-tree)

| Key          | Action                          |
| ------------ | ------------------------------- |
| `<leader>ee` | Toggle explorer                 |
| `<leader>ef` | Toggle explorer on current file |
| `<leader>ec` | Collapse explorer               |
| `<leader>er` | Refresh explorer                |
| `g?`         | Show all keys (inside explorer) |
| `a`          | New file / dir (end with `/`)   |
| `r` / `d`    | Rename / delete                 |

## 🔀 Splits & Windows

| Key                   | Action                         |
| --------------------- | ------------------------------ |
| `<leader>sv`          | Split vertically               |
| `<leader>sh`          | Split horizontally             |
| `<leader>se`          | Make splits equal size         |
| `<leader>sx`          | Close current split            |
| `<leader>wm`          | Toggle maximize current window |
| `<C-w> h/j/k/l`       | Move between splits            |
| `<C-w> >` / `<`       | Wider / narrower               |
| `<C-w> +` / `-`       | Taller / shorter               |
| `<C-w> \|` / `_`      | Maximize width / height        |
| `:vertical resize 80` | Set width to 80 columns        |
| `:resize 20`          | Set height to 20 lines         |

## 🗂️ Tabs & Buffers

| Key                 | Action                         |
| ------------------- | ------------------------------ |
| `<leader>tn`        | New tab                        |
| `<leader>tx`        | Close tab                      |
| `<leader>tf`        | Open current buffer in new tab |
| `<C-l>` / `<C-h>`   | Next / previous tab            |
| `gt` / `gT`         | Next / previous tab            |
| `:ls`               | List buffers                   |
| `:bnext` / `:bprev` | Next / previous buffer         |
| `:bd`               | Delete buffer                  |

## 💾 Sessions & Files

| Key            | Action                  |
| -------------- | ----------------------- |
| `<leader>wr`   | Restore session for cwd |
| `<leader>ws`   | Save session            |
| `<leader>we`   | Search sessions         |
| `:w` / `:q`    | Write / quit            |
| `:wq` / `:x`   | Write and quit          |
| `:e file`      | Open file               |
| `:saveas name` | Save buffer as new file |

---

## 🔧 LSP (code files)

| Key          | Action                         |
| ------------ | ------------------------------ |
| `gd`         | Definitions (Telescope)        |
| `gD`         | Go to declaration              |
| `gi`         | Implementations (Telescope)    |
| `gR`         | References (Telescope)         |
| `gy`         | Type definitions (Telescope)   |
| `K`          | Hover documentation            |
| `<leader>ca` | Code action (normal & visual)  |
| `<leader>rn` | Rename symbol                  |
| `<leader>rs` | Restart LSP                    |
| `<leader>d`  | Line diagnostics popup         |
| `<leader>D`  | Buffer diagnostics (Telescope) |
| `]d` / `[d`  | Next / previous diagnostic     |

## ⚡ Completion (insert mode)

| Key               | Action                |
| ----------------- | --------------------- |
| `<C-Space>`       | Show completions      |
| `<C-j>` / `<C-k>` | Next / previous item  |
| `<CR>`            | Confirm selected item |
| `<C-e>`           | Close menu            |
| `<C-f>` / `<C-b>` | Scroll docs down / up |

## 🎨 Formatting

| Key          | Action                   |
| ------------ | ------------------------ |
| (on save)    | Auto-format with conform |
| `<leader>mp` | Format file / selection  |

## 🧹 Linting

| Key         | Action                                                       |
| ----------- | ------------------------------------------------------------ |
| `<leader>l` | Lint current file (eslint_d for JS/TS, golangci-lint for Go) |
| (automatic) | LSP errors show at the end of the line                       |

## 🔑 Keymap Help (which-key)

| Key                    | Action                              |
| ---------------------- | ----------------------------------- |
| `<leader>` (wait)      | Popup of every `<leader>` keymap    |
| `g` / `]` / `[` (wait) | Popup of keymaps under that prefix  |
| `<leader>?`            | Keymaps local to the current buffer |
| `<BS>` (in popup)      | Go back up one level                |

---

## 🌿 Git Hunks (gitsigns)

| Key          | Action                                 |
| ------------ | -------------------------------------- |
| `]h` / `[h`  | Next / previous hunk                   |
| `<leader>hs` | Stage hunk (or visual selection)       |
| `<leader>hr` | Reset hunk (or visual selection)       |
| `<leader>hS` | Stage whole buffer                     |
| `<leader>hR` | Reset whole buffer                     |
| `<leader>hu` | Undo last stage                        |
| `<leader>hp` | Preview hunk diff                      |
| `<leader>hb` | Full blame for line                    |
| `<leader>hB` | Toggle inline line blame               |
| `<leader>hd` | Diff against index                     |
| `<leader>hD` | Diff against HEAD~                     |
| `ih`         | Hunk text object (`dih`, `vih`, `yih`) |

## 📝 Markdown

| Key          | Action                         |
| ------------ | ------------------------------ |
| `<leader>mr` | Toggle in-editor rendering     |
| `<leader>ms` | Turn rendering off             |
| (automatic)  | Mermaid & images render inline |

## ✅ TODO Comments

| Key          | Action               |
| ------------ | -------------------- |
| `]t` / `[t`  | Next / previous TODO |
| `<leader>fT` | Search all TODOs     |

## 📋 Quickfix & Location Lists

| Key      | Action                 |
| -------- | ---------------------- |
| `:copen` | Open quickfix list     |
| `:cnext` | Next quickfix item     |
| `:cprev` | Previous quickfix item |
| `:lopen` | Open location list     |
| `:lnext` | Next location          |
| `:lprev` | Previous location      |

## 🧩 Misc

| Key           | Action                      |
| ------------- | --------------------------- |
| `<leader>s.`  | Toggle visible whitespace   |
| `<leader>cs`  | Open this cheat sheet       |
| `:set nu rnu` | Absolute + relative numbers |
| `:set wrap`   | Wrap long lines             |
| `:set spell!` | Toggle spell check          |
| `]s` / `[s`   | Next / previous misspelling |
| `z=`          | Spelling suggestions        |
| `:Lazy`       | Plugin manager              |
| `:Mason`      | LSP / tool installer        |
