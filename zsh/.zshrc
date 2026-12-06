fpath+=(/opt/homebrew/share/zsh/site-functions)

autoload -U promptinit; promptinit
prompt pure

export PNPM_HOME="$HOME/Library/pnpm"
path=("$PNPM_HOME" $path)

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

alias lg="lazygit"
alias v="nvim"
