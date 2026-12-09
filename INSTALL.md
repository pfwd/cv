# Install
Build with `./run.sh make build`. It uses the repo's `shell.nix` when Nix is installed,
otherwise the tools installed below, and lists anything missing.

The PDF is built with `lualatex` in **Liberation Sans** (metric-compatible with Arial).
Missing glyphs (the emoji) fall back to the **Noto Color Emoji** font, so both fonts
must be installed alongside pandoc and TeX.

## macOS
```bash
brew install pandoc
brew install basictex
sudo tlmgr update --self
sudo tlmgr install lualatex-math
brew install --cask font-noto-color-emoji
brew install --cask font-liberation
brew install poppler # optional: pdfinfo, pdftoppm for checking the PDF
```

## Linux (NixOS)
Add the following to `environment.systemPackages` (or Home Manager `home.packages`):

```nix
pandoc
(texliveSmall.withPackages (ps: [ ps.lualatex-math ]))
noto-fonts-color-emoji
liberation_ttf
```

Or build without installing anything globally, using the repo's `shell.nix`:

```bash
./run.sh make build
```
