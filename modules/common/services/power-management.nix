{
  config,
  lib,
  ...
}:

let
  cfg = config.myConfig.system.power.management;
in
{
  options.myConfig.system.power.management.enable =
    lib.mkEnableOption "power management services for desktop/laptop machines";

  config = lib.mkMerge [
    (lib.mkIf cfg.enable {
      services.power-profiles-daemon.enable = true;
      # tuned.enable = true;
      # tlp.enable = true;
    })
    (lib.mkIf config.services.power-profiles-daemon.enable {
      environment.persistence."/persist".directories = [ "/var/lib/power-profiles-daemon" ];
    })
  ];
}
