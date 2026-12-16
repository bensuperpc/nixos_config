# Intel Skylake family PC (WIP).

_: {
  imports = [
    ../../roles/system/family.nix
    ../../users/bensuperpc
    ../../users/daisy
  ];

  home-manager.users.bensuperpc.imports = [
    ../../users/bensuperpc/home.nix
    ../../roles/home/desktop.nix
  ];

  myConfig.drivers.gpu.intel = {
    enable = true;
    generation = "skylake";
  };

  # Don't touch that unless you know what you're doing!
  system.stateVersion = "26.05"; # Did you read the comment?
}
