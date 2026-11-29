# mac-dots

Portable macOS dotfiles managed by [Chezmoi](https://www.chezmoi.io/).

## Included configuration

- Zsh, Git, Starship, and shared Mise tools.
- Ghostty with Catppuccin Mocha.
- Tmux, Sesh, Workmux, and Yazi with data previews.
- Shared OMP plugins: Plannotator and Agent Simple English.

## Install

Install ChezMoi through the approved company process, then run:

```sh
chezmoi init 404ALegend/mac-dots
chezmoi apply
```

The repository contains no identities, accounts, SSH configuration, encrypted files, or personal service configuration.


## Optional Homebrew bundle

The public Brewfile contains shared desktop tools. Install only entries that company policy permits. Zsh adds the standard Apple Silicon Homebrew path when Homebrew exists.

Tinycast is the base launcher. Homebrew must trust its upstream tap before the first bundle install:

```sh
brew trust --tap abue-ammar/tinycast
XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}" brew bundle --global
```

## Commit messages

Every non-merge commit in this repository and `mac-dots-personal` needs a rationale body:

```sh
git commit -m "Add database command tools" \
  -m "Why: Local database work needs shared command-line clients."
```

The rationale preserves the decision, risk, or problem behind a change after its code no longer explains it.

## Personal overlay

On a personal Mac, initialize the private overlay after the public base:

```sh
chezmoi init \
  -S "$HOME/.local/share/chezmoi-personal" \
  -C "$HOME/.config/chezmoi/personal.toml" \
  --promptChoice "machineProfile=personal" \
  404ALegend/mac-dots-personal

chezmoi -S "$HOME/.local/share/chezmoi-personal" \
  -c "$HOME/.config/chezmoi/personal.toml" \
  apply
```

The private overlay supplies personal identities, encrypted files, and services. No work Mac needs it.
