# ---- HOMEBREW -------------------------------------------------------------- #

eval "$(/opt/homebrew/bin/brew shellenv)"

# ---- ENVIRONMENT VARIABLES ------------------------------------------------- #

export XDG_DATA_HOME="$HOME/.local/share"
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_STATE_HOME="$HOME/.local/state"
export XDG_CACHE_HOME="$HOME/.cache"

export DOTFILES="$HOME/.dotfiles/macos"

# ---- ZSH ------------------------------------------------------------------- #

autoload -Uz compinit
compinit -d "$XDG_CACHE_HOME"/zsh/zcompdump-"$ZSH_VERSION"
export HISTFILE="$XDG_STATE_HOME"/zsh/history

# ---- STARSHIP -------------------------------------------------------------- #

eval "$(starship init zsh)"

# ---- FNM ------------------------------------------------------------------- #

eval "$(fnm env --use-on-cd --shell zsh)"

# ---- ZOXIDE ---------------------------------------------------------------- #

eval "$(zoxide init zsh)"

# ---- DOCKER ---------------------------------------------------------------- #
fpath=(/Users/marcus/.docker/completions $fpath)
autoload -Uz compinit
(( ${+_comps[docker]} )) || compinit

# ---- ALIASES --------------------------------------------------------------- #

alias update="brew update && brew upgrade"
alias c="cd ~/Code/"
alias cd="z"
alias nano="micro"
alias cat="bat"
alias ls="eza --tree --level 1 --icons --ignore-glob=\"Icon*\""
alias tree="eza --tree --icons --ignore-glob=\"Icon*\""

# ---- SCRIPTS --------------------------------------------------------------- #

# Fancy greeting message
$DOTFILES/scripts/hello.sh
