# ~/.zshrc
export ZSH=~/.oh-my-zsh

# disable oh-my-zsh themes for pure prompt
ZSH_THEME=""

source $ZSH/oh-my-zsh.sh

export ZPLUG_HOME=$(brew --prefix)/opt/zplug
source $ZPLUG_HOME/init.zsh

# Simple single-line prompt
# zplug "mafredri/zsh-async", from:github
# zplug "sindresorhus/pure", use:pure.zsh, from:github, as:theme

# Bonus plugins from the article
zplug "zsh-users/zsh-syntax-highlighting", as:plugin, defer:2
zplug "zsh-users/zsh-autosuggestions", as:plugin, defer:2

zplug load

# Install plugins if there are plugins that have not been installed
if ! zplug check --verbose; then
    printf "Install? [y/N]: "
    if read -q; then
        echo; zplug install
    fi
fi

# --- User config ---
export LANG=en_US.UTF-8
export EDITOR="nano"

# Elegant LS_COLORS - directories in soft cyan without bold
export LSCOLORS=Gxfxcxdxbxegedabagacad
export LS_COLORS='di=0;36:ln=0;35:so=0;32:pi=0;33:ex=0;31:bd=0;36:cd=0;33:su=0;41:sg=0;46:tw=0;42:ow=0;43'
export CLICOLOR=1

# Case-insensitive completion
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=*' 'l:|=* r:|=*'

# Auto-completion
autoload -Uz compinit
compinit

# History settings
HISTSIZE=10000
SAVEHIST=10000
HISTFILE=~/.zsh_history
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_FIND_NO_DUPS
setopt SHARE_HISTORY

# Autosuggestion settings
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=240'
ZSH_AUTOSUGGEST_STRATEGY=(history completion)

# --- Aliases ---
# Enhanced ls aliases
alias ll="ls -lah"
alias la="ls -A"
alias l="ls -CF"

# Git aliases
alias gs="git status"
alias ga="git add"
alias gc="git commit -m"
alias gp="git push"
alias gl="git pull"
alias gd="git diff"
alias gco="git checkout"
alias gb="git branch"
alias glog="git log --oneline --graph --decorate --all"

# Navigation
alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."
alias ~="cd ~"

# Productivity
alias c="clear"
alias h="history"
alias zshconfig="nano ~/.zshrc"
alias zshreload="source ~/.zshrc"

# Safe operations
alias rm="rm -i"
alias cp="cp -i"
alias mv="mv -i"

# Modern replacements (if installed)
command -v bat > /dev/null && alias cat="bat"

# Minimalistic single-line prompt (set at end to override oh-my-zsh)
autoload -Uz vcs_info
precmd() { vcs_info }
zstyle ':vcs_info:git:*' formats ' (%b)'
setopt PROMPT_SUBST
PROMPT='%F{cyan}%~%f%F{yellow}${vcs_info_msg_0_}%f %F{magenta}>%f '
