fpath+=(/opt/homebrew/share/zsh/site-functions)

autoload -U promptinit; promptinit
prompt pure

export PNPM_HOME="$HOME/Library/pnpm"
path=("$PNPM_HOME" $path)

alias lg="lazygit"
alias v="nvim"
