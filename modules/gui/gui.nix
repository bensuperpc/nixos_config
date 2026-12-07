{
  config,
  lib,
  ...
}:
let
  cfg = config.myConfig.gui;
in
{
  options.myConfig.gui = {
    desktop = lib.mkOption {
      type = lib.types.enum [
        "none"
        "plasma"
        "lxqt"
      ];
      default = "none";
      description = "Desktop environment to use (none, plasma, lxqt).";
    };

    headless = lib.mkEnableOption "Headless mode: disables audio, fonts and Plymouth, and asserts no GUI stack is enabled";
  };

  config = lib.mkIf cfg.headless {
    myConfig.gui.fonts.enable = lib.mkDefault false;
    myConfig.system.audio.enable = lib.mkDefault false;
    boot.plymouth.enable = false;

    # Headless platform: fail if a role or module pulls in a graphical stack.
    assertions = [
      {
        assertion =
          cfg.desktop == "none"
          && !config.services.xserver.enable
          && !config.services.desktopManager.plasma6.enable
          && !config.services.displayManager.plasma-login-manager.enable
          && !config.services.displayManager.sddm.enable;
        message = "myConfig.gui.headless: a desktop environment or display manager is enabled.";
      }
    ];
  };
}
