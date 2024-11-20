# $HOME/.zshrc     -     (but pyenv line was commented out (handled in $HOME/.zprofile))
export PATH="$HOME/.yarn/bin:$HOME/.config/yarn/global/node_modules/.bin:$PATH"

# eval "$(pyenv init -)"

source $ZDOTDIR/zshrc

test -e "${ZDOTDIR}/.iterm2_shell_integration.zsh" && source "${ZDOTDIR}/.iterm2_shell_integration.zsh" || true

# pnpm
export PNPM_HOME="/Users/super/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
