{ pkgs, ... }:
{
  environment.systemPackages = [
    pkgs.pdfarranger
    pkgs.pdftk
    pkgs.qpdf
    pkgs.calibre
  ];
}
