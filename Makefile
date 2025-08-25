.PHONY: help install install-zsh install-tmux install-nvim install-nixos uninstall update clean

# Default target
help:
	@echo "Available commands:"
	@echo "  make install        Install all configurations"
	@echo "  make install-zsh    Install only zsh configuration"
	@echo "  make install-tmux   Install only tmux configuration"
	@echo "  make install-nvim   Install only neovim configuration"
	@echo "  make install-nixos  Install only nixos configuration (requires sudo)"
	@echo "  make uninstall      Remove all symlinks"
	@echo "  make update         Pull latest changes and restow"
	@echo "  make clean          Remove broken symlinks"

# Install all configurations
install: install-zsh install-tmux install-nvim
	@echo "✅ All configurations installed!"
	@echo "📝 Note: NixOS configuration requires manual installation with 'make install-nixos'"

# Install individual configurations
install-zsh:
	@echo "🐚 Installing zsh configuration..."
	stow zsh
	@echo "✅ Zsh configuration installed!"

install-tmux:
	@echo "📺 Installing tmux configuration..."
	stow tmux
	@echo "✅ Tmux configuration installed!"
	@echo "💡 Don't forget to install TPM plugins: Ctrl-Space + I"

install-nvim:
	@echo "📝 Installing neovim configuration..."
	stow nvim
	@echo "✅ Neovim configuration installed!"
	@echo "💡 Plugins will auto-install on first run"

install-nixos:
	@echo "🐧 Installing NixOS system configuration..."
	@if [ "$(shell id -u)" = "0" ]; then \
		stow -t /etc/nixos nixos; \
		echo "✅ NixOS configuration installed!"; \
		echo "💡 Run 'nixos-rebuild switch' to apply changes"; \
	else \
		echo "❌ NixOS installation requires sudo privileges"; \
		echo "💡 Run: sudo make install-nixos"; \
		exit 1; \
	fi

# Remove all symlinks
uninstall:
	@echo "🗑️  Removing all dotfile symlinks..."
	-stow -D zsh tmux nvim 2>/dev/null || true
	@echo "✅ Symlinks removed!"

# Pull latest changes and restow
update:
	@echo "🔄 Updating dotfiles..."
	git pull
	stow -R zsh tmux nvim
	@echo "✅ Dotfiles updated and restowed!"

# Clean broken symlinks
clean:
	@echo "🧹 Cleaning broken symlinks..."
	find ~ -maxdepth 1 -type l ! -exec test -e {} \; -delete 2>/dev/null || true
	@echo "✅ Broken symlinks cleaned!"
