{ lib, ... }:
{
  environment.persistence."/persist".directories = [ "/var/lib/fwupd" ];

  hardware.enableAllFirmware = lib.mkDefault true;

  services.fwupd.enable = lib.mkDefault true;
}
