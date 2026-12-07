{
  config,
  lib,
  ...
}:

let
  cfg = config.myConfig.system.snapper;
in
{
  options.myConfig.system.snapper.enable = lib.mkEnableOption "Snapper for managing snapshots";

  config = lib.mkIf cfg.enable {
    systemd.tmpfiles.rules = [ "v /persist/.snapshots 0750 root root" ];

    services.snapper = {
      snapshotInterval = "hourly";
      cleanupInterval = "1d";

      configs = {
        home = {
          SUBVOLUME = "/home";
          BACKGROUND_COMPARISON = "yes";

          TIMELINE_CREATE = true;
          TIMELINE_CLEANUP = true;

          TIMELINE_LIMIT_HOURLY = "6";
          TIMELINE_LIMIT_DAILY = "3";
          TIMELINE_LIMIT_WEEKLY = "2";
          TIMELINE_LIMIT_MONTHLY = "3";
          TIMELINE_LIMIT_YEARLY = "0";
          NUMBER_LIMIT = "20";
          SPACE_LIMIT = "0.2";
          NUMBER_LIMIT_IMPORTANT = "10";
          NUMBER_MIN_AGE = "60";

          SYNC_ACL = true;
          ALLOW_GROUPS = [
            "wheel"
          ];
        };

        persist = {
          SUBVOLUME = "/persist";
          BACKGROUND_COMPARISON = "no";

          TIMELINE_CREATE = true;
          TIMELINE_CLEANUP = true;

          TIMELINE_LIMIT_HOURLY = "6";
          TIMELINE_LIMIT_DAILY = "3";
          TIMELINE_LIMIT_WEEKLY = "2";
          TIMELINE_LIMIT_MONTHLY = "3";
          TIMELINE_LIMIT_YEARLY = "0";
          SPACE_LIMIT = "0.2";
        };
      };
    };
  };
}
