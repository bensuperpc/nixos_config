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
    ../apps/maker.nix
    ../apps/security.nix
    ../apps/office.nix
    ../apps/dev-all.nix
    ../apps/virtualization.nix
    ../apps/network-servers.nix
  ];

  myConfig.gui.desktop = lib.mkDefault "plasma";
}
