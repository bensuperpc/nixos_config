{
  config,
  lib,
  ...
}:

let
  cfg = config.myConfig.system.firmware;
in
{
  options.myConfig.system.firmware.enable = lib.mkEnableOption "firmware management" // {
    default = true;
  };

  config = lib.mkIf cfg.enable {
    environment.persistence."/persist".directories = [ "/var/lib/fwupd" ];

    hardware.enableAllFirmware = true;

    services.fwupd.enable = true;
  };
}
