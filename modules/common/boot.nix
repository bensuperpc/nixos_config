{
  config,
  lib,
  pkgs,
  ...
}:

let
  bootKernelParams = [
    "quiet"
    "splash"
  ];
  bootPackages = with pkgs; [
    sbctl
    efibootmgr
    efitools
    efivar
  ];
in
{
  boot = {
    loader = {
      efi.canTouchEfiVariables = true;
      systemd-boot = {
        enable = true;
        configurationLimit = 5;
        editor = false;
      };
    };
    initrd = {
      systemd = {
        # Disable for security reasons
        emergencyAccess = false;
      };
    };

    tmp = {
      useZram = true;
      zramSettings.zram-size = "ram * 0.20";
    };

    plymouth.enable = lib.mkDefault (config.myConfig.gui.desktop != "none");

    kernelParams = bootKernelParams;
  };
  environment.systemPackages = bootPackages;

  assertions = [
    {
      assertion =
        config.boot.loader.systemd-boot.enable
        || config.boot.lanzaboote.enable
        || config.boot.loader.grub.enable;
      message = "No bootloader enabled: enable systemd-boot (or Lanzaboote via myConfig.system.secureboot.enable).";
    }
  ];
}
