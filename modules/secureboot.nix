{
  config,
  lib,
  ...
}:

let
  cfg = config.myConfig.system.secureboot;
  pkiBundle = "/var/lib/sbctl";
in
{
  options.myConfig.system.secureboot.enable =
    lib.mkEnableOption "Secure Boot via Lanzaboote, requires sbctl key enrollment on the target machine before the first switch, see doc/installation.md";

  config = lib.mkMerge [
    {
      environment.persistence."/persist".directories = [ pkiBundle ];
    }
    (lib.mkIf cfg.enable {
      boot.loader.systemd-boot.enable = lib.mkForce false;

      boot.lanzaboote = {
        enable = true;
        inherit pkiBundle;
      };
    })
  ];
}
