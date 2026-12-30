# Framework Laptop 13 (Ryzen 7 7840U, Radeon 780M), full role

_: {
  imports = [
    ./hardware-configuration.nix
    ./disko.nix
    # ../../modules/usb-unlock.nix
    ../../roles/system/full.nix
    ../../users/bensuperpc
  ];

  home-manager.users.bensuperpc.imports = [
    ../../roles/home/workstation.nix
  ];

  myConfig = {
    drivers = {
      gpu.amd.enable = true;
      bluetooth.enable = true;
    };

    system = {
      ageRecipient = "age12rm8r397exuyhx2yl8mdux8mrr376zlnwdmqkkv3wj565wnrrdqqr9cyy5";
      tpm.enable = true;
      snapper.enable = true;
      impermanence.enable = true;

      deploy.authorizedKeys = [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOa8mBcHUUSKkmZH+aLZjGFMGzYXYEAILTys6WuEzVow"
      ];
    };
  };

  services.fprintd.enable = true;
  environment.persistence."/persist".directories = [ "/var/lib/fprint" ];

  # Don't touch that unless you know what you're doing!
  system.stateVersion = "26.11"; # Did you read the comment?
}
