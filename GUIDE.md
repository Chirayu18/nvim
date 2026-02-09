# Neovim Configuration Guide

> **Leader Key:** `Space`  
> **Local Leader Key:** `\`

---

## Table of Contents
- [Core Keymaps](#core-keymaps)
- [Window/Split Management](#windowsplit-management)
- [Text Editing](#text-editing)
- [Line Operations](#line-operations)
- [Find and Replace](#find-and-replace)
- [Multiple Cursors](#multiple-cursors)
- [LSP Keymaps](#lsp-keymaps)
- [Fuzzy Finder (Snacks Picker)](#fuzzy-finder-snacks-picker)
- [File Explorer (Oil.nvim)](#file-explorer-oilnvim)
- [Terminal](#terminal)
- [Completion (Blink.cmp)](#completion-blinkcmp)
- [User Commands](#user-commands)
- [Autocommands](#autocommands)
- [Options](#options)

---

## Core Keymaps

### Basic Operations
| Key | Mode | Description |
|-----|------|-------------|
| `<C-q>` | Normal | Quit Neovim |
| `<C-s>` | Normal, Insert | Save buffer |
| `<C-y>` | Normal | Copy entire buffer to clipboard |
| `<C-c>` | Normal | Delete buffer |
| `<Tab>` | Normal | Next buffer |
| `<S-Tab>` | Normal | Previous buffer |
| `<Esc>` | Normal | Clear search highlights |
| `<S-w>` | Normal | Hide WinBar |

---

## Window/Split Management

| Key | Mode | Description |
|-----|------|-------------|
| `\sv` | Normal | Create vertical split |
| `\sh` | Normal | Create horizontal split |
| `\sc` | Normal | Close current split |
| `\so` | Normal | Close all splits except current |
| `<C-k>` | Normal | Move to split above |
| `<C-j>` | Normal | Move to split below |
| `<C-h>` | Normal | Move to split left |
| `<C-l>` | Normal | Move to split right |

---

## Text Editing

### Wrapping Text
| Key | Mode | Description |
|-----|------|-------------|
| `\(` | Normal, Visual | Wrap text in parentheses `()` |
| `\[` | Normal, Visual | Wrap text in square brackets `[]` |
| `\{` | Normal, Visual | Wrap text in curly braces `{}` |
| `\"` | Normal, Visual | Wrap text in quotes `""` |

### Surrounding (via nvim-surround)
| Key | Mode | Description |
|-----|------|-------------|
| `(` or `)` | Visual | Surround selection with `()` |
| `{` or `}` | Visual | Surround selection with `{}` |
| `[` or `]` | Visual | Surround selection with `[]` |

### Appending Characters
| Key | Mode | Description |
|-----|------|-------------|
| `\,` | Normal | Append comma at end of line |
| `\;` | Normal | Append semicolon at end of line |

### Indentation
| Key | Mode | Description |
|-----|------|-------------|
| `>` | Visual | Indent selection (keeps selection) |
| `<` | Visual | Outdent selection (keeps selection) |

### Miscellaneous
| Key | Mode | Description |
|-----|------|-------------|
| `\U` | Normal | Capitalize current word (uppercase) |

---

## Line Operations

| Key | Mode | Description |
|-----|------|-------------|
| `B` | Normal, Visual | Jump to beginning of line (equivalent to `^`) |
| `E` | Normal, Visual | Jump to end of line (equivalent to `$`) |
| `<CR>` | Normal | Insert blank line below cursor |
| `<S-CR>` | Normal | Insert blank line above cursor |
| `<A-j>` | Normal, Visual | Move line/selection down |
| `<A-k>` | Normal, Visual | Move line/selection up |

---

## Find and Replace

| Key | Mode | Description |
|-----|------|-------------|
| `\fw` | Normal | Replace cursor word in entire buffer |
| `\fl` | Normal | Replace cursor word in current line |

---

## Multiple Cursors

### Simple Multiple Cursors
1. Position cursor on word or make a visual selection
2. Hit `cn` to initiate
3. Type the new word
4. Press `Esc` to return to Normal mode
5. Hit `.` (dot) to repeat for next occurrence

| Key | Mode | Description |
|-----|------|-------------|
| `cn` | Normal, Visual | Initiate multiple cursors (forward) |
| `cN` | Normal, Visual | Initiate multiple cursors (backward) |

### Macro-based Multiple Cursors
1. Position cursor on word or make a visual selection
2. Hit `cq` to start recording macro
3. Perform your changes
4. Press `Esc` to return to Normal mode
5. Hit `Enter` to repeat macro on all matches

| Key | Mode | Description |
|-----|------|-------------|
| `cq` | Normal, Visual | Initiate macro-based multiple cursors (forward) |
| `cQ` | Normal, Visual | Initiate macro-based multiple cursors (backward) |

---

## LSP Keymaps

> **Note:** These keymaps are only available when an LSP server is attached to the buffer.

| Key | Mode | Description |
|-----|------|-------------|
| `gd` | Normal | Go to definition |
| `gr` | Normal | Find references |
| `gI` | Normal | Go to implementation |
| `gy` | Normal | Go to type definition |
| `K` | Normal | Show hover documentation |
| `ga` | Normal | Code action |
| `grn` | Normal | Rename symbol |
| `gf` | Normal | Show diagnostics in floating window |
| `[d` | Normal | Jump to previous diagnostic |
| `]d` | Normal | Jump to next diagnostic |
| `gq` | Normal | Format buffer |

---

## Fuzzy Finder (Snacks Picker)

| Key | Mode | Description |
|-----|------|-------------|
| `<C-f>` | Normal | Find files (includes hidden files) |
| `<C-b>` | Normal | List open buffers |
| `<C-q>` | Normal | Search/grep in open buffers |
| `<Leader>g` | Normal | Search/grep in all files |
| `<Leader><Leader>` | Normal | Recent files |
| `<Leader>h` | Normal | Show notifications history |

---

## File Explorer (Oil.nvim)

| Key | Mode | Description |
|-----|------|-------------|
| `-` | Normal | Open parent directory in Oil |

### Within Oil
| Key | Description |
|-----|-------------|
| `q` | Close Oil |
| `-` | Go to parent directory |
| `_` | Open current working directory |
| `` ` `` | Change directory (cd) |
| `~` | Change directory for tab (tcd) |
| `g.` | Toggle hidden files |

---

## Terminal

| Key | Mode | Description |
|-----|------|-------------|
| `<C-x>` | Normal, Terminal | Toggle terminal |
| `<Esc>` | Terminal | Exit terminal mode to Normal mode |

---

## Completion (Blink.cmp)

| Key | Mode | Description |
|-----|------|-------------|
| `<C-space>` | Insert | Show/hide completion menu and documentation |
| `<C-e>` | Insert | Hide completion menu |
| `<CR>` | Insert | Accept completion |
| `<Tab>` | Insert | Select next item / snippet forward |
| `<S-Tab>` | Insert | Select previous item / snippet backward |

---

## User Commands

These commands can be executed with `:CommandName` in Normal mode.

| Command | Description |
|---------|-------------|
| `:LineNumbers` | Toggle relative line numbers |
| `:ChangeFiletype` | Change filetype of current buffer (interactive prompt) |
| `:CopyMessage` | Copy messages output to clipboard |
| `:New` | Create new empty buffer |
| `:Theme` | Toggle between dark (onedark) and light (onelight) theme |

---

## Autocommands

The following behaviors are automatically configured:

1. **Return to Last Editing Position**: Automatically jumps to last cursor position when reopening a file
2. **Filetype-specific Indentation**: Sets 2-space indentation for `lua`, `json`, `yaml`, `html`, `css`
3. **Quick Close Buffers**: Press `q` to close `help`, `qf`, `lspinfo`, and `checkhealth` buffers
4. **Remove Trailing Whitespace**: Automatically removes trailing whitespace on save
5. **Highlight Yanked Text**: Briefly highlights text after yanking

---

## Options

### Leader Keys
- **Leader**: `Space`
- **Local Leader**: `\`

### Display
- Line numbers: Enabled with relative numbers
- Cursor line: Highlighted
- Color columns: 80, 120
- Sign column: Always visible
- Mouse: Enabled
- Show mode: Disabled (shown in statusline)

### Indentation
- Tab width: 4 spaces
- Expand tabs: Yes
- Smart indent: Yes

### Search
- Case insensitive: Yes (unless uppercase letters are used)
- Highlight search: Yes
- Incremental search: Yes

### Splits
- New horizontal splits: Below current
- New vertical splits: Right of current

### Files
- Undo file: Enabled (persistent undo)
- Backup files: Disabled
- Swap files: Disabled

### Scrolling
- Scroll offset: 5 lines
- Side scroll offset: 8 columns
- Line wrap: Disabled

---

## Plugin Summary

### Core Plugins
- **lazy.nvim**: Plugin manager
- **nvim-treesitter**: Syntax highlighting and code parsing
- **nvim-lspconfig**: LSP configuration (with Mason for auto-install)
- **blink.cmp**: Completion engine
- **conform.nvim**: Code formatting (Python: black + isort, C++: clang_format)

### Editor Enhancements
- **oil.nvim**: File explorer as a buffer
- **nvim-surround**: Surround text with delimiters
- **nvim-autopairs**: Auto-close brackets and quotes
- **ts-comments.nvim**: Smart commenting with treesitter

### UI Plugins
- **snacks.nvim**: Fuzzy finder, terminal, notifications, dashboard
- **lualine.nvim**: Statusline
- **gitsigns.nvim**: Git integration signs
- **onedarkpro.nvim**: Color scheme (onedark/onelight)

### LSP Servers (via Mason)
- **pyright**: Python LSP
- **clangd**: C++ LSP

---

## Tips

1. **Multiple Cursors**: Use `cn` for simple replacements, `cq` for complex macros
2. **Fuzzy Finding**: `<C-f>` for files, `<Leader>g` for content search
3. **Quick Edits**: Use `\(`, `\[`, `\{` to wrap words quickly
4. **Buffer Navigation**: `<Tab>`/`<S-Tab>` to switch, `<C-b>` to see all buffers
5. **Format on Save**: Enabled automatically for Python and C++
6. **Terminal**: `<C-x>` toggles a floating terminal window
7. **Theme Toggle**: Use `:Theme` command to switch between dark/light modes
