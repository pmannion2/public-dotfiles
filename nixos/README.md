# NixOS System Configuration

Declarative system configuration for NixOS that provides a complete development environment with all the tools and configurations included in this dotfiles repository.

## Features

### 🐧 System Configuration
- **Declarative setup** - Entire system defined in configuration.nix
- **Reproducible builds** - Same config produces identical systems
- **Atomic upgrades** - Safe system updates with rollback capability
- **Package management** - All development tools included

### 🛠 Development Environment
- **Zsh with plugins** - Oh My Zsh, Starship, and productivity plugins
- **Modern CLI tools** - ripgrep, eza, bat, fzf, zoxide, and more
- **Development tools** - git, gh, docker, direnv
- **Network utilities** - Complete networking toolkit

### 🔧 System Features
- **Docker support** - Containerization ready
- **SSH server** - Remote access enabled
- **Nix flakes** - Modern Nix features enabled
- **Dynamic linking** - Support for non-Nix binaries

## Installation

### Prerequisites
- Fresh NixOS installation
- Sudo access
- Internet connection

### Setup
```bash
# 1. Clone dotfiles repository
git clone https://github.com/yourusername/dotfiles.git ~/dotfiles
cd ~/dotfiles

# 2. Backup existing configuration
sudo cp /etc/nixos/configuration.nix /etc/nixos/configuration.nix.backup

# 3. Install configuration
sudo stow -t /etc/nixos nixos

# 4. Generate hardware configuration (if needed)
sudo nixos-generate-config --root /mnt  # During installation
# OR copy from existing system:
sudo cp /etc/nixos/hardware-configuration.nix.backup /etc/nixos/

# 5. Apply configuration
sudo nixos-rebuild switch
```

### First Boot Setup
```bash
# 1. Set user password
sudo passwd user  # Replace 'user' with your username

# 2. Install Oh My Zsh (as user)
sh -c "$(curl -fsSL https://raw.github.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

# 3. Install other dotfiles
cd ~/dotfiles
stow zsh tmux nvim
```

## Customization

### Before First Use
Edit `configuration.nix` to customize:

```nix
# Change these values:
networking.hostName = "your-hostname";
time.timeZone = "Your/Timezone";

# Replace 'user' with your actual username:
users.users.your-username = {
  isNormalUser = true;
  extraGroups = [ "wheel" "docker" ];
  shell = pkgs.zsh;
};

nix.settings.trusted-users = [ "root" "your-username" ];
```

### Adding Packages
```nix
# Add to environment.systemPackages:
environment.systemPackages = with pkgs; [
  # ... existing packages ...
  your-new-package
];
```

### Hardware Configuration
Create or copy your hardware-configuration.nix:
```bash
# Generate new (during installation)
sudo nixos-generate-config

# Or copy from existing system
sudo cp /etc/nixos/hardware-configuration.nix .
```

## Included Packages

### Development Tools
- **git, gh** - Version control and GitHub CLI
- **docker** - Containerization platform
- **direnv, nix-direnv** - Environment management
- **just** - Command runner

### Shell & Terminal
- **zsh** - Modern shell with Oh My Zsh
- **starship** - Beautiful, fast prompt
- **zoxide** - Smart directory jumper
- **tmux** - Terminal multiplexer

### CLI Utilities
- **ripgrep, fd** - Fast search tools
- **eza, bat** - Modern ls and cat replacements
- **fzf** - Fuzzy finder
- **tree** - Directory visualization
- **htop, btop** - System monitoring

### Network Tools
- **curl, wget** - HTTP clients
- **nmap, socat** - Network analysis
- **dnsutils, whois** - DNS and domain tools
- **mtr, traceroute** - Network diagnostics

### File & Archive Tools
- **zip, unzip, p7zip** - Archive management
- **xz, zstd** - Compression tools
- **rsync** - File synchronization
- **ncdu, duf, dust** - Disk usage analyzers

### Nix Tools
- **stow** - Dotfiles management
- **nix-output-monitor** - Better build output
- **nix-tree** - Dependency visualization
- **nixpkgs-fmt, nil** - Nix formatting and LSP

## System Services

### Enabled Services
- **SSH server** - Remote access
- **NetworkManager** - Network management
- **Docker daemon** - Container runtime

