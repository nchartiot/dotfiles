# dotfiles

Personal dotfiles managed with [chezmoi](https://www.chezmoi.io/).

## Restore

```bash
chezmoi init --apply https://source.tanstack.com/@nchartiot/dotfiles.git
```

On first init chezmoi asks which machine this is (`desktop` or `laptop`).
It is stored in `~/.config/chezmoi/chezmoi.toml` and selects:

- `~/.config/hypr/hyprland/hosts/<machine>.lua` (monitor, scaling, gaming / lid & brightness)
- machine-specific bits of `~/.config/noctalia/config.toml`
