# ~/.zprofile: read by zsh login shells (on macOS, every new Terminal
# window), before ~/.zshrc. Environment only: exports and PATH.

# Keep PATH free of duplicates. zsh ties the array $path to the string $PATH,
# so marking both unique (-U) drops repeats from either.
typeset -U path PATH

# Homebrew. On Apple Silicon it lives in /opt/homebrew, which macOS does not
# put on PATH; `brew shellenv` adds it (and its man pages).
if [ -x /opt/homebrew/bin/brew ]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# Terminal
export CLICOLOR=1 # For `ls` colorized output.
export LSCOLORS=gxfxcxdxbxegedabagacad

# User-installed tools (pip --user, pipx)
export PATH="$HOME/.local/bin:$PATH"
