fpath+=(/opt/homebrew/share/zsh/site-functions)

autoload -U promptinit; promptinit
prompt pure

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

alias lg="lazygit"
alias p="pnpm"
alias v="nvim"

# browse
export PATH="$HOME/.local/bin:$PATH"
