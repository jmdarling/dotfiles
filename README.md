# DOTFILES
Dotfiles for NERV-HQ workstations.

## Manages:
- [ghostty terminal emulator](https://ghostty.org/)
- [Neovim text editor](https://neovim.io/)
- [starship terminal prompt](https://starship.rs/)
- [zsh shell](https://www.zsh.org/)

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
