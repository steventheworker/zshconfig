### Install
install dependencies:
```
mkdir -p ~/scripts
git clone https://github.com/steventheworker/scripts.git "$HOME/scripts"
```
install ~/.zshconfig
```
mkdir -p ~/.zshconfig
git clone https://github.com/steventheworker/zshconfig.git "$HOME/.zshconfig"

cat > "$HOME/.zprofile" <<'EOF'
  export ZDOTDIR=$HOME/.zshconfig
EOF
```

cleanup (`~/.zsh_history` becomes redundant)
```
mv .zsh_history ~/.zshconfig/.zsh_history
```

then apply with
`source ~/.zprofile` or open a new terminal.
