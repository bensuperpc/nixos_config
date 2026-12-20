{
  config,
  lib,
  ...
}:

let
  rootIsBtrfs = (config.fileSystems."/".fsType or "") == "btrfs";
in
{
  config = lib.mkMerge [
    {
      services.fstrim.enable = true;

      services.smartd = {
        enable = lib.mkDefault true;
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
  ];
}
