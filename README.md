# dotfiles

Managed with [GNU Stow](https://www.gnu.org/software/stow/). Each top-level directory is a package that mirrors the layout of `~`.

| Package | Contents |
| --- | --- |
| `ghostty` | Ghostty config and kanagawa-dragon theme |
| `gh` | GitHub CLI config |
| `git` | `.gitconfig` and `.gitconfig-work` |
| `nvim` | Neovim config |
| `opencode` | opencode config, global `AGENTS.md`, agents, quota settings |
| `raycast` | Raycast script commands (`~/.config/raycast/scripts`) |
| `ssh` | SSH host config (personal and work GitHub keys) |
| `zsh` | `.zshrc` |

## Setup

```sh
brew install stow
git clone git@github.com:clakr/dotfiles.git ~/dotfiles
cd ~/dotfiles
stow ghostty gh git nvim opencode raycast ssh zsh
```
