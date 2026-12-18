# DOTFILES
Dotfiles for NERV-HQ workstations.

## Manages:
- [ghostty terminal emulator](https://ghostty.org/)
- [starship terminal prompt](https://starship.rs/)
- [zsh shell](https://www.zsh.org/)

## Colors

Ghostty follows the system appearance with Catppuccin Latte in light mode and
Mocha in dark mode. Starship and fzf use the terminal’s ANSI colors, so they
follow the active palette. Other terminals need the same themes for a match.

## Roll out with GNU Stow

From Zsh, preview the links Stow will create in your home directory:

```zsh
cd ~/.dotfiles
stow -n *(/)
```

To apply the rollout from the same directory, run:

```zsh
stow *(/)
```

Zsh expands `*(/)` to every non-hidden directory in the repo root, so each such directory should be a Stow package.
