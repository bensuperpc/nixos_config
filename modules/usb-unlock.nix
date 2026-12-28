# Unlock the disk with a USB stick
{ config, lib, ... }:
{
  boot.initrd = {
    supportedFilesystems.vfat = true;
    availableKernelModules = [
      "usb_storage"
      "uas"
    ];

    luks.devices.cryptroot = {
      keyFile = "/${config.networking.hostName}.key:LABEL=UNLOCK";
      keyFileTimeout = 15;
      crypttabExtraOpts = lib.mkForce [ "tries=5" ];
    };
  };
}
