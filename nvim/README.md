# Neovim Configuration

Modern Neovim setup with LSP support, treesitter, and a carefully curated plugin ecosystem for productive development.

## Features

### 🧠 Intelligence & Navigation
- **LSP Integration** - Language servers for intelligent editing
- **Treesitter** - Advanced syntax highlighting and code understanding
- **Telescope** - Fuzzy finder for files, symbols, and project navigation
- **File Explorer** - nvim-tree with git integration
- **Jump Navigation** - Quick movement with flash.nvim

### ⚡ Editing & Productivity
- **Auto-completion** - Intelligent suggestions with nvim-cmp
- **Snippet support** - LuaSnip integration with common snippets
- **Multiple cursors** - Efficient multi-line editing
- **Surround operations** - Quick quote/bracket manipulation
- **Comment toggling** - Smart commenting with context awareness

### 🎨 Visual Experience
- **Modern UI** - Clean, minimal interface with helpful indicators
- **Git integration** - Gitsigns for diff indicators and blame
- **Status line** - Informative status with file info and git status
- **Syntax highlighting** - Rich, context-aware highlighting
- **Indent guides** - Visual indentation helpers

### 🔧 Development Tools
- **Terminal integration** - Built-in terminal with smart toggling
- **Git workflow** - Fugitive for advanced git operations
- **Tmux integration** - Seamless navigation between vim and tmux
- **Project management** - Session persistence and project switching

## Installation

```bash
# Install configuration
stow nvim

# Launch Neovim (plugins will auto-install)
nvim
```

**First Run:** Lazy.nvim will automatically install all plugins. This may take a few minutes.

## Key Bindings

### Leader Key
- **Leader:** `Space` (spacebar)

### File Operations
```bash
<leader>ff    # Find files
<leader>fg    # Live grep
<leader>fb    # Find buffers
<leader>fh    # Find help tags
<leader>fr    # Recent files

# File explorer
<leader>e     # Toggle file explorer
<leader>E     # Focus file explorer
```

### LSP & Code Intelligence
```bash
gd           # Go to definition
gr           # Go to references
gi           # Go to implementation
K            # Show hover documentation
<leader>ca   # Code actions
<leader>rn   # Rename symbol
<leader>f    # Format document
```

### Git Integration
```bash
<leader>gs   # Git status (fugitive)
<leader>gb   # Git blame
<leader>gd   # Git diff
<leader>gl   # Git log
<leader>gc   # Git commit
]c           # Next git hunk
[c           # Previous git hunk
<leader>hs   # Stage hunk
<leader>hr   # Reset hunk
```

### Window & Buffer Management
```bash
<Ctrl-h/j/k/l>   # Navigate splits (works with tmux)
<leader>bd       # Delete buffer
<leader>ba       # Delete all buffers
<leader>bk       # Keep only current buffer
<Tab>            # Next buffer
<Shift-Tab>      # Previous buffer
```

### Terminal
```bash
<leader>t    # Toggle terminal
<leader>T    # New terminal tab
<Esc><Esc>   # Exit terminal mode
```

### Search & Replace
```bash
/            # Search forward
?            # Search backward
n            # Next match
N            # Previous match
<leader>nh   # Clear search highlights
<leader>sr   # Search and replace
```

### Productivity
```bash
<leader>w    # Save file
<leader>q    # Quit
<leader>Q    # Force quit
<leader>x    # Save and quit
jk           # Exit insert mode (alternative to Esc)
```

## Plugin Ecosystem

### Core Plugins
- **lazy.nvim** - Modern plugin manager
- **mason.nvim** - LSP server management
- **nvim-lspconfig** - LSP configurations
- **nvim-treesitter** - Syntax highlighting and code understanding

### Navigation & Search
- **telescope.nvim** - Fuzzy finder and picker
- **nvim-tree.lua** - File explorer
- **flash.nvim** - Jump navigation
- **vim-tmux-navigator** - Tmux integration

### Editing
- **nvim-cmp** - Completion engine
- **LuaSnip** - Snippet engine
- **nvim-surround** - Surround operations
- **Comment.nvim** - Smart commenting
- **nvim-autopairs** - Auto-close brackets/quotes

### Git & Version Control
- **gitsigns.nvim** - Git decorations and hunks
- **fugitive.vim** - Comprehensive git integration
- **vim-rhubarb** - GitHub integration

### UI & Visual
- **lualine.nvim** - Status line
- **indent-blankline.nvim** - Indent guides
- **nvim-web-devicons** - File type icons
- **catppuccin** - Color scheme

## Language Support

### Configured LSP Servers
- **TypeScript/JavaScript** - tsserver
- **Python** - pyright/pylsp
- **Go** - gopls
- **Rust** - rust-analyzer
- **Lua** - lua-ls
- **JSON** - jsonls
- **YAML** - yamlls
- **Markdown** - marksman

### Adding New Languages
```lua
-- In lua/plugins/lsp.lua, add to ensure_installed:
require("mason").setup({
  ensure_installed = {
    "new-language-server",
  }
})
```

## Customization

### Adding Keymaps
```lua
-- In lua/config/keymaps.lua
vim.keymap.set('n', '<leader>custom', function()
  -- Your custom function
end, { desc = 'Custom function' })
```

### Plugin Configuration
```lua
-- In lua/plugins/custom.lua
return {
  'author/plugin-name',
  config = function()
    require('plugin-name').setup({
      -- Plugin configuration
    })
  end
}
```

### Color Scheme
```lua
-- In lua/plugins/ui.lua, modify colorscheme:
{
  "catppuccin/nvim",
  config = function()
    require("catppuccin").setup({
      flavour = "mocha", -- Change to latte, frappe, macchiato
    })
    vim.cmd.colorscheme("catppuccin")
  end
}
```

## Troubleshooting

### LSP Not Working
```bash
# Check Mason installations
:Mason

# Check LSP status
:LspInfo

# Restart LSP
:LspRestart
```

### Plugin Issues
```bash
# Update plugins
:Lazy update

# Clean unused plugins
:Lazy clean

# Check plugin status
:Lazy
```

### Performance Issues
```bash
# Profile startup time
nvim --startuptime startup.log

# Check treesitter status
:TSInstallInfo
```

## Requirements

### Essential
- **Neovim 0.9+** - Modern Neovim version
- **Git** - For plugin management
- **Node.js** - For some LSP servers

### Recommended
- **Ripgrep** - For telescope live grep
- **FZF** - Enhanced fuzzy finding
- **A Nerd Font** - For icons and symbols
- **Language servers** - Installed automatically by Mason

## Tips & Tricks

### Workflow Optimization
1. Use `<leader>ff` to quickly open files
2. Use `<leader>fg` to search across your project
3. Navigate with `gd` to jump to definitions
4. Use `<leader>ca` for code actions and refactoring
5. Toggle terminal with `<leader>t` for quick commands

### Git Workflow
1. Use `<leader>gs` to see git status
2. Stage hunks with `<leader>hs`
3. Navigate changes with `]c` and `[c`
4. Use `<leader>gb` to see git blame

### Project Management
1. Use `:cd ~/project` to change working directory
2. Telescope respects your working directory
3. File explorer shows git status indicators
4. Sessions are automatically saved and restored
