# Zsh Configuration

Modern Zsh setup with Oh My Zsh, Starship prompt, and productivity enhancements.

## Features

### 🌟 Core Enhancements
- **Oh My Zsh** framework with curated plugins
- **Starship** prompt with git integration and customization
- **Vi mode** with `jk` escape sequence for vim users
- **Enhanced history** with sharing and intelligent search
- **Smart completion** with case-insensitive matching

### 🛠 Productivity Tools
- **Zoxide** - Smart directory navigation (`z command`)
- **Eza** - Modern ls replacement with icons and colors
- **FZF** - Fuzzy finder integration for files and history
- **Ripgrep** - Fast text search with preview
- **Git aliases** - Streamlined git workflow

### 🎨 Visual Enhancements
- **Starship prompt** - Beautiful, informative prompt
- **Syntax highlighting** - Color-coded command syntax
- **Auto-suggestions** - Fish-style command suggestions
- **Icons and colors** - Enhanced file listings and UI

## Installation

```bash
# Install configuration
stow zsh

# Required dependencies
sh -c "$(curl -fsSL https://raw.github.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
curl -sS https://starship.rs/install.sh | sh

# Optional but recommended tools
brew install zoxide eza bat ripgrep fzf
```

## Key Bindings

### Vi Mode
- `jk` - Exit insert mode (alternative to Esc)
- `v` - Edit command in $EDITOR (in normal mode)
- `Ctrl-F` - Accept autosuggestion

### FZF Integration
- `Ctrl-R` - Fuzzy search command history
- `Ctrl-T` - Fuzzy find files in current directory
- `Alt-C` - Fuzzy find and cd to directory

### Custom Functions
- `fff <pattern>` - Ripgrep search with fzf preview
- `gstash [message]` - Smart git stash with message
- `gapply [stash]` - Apply git stash
- `gtadopt <branch>` - Advanced git branch adoption

## Aliases

### Git Shortcuts
```bash
gs          # git status
gp          # git pull
gpsh        # git push
gd          # git diff
gc          # git commit -m
ga          # git add -A
gcv         # git commit -v
```

### File Operations
```bash
ls          # eza with icons and grouping
ll          # detailed listing
la          # all files including hidden
rm          # trash (safer delete)
```

## Customization

### Adding Aliases
Edit `.zshrc` and add your aliases in the aliases section:
```bash
# Custom aliases
alias myalias='my command'
```

### Oh My Zsh Plugins
Add plugins to the plugins array in `.zshrc`:
```bash
plugins=(
  git
  fzf
  your-plugin
)
```

### Starship Prompt
Create `~/.config/starship.toml` to customize the prompt:
```toml
[character]
success_symbol = "[➜](bold green)"
error_symbol = "[➜](bold red)"
```

## Platform-Specific Notes

### macOS
- Includes Homebrew path configuration
- OrbStack integration for Docker alternative
- JetBrains Toolbox support

### NixOS
- System-wide plugin loading from /nix/store
- Automatic detection of NixOS-installed packages
- Integration with NixOS package management

### Linux
- Fallback paths for non-NixOS distributions
- Standard Unix tool preferences
