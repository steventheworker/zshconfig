# $HOME/.zshrc     -     (but pyenv line was commented out (handled in $HOME/.zprofile))
export PATH="$HOME/.yarn/bin:$HOME/.config/yarn/global/node_modules/.bin:$PATH"

# eval "$(pyenv init -)"

source $ZDOTDIR/zshrc

test -e "${ZDOTDIR}/.iterm2_shell_integration.zsh" && source "${ZDOTDIR}/.iterm2_shell_integration.zsh" || true

# pnpm
export PNPM_HOME="$HOME/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end

# Pi (pnpm-managed node runtime, when present on this host)
[ -d "$HOME/Library/pnpm/nodejs/22.21.1/bin" ] && export PATH="$HOME/Library/pnpm/nodejs/22.21.1/bin:$PATH"
