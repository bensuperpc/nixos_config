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
    ../apps/utilities-advanced.nix
    ../apps/office.nix
    ../apps/dev-all.nix
    ../apps/virtualization.nix
    ../apps/network-servers.nix
  ];

  myConfig.gui.desktop = lib.mkDefault "plasma";
}
