# dotfiles

Arch Linux + Hyprland setup with a Nord theme.

## Required packages

### Font (needed by waybar, rofi, mako and hyprlock)

These configs use **JetBrainsMono Nerd Font**. Without it, icons show up as boxes
and text falls back to a different font.

```sh
sudo pacman -S ttf-jetbrains-mono-nerd ttf-nerd-fonts-symbols-mono
fc-cache -fv
```

### zsh

```sh
sudo pacman -S zsh zsh-autosuggestions zsh-syntax-highlighting zsh-completions starship
chsh -s /usr/bin/zsh
```

- `zsh-autosuggestions`, `zsh-syntax-highlighting`: sourced from `/usr/share/zsh/plugins` in `.zshrc`
- `zsh-completions`: extra tab completions, picked up automatically by `compinit`
- `starship`: the prompt. If it isn't installed, `.zshrc` falls back to a plain `[user@host dir]%` prompt

## Layout

| Folder | Goes to |
|---|---|
| `zsh/.zshrc`, `zsh/.zprofile` | `~/` |
| `btop/`, `fish/`, `hypr/`, `kitty/`, `mako/`, `rofi/`, `tmux/`, `vim/`, `waybar/`, `wallpapers/` | `~/.config/<name>/` |
