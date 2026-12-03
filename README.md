# config-colors

Nix flake that extracts desktop color schemes from the images in [`wallpapers/`](./wallpapers) using `pywal16` and renders themed config templates.

![Nix Flake](https://img.shields.io/badge/Nix-Flake-5277C3?style=flat-square&logo=nixos&logoColor=white)
![pywal16](https://img.shields.io/badge/Colorscheme-pywal16-6C4DD6?style=flat-square)
[![License](https://img.shields.io/badge/license-GPL--3.0-blue?style=flat-square)](https://github.com/jukefr/config-colors/blob/master/LICENSE)
[![Ko-fi](https://img.shields.io/badge/Ko--fi-Support-FF5E5B?style=flat-square&logo=ko-fi&logoColor=white)](https://ko-fi.com/cmoswipe)

## Generated templates

Templates in [`templates/`](./templates) produce color files for:

- `colors-hyprland.conf` (Hyprland)
- `colors-hyprpanel.json` (HyprPanel)
- `colors-gtk.css` (GTK)
- `colors-qt5ct.conf` (Qt5ct)
- `colors-bat.tmTheme` (`bat`)
- `colors-discord.css` (Discord)
- `colors.nix` (Nix attribute set)

## Build

```bash
git clone https://github.com/jukefr/config-colors.git
cd config-colors
nix build
```

The flake exposes `packages.colorschemes` (`$out/share/colors/<name>/` and `$out/share/wallpapers/<name>/`) as well as parsed JSON palettes under `colors.<system>.<name>`.

## License

GPL-3.0-or-later. See [LICENSE](./LICENSE).
