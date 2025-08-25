# Modern Development Dotfiles

A curated collection of configuration files for a productive development environment, featuring Neovim, Tmux, Zsh, and NixOS. Designed for developers who want a powerful, reproducible setup across different systems.

## ✨ What's Included

### 🔧 Core Configurations
- **[Neovim](./nvim/)** - Modern Vim-based editor with LSP, treesitter, and plugins
- **[Tmux](./tmux/)** - Terminal multiplexer with vim-style navigation and development layouts
- **[Zsh](./zsh/)** - Shell configuration with Oh My Zsh, Starship prompt, and productivity plugins
- **[NixOS](./nixos/)** - Declarative system configuration for reproducible Linux environments

### 🚀 Key Features
- **Vim-centric workflow** - Consistent vim keybindings across all tools
- **Modern tooling** - Starship prompt, zoxide navigation, eza file listing, ripgrep searching
- **Plugin management** - Lazy.nvim for Neovim, TPM for Tmux, Oh My Zsh for shell
- **Cross-platform** - Works on macOS, Linux, and NixOS
- **Modular setup** - Use GNU Stow to install only what you need

## 🚀 Quick Start

### Prerequisites
```bash
# Install GNU Stow (package manager for dotfiles)
# macOS
brew install stow

# Ubuntu/Debian
sudo apt install stow

# Arch Linux
sudo pacman -S stow

# NixOS (included in system packages)
```

### Installation
```bash
# Clone the repository
git clone https://github.com/yourusername/dotfiles.git ~/dotfiles
cd ~/dotfiles

# Install all configurations
make install

# Or install specific configurations
stow zsh      # Shell configuration
stow tmux     # Terminal multiplexer
stow nvim     # Neovim editor
stow nixos    # NixOS system (requires sudo)
```

## 📖 Detailed Setup

### 🐚 Zsh Configuration
Modern shell setup with productivity enhancements:

```bash
stow zsh
```

**Features:**
- Oh My Zsh framework with curated plugins
- Starship prompt with git integration
- Zoxide for smart directory navigation (`z` command)
- Vi mode with `jk` to escape insert mode
- Enhanced history with search and sharing
- Eza for colorful file listings
- FZF integration for fuzzy searching

**Required dependencies:**
```bash
# Install Oh My Zsh
sh -c "$(curl -fsSL https://raw.github.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

# Install Starship prompt
curl -sS https://starship.rs/install.sh | sh

# Install modern CLI tools
brew install zoxide eza bat ripgrep fzf
```

### 📺 Tmux Configuration
Powerful terminal multiplexer optimized for development:

```bash
stow tmux
```

**Features:**
- Vim-style pane navigation (`Ctrl-Space` + hjkl)
- Development layouts and shortcuts
- Mouse support and clipboard integration
- Session persistence with tmux-resurrect
- Catppuccin theme for beautiful UI
- Git integration with lazygit shortcut

**Required setup:**
```bash
# Install Tmux Plugin Manager
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm

# After stowing config, install plugins:
# Press Ctrl-Space + I inside tmux
```

### 📝 Neovim Configuration
Modern Vim setup with LSP, treesitter, and essential plugins:

```bash
stow nvim
```

**Features:**
- LSP integration for intelligent code editing
- Treesitter for advanced syntax highlighting
- Telescope for fuzzy finding and project navigation
- File explorer with nvim-tree
- Git integration with fugitive and gitsigns
- Completion with nvim-cmp
- Tmux integration for seamless pane navigation

**Auto-installs:** Lazy.nvim will automatically install all plugins on first run.

### 🐧 NixOS System Configuration
Complete system setup for NixOS users:

```bash
# Copy to system location (requires sudo)
sudo stow -t /etc/nixos nixos

# Apply configuration
sudo nixos-rebuild switch
```

**Includes:**
- All development tools and CLI utilities
- Zsh with plugins configured system-wide
- Docker and development environment
- Network tools and system utilities

## 🔧 Customization

### Modifying Configurations
Each directory is self-contained and can be customized independently:

```bash
# Edit configurations
nvim ~/dotfiles/zsh/.zshrc     # Shell configuration
nvim ~/dotfiles/tmux/.tmux.conf # Tmux settings
nvim ~/dotfiles/nvim/init.lua   # Neovim configuration
```

### Adding New Configurations
```bash
# Create new configuration directory
mkdir ~/dotfiles/newconfig
echo "files and directories to stow" > ~/dotfiles/newconfig/.dotfile

# Stow the new configuration
stow newconfig
```

### Platform-Specific Customizations
The configurations include conditional logic for different platforms:
- macOS-specific paths and tools
- Linux-specific alternatives
- NixOS package management integration

## 🛠 Makefile Commands

```bash
make install        # Install all configurations
make install-zsh    # Install only zsh
make install-tmux   # Install only tmux
make install-nvim   # Install only neovim
make uninstall      # Remove all symlinks
make update         # Pull latest changes and restow
```

## 📋 Dependencies

### Core Tools
- **GNU Stow** - Symlink management
- **Git** - Version control
- **Zsh** - Shell

### Optional but Recommended
- **Starship** - Modern shell prompt
- **Zoxide** - Smart directory navigation
- **Eza** - Modern ls replacement
- **Ripgrep** - Fast text search
- **FZF** - Fuzzy finder
- **Bat** - Cat with syntax highlighting
- **Neovim** - Modern vim editor
- **Tmux** - Terminal multiplexer

## 🌟 Highlights

### Productivity Features
- **Smart navigation** - Jump to directories with `z`, fuzzy find files with `Ctrl-T`
- **Enhanced git workflow** - Git aliases, visual diffs, integrated status
- **Vim everywhere** - Consistent vim keybindings in shell, tmux, and editor
- **Session persistence** - Tmux sessions survive reboots
- **Intelligent completion** - Context-aware autocompletion across all tools

### Developer Experience
- **LSP integration** - Code intelligence in Neovim
- **Project navigation** - Telescope for quick file/symbol lookup
- **Terminal integration** - Seamless switching between editor and terminal
- **Git visualization** - Beautiful git history and diff viewing
- **Error highlighting** - Real-time syntax and error checking

## 🤝 Contributing

Found a bug or have a suggestion? Feel free to:
1. Open an issue
2. Fork the repository
3. Create a feature branch
4. Submit a pull request

## 📄 License

MIT License - feel free to use, modify, and share!

## 🙏 Acknowledgments

Built with inspiration from the dotfiles community and these amazing projects:
- [Oh My Zsh](https://ohmyz.sh/)
- [Starship](https://starship.rs/)
- [Neovim](https://neovim.io/)
- [Tmux](https://github.com/tmux/tmux)
- [GNU Stow](https://www.gnu.org/software/stow/)
- [NixOS](https://nixos.org/)

---

> 💡 **Tip:** Start with the zsh configuration if you're new to dotfiles - it provides the biggest productivity boost!
