{
  config,
  lib,
  ...
}:

{
  config = lib.mkMerge [
    {
      programs.gnupg.agent = {
        enable = true;
        enableSSHSupport = true;
      };
    }
    (lib.mkIf (config.myConfig.gui.desktop != "none") {
      services = {
        # Enable udisks2 for automounting and managing disks.
        devmon.enable = true;
        udisks2.enable = true;
        gvfs.enable = true;
      };
    })
  ];
}
