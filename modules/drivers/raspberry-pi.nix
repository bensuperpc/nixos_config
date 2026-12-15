{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.myConfig.drivers.raspberryPi;
in
{
  options.myConfig.drivers.raspberryPi.enable =
    lib.mkEnableOption "Raspberry Pi boot (extlinux), Wi-Fi firmware only, no UEFI or SMART services";

  config = lib.mkIf cfg.enable {
    boot.loader = {
      systemd-boot.enable = false;
      efi.canTouchEfiVariables = false;
      grub.enable = false;
      generic-extlinux-compatible.enable = true;
    };

    hardware = {
      enableAllFirmware = false;
      enableRedistributableFirmware = lib.mkForce false;
      firmware = [ pkgs.raspberrypiWirelessFirmware ];
    };

    services = {
      fwupd.enable = false;
      smartd.enable = false;
    };

    services.journald.settings.Journal.Storage = lib.mkForce "volatile";
  };
}
