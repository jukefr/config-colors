# config-colors

**Nix flake that builds wallpaper-based color schemes with `pywal16` and custom templates.**

![Nix Flake](https://img.shields.io/badge/Nix-Flake-5277C3?style=flat-square&logo=nixos&logoColor=white)
![pywal16](https://img.shields.io/badge/Colorscheme-pywal16-6C4DD6?style=flat-square)
[![License](https://img.shields.io/badge/license-GPL--3.0-blue?style=flat-square)](https://github.com/jukefr/config-colors/blob/master/LICENSE)
[![Ko-fi](https://img.shields.io/badge/Ko--fi-Support-FF5E5B?style=flat-square&logo=ko-fi&logoColor=white)](https://ko-fi.com/cmoswipe)

Reads every image in [`wallpapers/`](./wallpapers), runs `pywal16` against the files in [`templates/`](./templates), and exposes the generated themes under `packages.colorschemes` and `colors`.

## Build

```bash
nix build
```
