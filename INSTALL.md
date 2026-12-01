# Install
The PDF is built with `lualatex`. Missing glyphs (the emoji) fall back to the
**Noto Color Emoji** font, so it must be installed alongside pandoc and TeX.

## macOS
```bash
brew install pandoc
brew install basictex
sudo tlmgr update --self
sudo tlmgr install lualatex-math
brew install --cask font-noto-color-emoji
```

## Linux (NixOS)
Add the following to `environment.systemPackages` (or Home Manager `home.packages`):

```nix
pandoc
(texliveSmall.withPackages (ps: [ ps.lualatex-math ]))
noto-fonts-color-emoji
```

Or build without installing anything globally, using the repo's `shell.nix`:

```bash
nix-shell --run 'make build'
```
