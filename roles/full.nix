{ lib, ... }:
{
  imports = [
    ../apps/desktop.nix
    ../apps/terminals.nix
    ../apps/network-tools.nix
    ../apps/browser.nix
    ../apps/browser-extra.nix
    ../apps/multimedia-all.nix
    ../apps/utilities.nix
    ../apps/utilities-cli.nix
    ../apps/utilities-science.nix
    ../apps/maker.nix
    ../apps/security.nix
    ../apps/office.nix
    ../apps/communication.nix
    ../apps/torrent.nix
    ../apps/torrent-ports.nix
    ../apps/files.nix
    ../apps/backup.nix
    ../apps/syncthing.nix
    ../apps/dev-all.nix
    ../apps/virtualization.nix
    ../apps/network-servers.nix
    ../apps/docker.nix
    ../apps/games-all.nix
    ../apps/ai.nix
    ../apps/vnc.nix
  ];

  myConfig.gui.desktop = lib.mkDefault "plasma";
}
