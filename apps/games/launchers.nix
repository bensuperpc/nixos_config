{
  lib,
  options,
  pkgs,
  ...
}:
{
  environment.systemPackages = [
    # Steam tooling
    pkgs.mangohud
    pkgs.protonup-qt
    pkgs.wineWow64Packages.waylandFull
    pkgs.vkd3d

    # Other launchers
    pkgs.heroic
    pkgs.lgogdownloader
    pkgs.lutris
    pkgs.moonlight-qt
  ];

  programs = {
    steam = {
      enable = lib.mkDefault true;
      protontricks.enable = lib.mkDefault true;
      remotePlay.openFirewall = lib.mkDefault true;
      #dedicatedServer.openFirewall = true;
      localNetworkGameTransfers.openFirewall = lib.mkDefault true;

      extraPackages = [ pkgs.mangohud ];
      extraCompatPackages = [ pkgs.proton-ge-bin ];
    };

    gamemode.enable = lib.mkDefault true;
    gamescope.enable = true;
  };

  services = lib.optionalAttrs (options.services ? scx-loader) {
    scx-loader = {
      enable = lib.mkDefault true;
      config.default_sched = lib.mkDefault "scx_lavd";
    };
  };

  # Improved input latency in games.
  boot.kernelModules = [ "ntsync" ];
}
