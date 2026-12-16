# AMD desktop, full role.

_: {
  imports = [
    ./hardware-configuration.nix
    ./disko.nix
    ../../roles/system/full.nix
    ../../users/bensuperpc
  ];

  home-manager.users.bensuperpc.imports = [
    ../../users/bensuperpc/home.nix
    ../../roles/home/workstation.nix
  ];

  myConfig = {
    drivers = {
      gpu.amd.enable = true;
      bluetooth.enable = true;
    };

    system = {
      tpm.enable = true;
      snapper.enable = true;
      impermanence.enable = true;
    };
  };

  # Don't touch that unless you know what you're doing!
  system.stateVersion = "26.05"; # Did you read the comment?
}
