# Everything needed to build the CV and check the output:
#   ./run.sh make build   (uses this file when Nix is installed)
{ pkgs ? import <nixpkgs> { } }:

pkgs.mkShell {
  packages = with pkgs; [
    gnumake
    pandoc
    (texliveSmall.withPackages (ps: [ ps.lualatex-math ]))
    noto-fonts-color-emoji
    liberation_ttf # Liberation Sans: metric-compatible with Arial
    poppler-utils # pdfinfo, pdftoppm, pdftotext for checking the PDF
    curl # link checking
  ];
}
