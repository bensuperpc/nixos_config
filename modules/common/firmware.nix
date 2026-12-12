_: {
  environment.persistence."/persist".directories = [ "/var/lib/fwupd" ];

  hardware.enableAllFirmware = true;

  services.fwupd.enable = true;
}