### User Configuration
- **Wheel group** - Sudo access
- **Docker group** - Container management
- **Zsh shell** - Default shell

## Usage Examples

### Package Management
```bash
# Install new package temporarily
nix-shell -p package-name

# Add package permanently (edit configuration.nix, then):
sudo nixos-rebuild switch

# Search for packages
nix search nixpkgs package-name
```

### System Updates
```bash
# Update system
sudo nixos-rebuild switch --upgrade

# Update specific channel
sudo nix-channel --update

# Rollback to previous generation
sudo nixos-rebuild switch --rollback
```

### Docker Usage
```bash
# Docker is enabled and ready to use
docker run hello-world

# Add your user to docker group (already done in config)
# newgrp docker  # If needed
```

## Troubleshooting

### Build Failures
```bash
# Check syntax
nixos-rebuild dry-build

# Build without switching
sudo nixos-rebuild build

# View build log
journalctl -u nixos-rebuild
```

### Package Issues
```bash
# Clear Nix store cache
sudo nix-collect-garbage -d

# Repair Nix store
sudo nix-store --verify --check-contents --repair
```

### Hardware Detection
```bash
# Regenerate hardware config
sudo nixos-generate-config

# Compare with current
diff /etc/nixos/hardware-configuration.nix /etc/nixos/hardware-configuration.nix.new
```

## Advanced Configuration

### Flakes Support
The configuration enables flakes. To convert to a flake:

```bash
# Create flake.nix
nix flake init

# Edit flake.nix to use this configuration
# Then rebuild with:
sudo nixos-rebuild switch --flake .
```

### Custom Services
Add custom services to configuration.nix:

```nix
systemd.services.my-service = {
  enable = true;
  description = "My custom service";
  serviceConfig = {
    ExecStart = "/path/to/binary";
    Restart = "always";
  };
  wantedBy = [ "multi-user.target" ];
};
```

### Development Shells
Use with direnv for project-specific environments:

```bash
# In project directory, create shell.nix:
echo 'with import <nixpkgs> {}; mkShell { buildInputs = [ nodejs python3 ]; }' > shell.nix

# Create .envrc
echo 'use nix' > .envrc
direnv allow
```

## Migration Notes

### From Other Distributions
1. Export your package list from current system
2. Find NixOS equivalents using `nix search`
3. Add packages to `environment.systemPackages`
4. Import dotfiles and user configurations

### User Data
- `/home` directory is preserved during NixOS rebuilds
- User configurations in `~/.config` are maintained
- SSH keys and personal data remain untouched

### Rollback Strategy
```bash
# List available generations
sudo nix-env --list-generations --profile /nix/var/nix/profiles/system

# Rollback to specific generation
sudo /nix/var/nix/profiles/system-42-link/bin/switch-to-configuration switch
```

---

> 💡 **Pro Tip:** Use `nixos-option` to explore configuration options and `nixos-rebuild build` to test changes before applying!

# NixOS Configuration

This directory contains NixOS system configuration files for reproducible system setup.

## Files

- `configuration.nix` - Main NixOS system configuration
- `hardware-configuration.nix` - Hardware-specific configuration (auto-generated)

## Usage

### Initial Setup
```bash
# Copy configuration to NixOS system
sudo cp configuration.nix /etc/nixos/
sudo cp hardware-configuration.nix /etc/nixos/

# Apply configuration
sudo nixos-rebuild switch
```

### Using with Stow
```bash
# From your dotfiles directory
stow -t /etc/nixos nixos
```

### What's Included

This configuration includes:
- **Shell Setup**: zsh with oh-my-zsh, starship prompt, zoxide
- **ZSH Plugins**: autosuggestions, syntax highlighting, fzf integration
- **Development Tools**: git, docker, direnv, gh CLI
- **System Tools**: stow, ripgrep, fzf, bat, eza, htop, btop
- **Network Tools**: curl, wget, nmap, socat, dnsutils
- **File Tools**: zip, unzip, p7zip, xz, rsync, tree

### Customization

Edit `configuration.nix` to add or remove packages and services as needed.
After changes, rebuild with:
```bash
sudo nixos-rebuild switch
```
