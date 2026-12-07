{
  osConfig,
  lib,
  ...
}:
{
  services.flatpak = lib.mkIf osConfig.services.flatpak.enable {
    enable = true;
    packages = [
    ];
  };
}
