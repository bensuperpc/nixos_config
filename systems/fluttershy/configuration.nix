# Intel Skylake headless server.

_: {
  imports = [
    ./hardware-configuration.nix
    ./disko.nix
    ../../roles/server.nix
    ../../users/bensuperpc/system.nix
  ];

  myConfig = {
    drivers.gpu.intel = {
      enable = true;
      generation = "skylake";
    };

    system = {
      tpm.enable = true;
      impermanence.enable = true;
    };
  };

  # Don't touch that unless you know what you're doing!
  system.stateVersion = "26.05"; # Did you read the comment?
}
