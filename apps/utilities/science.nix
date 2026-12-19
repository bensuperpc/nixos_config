{ pkgs, ... }:
{
  environment.systemPackages = [
    pkgs.qgis
    pkgs.mathmod
  ];
}
