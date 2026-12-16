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
  ++ lib.optionals config.services.desktopManager.plasma6.enable (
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
