# Intel Skylake desktop (WIP).

_: {
  imports = [
    ../../roles/system/desktop.nix
    ../../apps/maker.nix
    ../../apps/security/audit.nix
    ../../apps/dev
    ../../apps/games
    ../../apps/virtualization/docker.nix
    ../../apps/internet/browser-extra.nix
    ../../apps/internet/communication.nix
    ../../apps/internet/torrent.nix
    ../../apps/internet/torrent-ports.nix
    ../../apps/utilities/files.nix
    ../../apps/utilities/backup.nix
    ../../apps/network/syncthing.nix
    ../../users/bensuperpc
  ];

  home-manager.users.bensuperpc.imports = [
    ../../users/bensuperpc/home.nix
    ../../roles/home/workstation.nix
  ];

  myConfig.drivers.gpu.intel = {
    enable = true;
    generation = "skylake";
  };

  # Don't touch that unless you know what you're doing!
  system.stateVersion = "26.11"; # Did you read the comment?
}
