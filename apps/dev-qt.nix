{
  config,
  lib,
  pkgs,
  ...
}:
{
  environment.systemPackages = [
    pkgs.qtcreator
  ]
  ++ lib.optionals (config.myConfig.gui.desktop == "plasma") (
    with pkgs;
    [
      kdePackages.kdevelop
      kdePackages.umbrello
      kdePackages.massif-visualizer
      kdePackages.lokalize
      kdiff3
    ]
  );
}
