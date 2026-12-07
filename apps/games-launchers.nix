{
  lib,
  pkgs,
  pkgsSets,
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
    pkgsSets.stable-2605.lutris
  ];

  programs.steam = {
    enable = lib.mkDefault true;
    protontricks.enable = lib.mkDefault true;
    remotePlay.openFirewall = lib.mkDefault true;
    #dedicatedServer.openFirewall = true;
    localNetworkGameTransfers.openFirewall = lib.mkDefault true;

    extraPackages = [ pkgs.mangohud ];
    extraCompatPackages = [ pkgs.proton-ge-bin ];
  };

  programs.gamemode.enable = lib.mkDefault true;

  # Improved input latency in games.
  boot.kernelModules = [ "ntsync" ];
}
