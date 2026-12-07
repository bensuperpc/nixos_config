{ lib, pkgs, ... }:
{
  programs.mpv = {
    enable = lib.mkDefault true;
    # high-quality, fast, low-latency
    defaultProfiles = lib.mkDefault [ "fast" ];
    config = {
      osd-bar = false;
      border = false;
    };
    scripts = with pkgs.mpvScripts; [
      mpris
      uosc
      thumbfast
      sponsorblock-minimal
      autoload
    ];
  };
}
