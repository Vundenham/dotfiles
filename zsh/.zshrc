# ~/.zshrc

typeset -U path
path=("$HOME/.local/bin" $path)

# History
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt share_history hist_ignore_all_dups hist_reduce_blanks

# Completion
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'

bindkey -e
setopt autocd

alias ls='ls --color=auto'
alias grep='grep --color=auto'

PROMPT='[%n@%m %1~]%# '

# Plugins (pacman: zsh-autosuggestions zsh-syntax-highlighting zsh-history-substring-search)
_p=/usr/share/zsh/plugins
[[ -r $_p/zsh-autosuggestions/zsh-autosuggestions.zsh ]] && source $_p/zsh-autosuggestions/zsh-autosuggestions.zsh
# syntax-highlighting must be sourced before history-substring-search
[[ -r $_p/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] && source $_p/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
if [[ -r $_p/zsh-history-substring-search/zsh-history-substring-search.zsh ]]; then
    source $_p/zsh-history-substring-search/zsh-history-substring-search.zsh
    bindkey '^[[A' history-substring-search-up
    bindkey '^[[B' history-substring-search-down
fi
unset _p
