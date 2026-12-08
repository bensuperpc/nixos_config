{
  config,
  lib,
  ...
}:

let
  cfg = config.myConfig.system.nixos;
  # autoUpgradeDates = "03:00";
in
{
  options.myConfig.system.nixos = {
    garbageCollector.enable = lib.mkEnableOption "automatic garbage collection for Nix" // {
      default = true;
    };
    autoUpgrade.enable = lib.mkEnableOption "automatic system upgrades";
  };

  config = lib.mkMerge [
    (lib.mkIf cfg.garbageCollector.enable {
      programs.nh.clean = {
        enable = true;
        dates = "daily";
        extraArgs = "--keep 3 --keep-since 7d";
      };
    })
    (lib.mkIf cfg.autoUpgrade.enable {
      # system = {
      #   autoUpgrade = {
      #     enable = true;
      #     dates = autoUpgradeDates;
      #     allowReboot = true;
      #     rebootWindow = {
      #       lower = "01:00";
      #       upper = "06:00";
      #     };
      #     runGarbageCollection = true;
      #     persistent = true;
      #     inherit (config.programs.nh) flake;
      #     randomizedDelaySec = "45min";
      #   };
      # };
    })
  ];
}
