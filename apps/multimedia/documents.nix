{ pkgs, ... }:
{
  environment.systemPackages = [
    pkgs.pdfarranger
    pkgs.qpdf
    pkgs.poppler-utils
    pkgs.img2pdf
    pkgs.typst
    pkgs.calibre
    pkgs.ocrmypdf
    pkgs.xournalpp
  ];
}
