{
  config,
  lib,
  ...
}:

let
  cfg = config.myConfig.system.diskHealth;
  rootIsBtrfs = (config.fileSystems."/".fsType or "") == "btrfs";
in
{
  options.myConfig.system.diskHealth = {
    enable = lib.mkEnableOption "SMART monitoring (smartd) and monthly btrfs scrub" // {
      default = true;
    };
  };

  config = lib.mkIf cfg.enable (
    lib.mkMerge [
      {
        services.smartd = {
          enable = true;
          notifications.systembus-notify.enable = config.services.earlyoom.enableNotifications;
        };
        systemd.services.smartd.unitConfig.ConditionVirtualization = "no";
      }
      (lib.mkIf rootIsBtrfs {
        environment.persistence."/persist".directories = [ "/var/lib/btrfs" ];

        services.btrfs.autoScrub = {
          enable = true;
          interval = "monthly";
          fileSystems = [ "/" ];
        };
      })
    ]
  );
}
