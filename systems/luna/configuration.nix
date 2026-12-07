# Intel Skylake family PC (WIP).

_: {
  imports = [
    ../../roles/family.nix
    ../../users/bensuperpc/system.nix
  ];

  myConfig.drivers.gpu.intel = {
    enable = true;
    generation = "skylake";
  };

  # Don't touch that unless you know what you're doing!
  system.stateVersion = "26.05"; # Did you read the comment?
}
