# Keybindings Quick Reference

Leader key: `Space`

---

## General

| Key | Action |
|---|---|
| `<Esc>` | Clear search highlight |
| `U` | Redo |
| `q:` | Close command window (`:q`) |
| `<leader>Q` | Close all buffers |
| `<leader>q` | Delete current buffer |
| `<leader>cp` | Copy full file path to clipboard |
| `<leader>x` | Open current file in system app |
| `<leader>ee` | Show diagnostic float at cursor |

---

## Navigation

| Key | Action |
|---|---|
| `j` / `k` | Move by visual line (respects wrap) |
| `<` / `>` | Indent (visual, reselects) |
| `p` | Paste without overwriting register (visual) |

---

## LSP _(buffer-local, active when LSP attaches)_

| Key | Action |
|---|---|
| `gd` | Go to definition |
| `gt` | Go to type definition |
| `gi` | Go to implementation |
| `gr` | Go to references |
| `K` | Hover documentation |
| `<leader>a` | Code action |
| `<leader>rn` | Rename symbol |
| `<leader>uh` | Toggle inlay hints |
| `[d` / `]d` | Prev / next diagnostic |

---

## Telescope

| Key | Action |
|---|---|
| `<leader>f` | Find files |
| `<leader>b` | Open buffers |
| `<leader>er` | Recent files |
| `<leader>g` | Grep project |
| `<leader>G` | Grep all files (inc. ignored) |
| `<leader>s` | Document symbols |
| `<leader>/` | Fuzzy find in current buffer |
| `<leader>;` | Resume last search |

**Inside grep:** `<C-k>` toggle quotes · `<C-i>` add glob · `<C-Space>` fuzzy refine

---

## Harpoon

| Key | Action |
|---|---|
| `<leader>a` | Add file to harpoon |
| `<leader>l` | Toggle harpoon menu |
| `<leader>c` | Clear harpoon list |
| `<leader>1-6` | Jump to mark 1–6 |

---

## Git — Gitsigns

| Key | Action |
|---|---|
| `]h` / `[h` | Next / prev hunk |
| `gs` | Stage hunk |
| `gS` | Undo stage hunk |
| `gp` | Preview hunk |
| `gB` | Blame current line |

## Git — Diffview _(new)_

| Key | Action |
|---|---|
| `<leader>vo` | Open diff view |
| `<leader>vh` | Current file history |
| `<leader>vH` | Full project history |
| `<leader>vq` | Close diff view |

---

## Diagnostics — Trouble _(new)_

| Key | Action |
|---|---|
| `<leader>d` | Buffer diagnostics |
| `<leader>D` | Project diagnostics |
| `<leader>tq` | Quickfix list |
| `<leader>tl` | Location list |

---

## Code Editing

| Key | Action |
|---|---|
| `<leader>cf` | Format current file |
| `<leader>m` | Split / join toggle (treesj) _(new)_ |
| `gcc` | Toggle line comment |
| `gbc` | Toggle block comment |
| `ys{motion}{char}` | Add surround |
| `cs{old}{new}` | Change surround |
| `ds{char}` | Delete surround |
| `S{char}` | Surround selection (visual) |

---

## TODOs _(new)_

| Key | Action |
|---|---|
| `<leader>tt` | Find all TODOs in project |
| `]t` / `[t` | Next / prev TODO |

---

## Outline — Aerial _(new)_

| Key | Action |
|---|---|
| `<leader>o` | Toggle symbol outline |
| `}` / `{` | Next / prev symbol |

---

## File Explorer — Oil

| Key | Action |
|---|---|
| `-` | Open oil (file browser) |

---

## Terminal

| Key | Action |
|---|---|
| `<F1>` | Toggle floating terminal |
