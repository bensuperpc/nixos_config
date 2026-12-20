# Intel Skylake mini PC (Lenovo M710q), full role.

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
        generation = "skylake";
      };
      bluetooth.enable = true;
    };

    system = {
      ageRecipient = "age17ht0wefecdy2ef04e6gjr3zkakj8uzffx47q9dss2mnssurqn9pq02kjcf";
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
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFyA0hju3CFIBjcjtlcNpuTKN+owszgOS8HZ747PDVO6 bensuperpc@server-1-m710q"
      ];
    };
  };

  # Don't touch that unless you know what you're doing!
  system.stateVersion = "26.05"; # Did you read the comment?
}
