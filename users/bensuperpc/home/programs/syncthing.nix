{
  osConfig,
  lib,
  pkgs,
  ...
}:
{
  services.syncthing =
    lib.mkIf
      (lib.elem pkgs.syncthing osConfig.environment.systemPackages && !osConfig.services.syncthing.enable)
      {
        enable = true;
      };
}
