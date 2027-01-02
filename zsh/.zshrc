# enable powerlevel10k instant prompt
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
    source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

if [[ -d "$HOME/.local/bin"  ]]; then
    export PATH="$HOME/.local/bin:$PATH"
fi

# set up antidote (zsh plugin manager)
if [[ ! -d "$HOME/.antidote" ]]; then
    git clone --depth=1 https://github.com/mattmc3/antidote.git "$HOME/.antidote"
fi
source "$HOME/.antidote/antidote.zsh"

# configure and load zsh plugins
zstyle ':plugin:ez-compinit' 'compstyle' 'zshzoo'
antidote load

# for zsh-history-substring-search
bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down

# history
HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY
setopt HIST_REDUCE_BLANKS
setopt HIST_IGNORE_SPACE
setopt HIST_IGNORE_ALL_DUPS

# aliases
alias ls="ls --color=auto"
alias v="vim -N -u ~/.vimrc.dev"
alias ctx="tail -v -n +1"

