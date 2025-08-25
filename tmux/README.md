# Tmux Configuration

Powerful terminal multiplexer configuration optimized for development workflows with vim-style navigation and modern features.

## Features

### 🎮 Navigation & Controls
- **Vim-style pane navigation** - `Ctrl-Space` + hjkl to move between panes
- **Smart window switching** - Shift+Arrow or Alt+HL to switch windows
- **Mouse support** - Click to focus panes and resize
- **Prefix key** - `Ctrl-Space` (more ergonomic than Ctrl-B)

### 🏗 Development Features
- **Development layout** - `Ctrl-Space` + D for instant coding setup
- **Current directory awareness** - New panes/windows open in current path
- **Git integration** - `Ctrl-Space` + g to open lazygit
- **Session persistence** - Sessions survive reboots with tmux-resurrect

### 🎨 Visual & UX
- **Catppuccin theme** - Beautiful, modern color scheme
- **256-color support** - Full color support for modern terminals
- **Neovim integration** - Seamless navigation between vim and tmux panes
- **Status line** - Informative status with session and window info

## Installation

```bash
# Install configuration
stow tmux

# Install Tmux Plugin Manager (TPM)
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm

# Reload tmux configuration
tmux source-file ~/.tmux.conf

# Install plugins (inside tmux)
# Press: Ctrl-Space + I
```

## Key Bindings

### Prefix Key
- **Prefix:** `Ctrl-Space` (instead of default Ctrl-B)

### Essential Commands
```bash
Ctrl-Space + r    # Reload configuration
Ctrl-Space + ?    # Show all key bindings
Ctrl-Space + d    # Detach from session
```

### Pane Management
```bash
# Creating panes
Ctrl-Space + |    # Split horizontally
Ctrl-Space + -    # Split vertically
Ctrl-Space + "    # Split vertically (default)
Ctrl-Space + %    # Split horizontally (default)

# Navigation
Ctrl-Space + h/j/k/l    # Vim-style pane selection
Alt + Arrow keys        # Navigate without prefix
Ctrl-Space + o          # Next pane
Ctrl-Space + ;          # Last pane

# Resizing
Ctrl-Space + H/J/K/L    # Resize panes (repeatable)
Ctrl-Space + z          # Toggle pane zoom
```

### Window Management
```bash
# Creating and managing windows
Ctrl-Space + c    # New window (in current directory)
Ctrl-Space + ,    # Rename window
Ctrl-Space + &    # Kill window

# Navigation
Shift + Left/Right     # Previous/next window
Alt + H/L              # Previous/next window (vim-style)
Ctrl-Space + 0-9       # Select window by number
```

### Development Shortcuts
```bash
Ctrl-Space + D    # Development layout (main + split)
Ctrl-Space + g    # Open lazygit in new window
Ctrl-Space + y    # Toggle pane synchronization
```

### Session Management
```bash
Alt + s               # Choose session
Ctrl-Space + S        # Create new session
Ctrl-Space + $        # Rename session
```

### Copy Mode
```bash
Ctrl-Space + [        # Enter copy mode
Space                 # Start selection (in copy mode)
Enter                 # Copy selection
Ctrl-Space + ]        # Paste
```

## Plugins

### Included Plugins
- **tmux-sensible** - Sensible default settings
- **vim-tmux-navigator** - Seamless vim ↔ tmux navigation
- **tmux-yank** - Enhanced clipboard integration
- **tmux-resurrect** - Save and restore sessions
- **tmux-continuum** - Automatic session saving
- **catppuccin-tmux** - Beautiful theme

### Plugin Commands
```bash
Ctrl-Space + I        # Install plugins
Ctrl-Space + U        # Update plugins
Ctrl-Space + Alt-u    # Uninstall plugins not in config
```

## Session Persistence

### tmux-resurrect
- **Save session:** `Ctrl-Space + Ctrl-s`
- **Restore session:** `Ctrl-Space + Ctrl-r`
- Automatically saves Neovim sessions

### tmux-continuum
- Automatically saves every 15 minutes
- Restores sessions on tmux start
- Works seamlessly with tmux-resurrect

## Customization

### Color Scheme
The configuration uses Catppuccin Mocha theme. To change:
```bash
# In .tmux.conf, modify:
set -g @catppuccin_flavour 'latte'  # or macchiato, frappe
```

### Adding Custom Bindings
```bash
# Add to .tmux.conf
bind-key custom-key new-window -n 'name' 'command'
```

### Development Layouts
Create custom layout shortcuts:
```bash
# Add to .tmux.conf
bind M-6 select-layout your-custom-layout
```

## Troubleshooting

### Colors Not Working
```bash
# Check terminal support
echo $TERM
# Should show: screen-256color or tmux-256color

# Test colors
curl -s https://gist.githubusercontent.com/lifepillar/09a44b8cf0f9397465614e622979107f/raw/24-bit-color.sh | bash
```

### Plugin Issues
```bash
# Reinstall TPM
rm -rf ~/.tmux/plugins/tpm
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm

# Clear plugin cache
rm -rf ~/.tmux/plugins/*
# Then reinstall: Ctrl-Space + I
```

### Performance Issues
```bash
# Check tmux info
tmux info
# Look for high refresh rates or too many panes
```

## Integration Notes

### With Neovim
- Seamless navigation with `christoomey/vim-tmux-navigator`
- Shared clipboard functionality
- Session restoration includes Neovim sessions

### With Zsh
- Works perfectly with the included zsh configuration
- Shared history and completion
- Cursor shape changes in vi mode

### With SSH
- X11 forwarding support for GUI applications
- Agent forwarding for git operations
- Session persistence across disconnections
