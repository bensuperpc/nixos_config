{ lib, ... }:
{
  imports = [
    ../apps/desktop.nix
    ../apps/terminals.nix
    ../apps/network-tools.nix
    ../apps/browser.nix
    ../apps/multimedia-all.nix
    ../apps/utilities.nix
    ../apps/utilities-cli.nix
    ../apps/utilities-science.nix
    ../apps/office.nix
  ];

  myConfig.gui.desktop = lib.mkDefault "plasma";
}
