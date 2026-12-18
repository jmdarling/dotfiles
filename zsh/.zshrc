# Enable tooling.

## mise
if command -v mise &> /dev/null; then
    eval "$(mise activate zsh)"
elif [[ -x "$HOME/.local/bin/mise" ]]; then
    eval "$("$HOME/.local/bin/mise" activate zsh)"
fi

## FZF
if command -v fzf &> /dev/null; then
    if [[ $FZF_DEFAULT_OPTS != *--color* ]]; then
        export FZF_DEFAULT_OPTS="--color=16${FZF_DEFAULT_OPTS:+ $FZF_DEFAULT_OPTS}"
    fi
    source <(fzf --zsh)
fi

## Atuin
if command -v atuin &> /dev/null; then
    eval "$(atuin init zsh)"
fi

## Starship
if command -v starship &> /dev/null; then
    eval "$(starship init zsh)"
fi

## Zoxide
if command -v zoxide &> /dev/null; then
    eval "$(zoxide init zsh)"
fi

# ZSH "plugins"

## Enable ZSH completion
autoload -Uz compinit
compinit

## Enable fuzzy matching
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=**'

## Enable partial-word completion
setopt complete_in_word
