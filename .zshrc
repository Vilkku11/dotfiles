HISTFILE=~/.histfile
HISTSIZE=1000
SAVEHIST=1000

setopt NO_BEEP

alias ls='ls --color=always'
export LS_COLORS="$(vivid generate molokai)"

eval "$(starship init zsh)"

export GDRUST_GODOT_BIN=$(which godot)

source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
