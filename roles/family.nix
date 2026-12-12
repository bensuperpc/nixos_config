{ lib, ... }:
{
  imports = [
    ../apps/desktop/base.nix
    ../apps/internet/browser.nix
    ../apps/multimedia
    ../apps/utilities/base.nix
    ../apps/desktop/office.nix
    ../apps/internet/communication.nix
    ../apps/internet/torrent.nix
    ../apps/utilities/files.nix
    ../apps/utilities/backup.nix
  ];

  myConfig.gui.desktop = lib.mkDefault "plasma";
}
