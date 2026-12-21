# ~/.zshrc: read by interactive zsh shells, after ~/.zprofile.
# Interactive setup only; the environment lives in ~/.zprofile.

# Aliases and helper functions.
if [ -f ~/.aliases ]; then
    . ~/.aliases
fi

# Prompt: current directory (~ for home), then a cyan "$".
PROMPT='%~ %F{cyan}$%f '

# History. zsh writes no history file unless SAVEHIST is set.
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt HIST_IGNORE_DUPS     # skip a command identical to the previous one
setopt HIST_IGNORE_SPACE    # skip commands typed with a leading space

# Tab completion.
autoload -Uz compinit && compinit
