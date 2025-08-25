# PATH configuration for common development tools

# Homebrew (macOS)
if command -v brew &> /dev/null; then
    eval "$(brew shellenv)"
fi

# Python (adjust version as needed)
if [[ -d "/Library/Frameworks/Python.framework/Versions/3.11/bin" ]]; then
    export PATH="/Library/Frameworks/Python.framework/Versions/3.11/bin:$PATH"
fi

# Node.js global packages
if [[ -d "$HOME/.npm-global/bin" ]]; then
    export PATH="$HOME/.npm-global/bin:$PATH"
fi

# pipx (Python package installer)
if [[ -d "$HOME/.local/bin" ]]; then
    export PATH="$HOME/.local/bin:$PATH"
fi

# Visual Studio Code (macOS)
if [[ -d "/Applications/Visual Studio Code.app/Contents/Resources/app/bin" ]]; then
    export PATH="$PATH:/Applications/Visual Studio Code.app/Contents/Resources/app/bin"
fi

# JetBrains Toolbox (macOS)
if [[ -d "$HOME/Library/Application Support/JetBrains/Toolbox/scripts" ]]; then
    export PATH="$PATH:$HOME/Library/Application Support/JetBrains/Toolbox/scripts"
fi

# OrbStack (Docker alternative for macOS)
if [[ -f "$HOME/.orbstack/shell/init.zsh" ]]; then
    source "$HOME/.orbstack/shell/init.zsh" 2>/dev/null || :
fi
