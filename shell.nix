# Everything needed to build the CV and check the output:
#   nix-shell --run 'make build'
{ pkgs ? import <nixpkgs> { } }:

pkgs.mkShell {
  packages = with pkgs; [
    gnumake
    pandoc
    (texliveSmall.withPackages (ps: [ ps.lualatex-math ]))
    noto-fonts-color-emoji
    poppler-utils # pdfinfo, pdftoppm, pdftotext for checking the PDF
    curl # link checking
  ];
}
