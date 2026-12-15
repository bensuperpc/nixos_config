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
  efiPackages = with pkgs; [
    sbctl
    efibootmgr
    efitools
    efivar
  ];
in
{
  boot = {
    loader = {
      efi.canTouchEfiVariables = lib.mkDefault true;
      systemd-boot = {
        enable = lib.mkDefault true;
        configurationLimit = 5;
        editor = false;
      };
    };
    initrd = {
      systemd = {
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
  environment.systemPackages = lib.optionals config.boot.loader.efi.canTouchEfiVariables efiPackages;

  assertions = [
    {
      assertion =
        config.boot.loader.systemd-boot.enable
        || config.boot.lanzaboote.enable
        || config.boot.loader.grub.enable
        || config.boot.loader.generic-extlinux-compatible.enable;
      message = "No bootloader enabled: enable systemd-boot (or Lanzaboote via myConfig.system.secureboot.enable, or extlinux without UEFI).";
    }
  ];
}
