# Lenovo 12E3004FGE (i5-13400T, UHD 730), full role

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
      gpu.intel = {
        enable = true;
        generation = "xe";
      };
      bluetooth.enable = true;
    };

    system = {
      ageRecipient = "age1w5h3c970j7zvczjnpjze6ucdzefj9kaxvkk0qc3u864s4y257ghqrk6z77";
      tpm.enable = true;
      snapper.enable = true;
      impermanence.enable = true;

      deploy.authorizedKeys = [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOa8mBcHUUSKkmZH+aLZjGFMGzYXYEAILTys6WuEzVow"
      ];
    };

    microvm = {
      vms.dockerTest = true;
      authorizedKeys = [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOa8mBcHUUSKkmZH+aLZjGFMGzYXYEAILTys6WuEzVow"
      ];
    };
  };

  # Don't touch that unless you know what you're doing!
  system.stateVersion = "26.11"; # Did you read the comment?
}
