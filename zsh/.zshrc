# ===== ZSH | KITTY | NOCTALIA =====

# History
HISTFILE="$HOME/.zsh_history"
HISTSIZE=100000
SAVEHIST=100000

setopt APPEND_HISTORY
setopt INC_APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_REDUCE_BLANKS

# Completion
autoload -Uz compinit
compinit

# Navigation
setopt AUTO_CD
setopt CORRECT

# History search
bindkey '^[[A' history-search-backward
bindkey '^[[B' history-search-forward

# Colors
autoload -Uz colors
colors

# Prompt
PROMPT='%F{yellow}┌─%f %F{green}%n@%m%f %F{cyan}%~%f
%F{yellow}└─%f %F{#ffb86c}❯%f '

# Aliases
alias ls='ls --color=auto'
alias ll='ls -lah'
alias grep='grep --color=auto'
alias c='clear'
alias update='sudo pacman -Syu'
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
eval "$(starship init zsh)"

export PATH=$PATH:/home/tap/.spicetify
[ -f /opt/ros/jazzy/setup.zsh ] && source /opt/ros/jazzy/setup.zsh
