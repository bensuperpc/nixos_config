# More info: https://wiki.nixos.org/wiki/Bluetooth
{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.myConfig.drivers.bluetooth;
in
{
  options.myConfig.drivers.bluetooth.enable = lib.mkEnableOption "Bluetooth stack and tools";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ pkgs.bluez-tools ];

    environment.persistence."/persist".directories = [
      "/var/lib/bluetooth"
      "/var/lib/systemd/rfkill"
    ];

    hardware.bluetooth = {
      enable = true;
      powerOnBoot = true;
      settings = {
        General = {
          Experimental = true;
          FastConnectable = true;
        };
      };
    };
  };
}
