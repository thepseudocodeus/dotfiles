# ~/.zshrc
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8

# Micromamba shell integration
if [ -f "/usr/local/bin/micromamba" ]; then
    eval "$(/usr/local/bin/micromamba shell hook -s zsh)"
    # Auto-activate 'dev' environment if it exists
    if micromamba env list | grep -q 'dev'; then
        micromamba activate dev
    fi
fi

# Enable starship prompt if available
if command -v starship &>/dev/null; then
    eval "$(starship init zsh)"
fi

# Aliases
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
alias gs='git status'
alias gd='git diff'
alias v='nvim'

# Homebrew path on macOS
if [ -d "/opt/homebrew/bin" ]; then
    export PATH="/opt/homebrew/bin:$PATH"
fi
