{ lib, ... }:
{
  imports = [ ../apps/docker.nix ];

  myConfig = {
    gui.headless = lib.mkDefault true;
    system.kernel = lib.mkDefault "latest";
  };
}
