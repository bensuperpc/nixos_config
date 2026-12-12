_: {
  programs.nh.clean = {
    enable = true;
    dates = "daily";
    extraArgs = "--keep 3 --keep-since 7d";
  };

  # system = {
  #   autoUpgrade = {
  #     enable = true;
  #     dates = "03:00";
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
}
