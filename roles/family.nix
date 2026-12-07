{ lib, ... }:
{
  imports = [
    ../apps/desktop.nix
    ../apps/browser.nix
    ../apps/multimedia-all.nix
    ../apps/utilities.nix
    ../apps/office.nix
    ../apps/communication.nix
    ../apps/torrent.nix
    ../apps/files.nix
    ../apps/backup.nix
  ];

  myConfig.gui.desktop = lib.mkDefault "plasma";
}
