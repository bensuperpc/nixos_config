{ pkgs, ... }:
{
  environment.systemPackages = [
    pkgs.mathgl
    pkgs.qgis
    pkgs.mathmod
  ];
}
