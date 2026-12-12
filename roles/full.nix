{ lib, ... }:
{
  imports = [
    ../apps/desktop/base.nix
    ../apps/desktop/terminals.nix
    ../apps/network/tools.nix
    ../apps/internet/browser.nix
    ../apps/internet/browser-extra.nix
    ../apps/multimedia
    ../apps/utilities/base.nix
    ../apps/utilities/cli.nix
    ../apps/utilities/science.nix
    ../apps/maker.nix
    ../apps/security.nix
    ../apps/desktop/office.nix
    ../apps/internet/communication.nix
    ../apps/internet/torrent.nix
    ../apps/internet/torrent-ports.nix
    ../apps/utilities/files.nix
    ../apps/utilities/backup.nix
    ../apps/network/syncthing.nix
    ../apps/dev
    ../apps/virtualization/vm.nix
    ../apps/network/servers.nix
    ../apps/virtualization/docker.nix
    ../apps/games
    ../apps/ai.nix
    ../apps/network/vnc.nix
  ];

  myConfig.gui.desktop = lib.mkDefault "plasma";
}
