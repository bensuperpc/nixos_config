{ lib, osConfig, ... }:
{
  services.syncthing.enable = lib.mkDefault (!osConfig.services.syncthing.enable);
}
