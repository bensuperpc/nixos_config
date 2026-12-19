{ lib, ... }:
{
  environment.persistence."/persist".directories = [ "/var/lib/fwupd" ];

  hardware.enableRedistributableFirmware = lib.mkDefault true;

  services.fwupd.enable = lib.mkDefault true;
}
