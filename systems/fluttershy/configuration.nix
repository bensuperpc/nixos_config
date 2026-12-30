# Microsoft Surface Go 3 (i3-10100Y, UHD 615), minimal desktop role

_: {
  imports = [
    ./hardware-configuration.nix
    ./disko.nix
    # ../../modules/usb-unlock.nix
    ../../roles/system/desktop-minimal.nix
    ../../users/bensuperpc
  ];

  home-manager.users.bensuperpc = {
    imports = [
      ../../roles/home/desktop.nix
    ];

    # Touch keyboard
    programs.plasma.configFile.kwinrc.Wayland.InputMethod =
      "/run/current-system/sw/share/applications/org.kde.plasma.keyboard.desktop";
  };

  myConfig = {
    drivers = {
      gpu.intel = {
        enable = true;
        generation = "skylake";
      };
      bluetooth.enable = true;
    };

    system = {
      ageRecipient = "age105skc2xqcfh45tyqxvtjpxaepzqsx9relwgj3df3gvjkdvdrtgcs6maaxk";
      tpm.enable = true;
      impermanence.enable = true;

      deploy.authorizedKeys = [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOa8mBcHUUSKkmZH+aLZjGFMGzYXYEAILTys6WuEzVow"
      ];
    };
  };

  # fix: https://github.com/linux-surface/linux-surface/issues/1059
  boot.kernelParams = [ "usbcore.quirks=045e:096f:g" ];

  # Screen rotation
  hardware.sensor.iio.enable = true;

  # Don't touch that unless you know what you're doing!
  system.stateVersion = "26.11"; # Did you read the comment?
}
