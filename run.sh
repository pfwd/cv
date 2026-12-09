#!/usr/bin/env bash
# Runs a command with the CV build tools available:
#   - inside nix-shell (shell.nix) if Nix is installed
#   - otherwise with the tools installed natively (e.g. Homebrew on macOS, see INSTALL.md)
#
# Examples:
#   ./run.sh make build
#   ./run.sh pdfinfo output/peter_fisher_cv.pdf
#   ./run.sh make build-pdf SRC=output/tailored/acme.md NAME=tailored/acme
set -euo pipefail

cd "$(dirname "$0")"

if [ $# -eq 0 ]; then
  set -- make build
fi

if [ -z "${IN_NIX_SHELL:-}" ] && command -v nix-shell >/dev/null 2>&1; then
  exec nix-shell --run "$(printf '%q ' "$@")"
fi

# No Nix: check the native tools before running, so a missing one gives a clear message
missing=()
for tool in make pandoc lualatex; do
  command -v "$tool" >/dev/null 2>&1 || missing+=("command: $tool")
done
# Only needed for checking the output, so warn rather than stop
for tool in pdfinfo pdftoppm curl; do
  command -v "$tool" >/dev/null 2>&1 || echo "Warning: $tool not found (brew install poppler); needed only to check the PDF" >&2
done
if command -v kpsewhich >/dev/null 2>&1 && [ -z "$(kpsewhich lualatex-math.sty)" ]; then
  missing+=("TeX package: lualatex-math (sudo tlmgr install lualatex-math)")
fi
if command -v luaotfload-tool >/dev/null 2>&1; then
  for font in 'Liberation Sans' 'Noto Color Emoji'; do
    luaotfload-tool --find="$font" 2>&1 | grep -q "Cannot find" && missing+=("font: $font (brew install --cask font-liberation font-noto-color-emoji)")
  done
fi

if [ ${#missing[@]} -gt 0 ]; then
  echo "Missing build tools (install Nix, or see INSTALL.md for Homebrew):" >&2
  printf '  - %s\n' "${missing[@]}" >&2
  exit 1
fi

exec "$@"
