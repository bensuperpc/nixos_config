{ lib, ... }:
{
  services = {
    # Enable udisks2 for automounting and managing disks.
    udisks2.enable = true;
    gvfs.enable = true;
    hardware.bolt.enable = lib.mkDefault true;
  };

  programs = {
    gnupg.agent = {
      enable = lib.mkDefault true;
      enableSSHSupport = lib.mkDefault true;
    };

    appimage = {
      enable = lib.mkDefault true;
      binfmt = lib.mkDefault true;
    };
  };

  environment = {
    persistence."/persist".directories = [ "/var/lib/boltd" ];

    sessionVariables = {
      # Enable Wayland for Electron apps (e.g. Discord, chromium-based browsers, etc.)
      NIXOS_OZONE_WL = "1";
    };
  };
}
