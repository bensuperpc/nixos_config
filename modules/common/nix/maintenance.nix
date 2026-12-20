_: {
  programs.nh = {
    enable = true;
    flake = "github:bensuperpc/nixos_config";
    clean = {
      enable = true;
      dates = "daily";
      extraArgs = "--keep 3 --keep-since 7d";
    };
  };

  nix.optimise = {
    automatic = true;
    dates = [ "5:00" ];
    randomizedDelaySec = "45min";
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
