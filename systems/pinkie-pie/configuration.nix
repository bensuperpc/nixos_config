# Intel Skylake desktop (WIP).

_: {
  imports = [
    ../../roles/desktop.nix
    ../../apps/maker.nix
    ../../apps/security.nix
    ../../apps/dev-all.nix
    ../../apps/games-all.nix
    ../../apps/docker.nix
    ../../apps/browser-extra.nix
    ../../apps/communication.nix
    ../../apps/torrent.nix
    ../../apps/torrent-ports.nix
    ../../apps/files.nix
    ../../apps/backup.nix
    ../../apps/syncthing.nix
    ../../users/bensuperpc/system.nix
  ];

  myConfig.drivers.gpu.intel = {
    enable = true;
    generation = "skylake";
  };

  # Don't touch that unless you know what you're doing!
  system.stateVersion = "26.05"; # Did you read the comment?
}
