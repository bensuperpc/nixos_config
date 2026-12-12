{ lib, ... }:
{
  imports = [ ../apps/virtualization/docker.nix ];

  myConfig = {
    gui.desktop = lib.mkDefault "none";
    system.kernel = lib.mkDefault "latest";
  };
}
