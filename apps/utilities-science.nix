{ pkgs, ... }:
{
  environment.systemPackages = [
    pkgs.geogebra
    pkgs.mathgl
    pkgs.qgis
    pkgs.mathmod
  ];
}
