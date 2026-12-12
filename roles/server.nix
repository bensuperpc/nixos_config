{ lib, ... }:
{
  imports = [ ../apps/virtualization/docker.nix ];

  myConfig = {
    gui.headless = lib.mkDefault true;
    system.kernel = lib.mkDefault "latest";
  };
}
