{ lib, pkgs, ... }:
{
  programs.mpv = {
    enable = lib.mkDefault true;
    # high-quality, fast, low-latency
    defaultProfiles = lib.mkDefault [ "fast" ];
    scripts = [ pkgs.mpvScripts.mpris ];
  };
}
