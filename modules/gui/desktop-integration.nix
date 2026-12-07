{
  config,
  lib,
  ...
}:

let
  cfg = config.myConfig.gui.integration;
in
{
  options.myConfig.gui.integration.enable =
    lib.mkEnableOption "desktop-oriented services (udisks2, gvfs, devmon)"
    // {
      default = config.myConfig.gui.desktop != "none";
    };

  config = lib.mkMerge [
    {
      programs.gnupg.agent = {
        enable = true;
        enableSSHSupport = true;
      };
    }
    (lib.mkIf cfg.enable {
      services = {
        # Enable udisks2 for automounting and managing disks.
        devmon.enable = true;
        udisks2.enable = true;
        gvfs.enable = true;
      };
    })
  ];
}
