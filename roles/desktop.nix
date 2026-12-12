{ lib, ... }:
{
  imports = [
    ../apps/desktop/base.nix
    ../apps/desktop/terminals.nix
    ../apps/network/tools.nix
    ../apps/internet/browser.nix
    ../apps/multimedia
    ../apps/utilities/base.nix
    ../apps/utilities/cli.nix
    ../apps/utilities/science.nix
    ../apps/desktop/office.nix
  ];

  myConfig.gui.desktop = lib.mkDefault "plasma";
}
