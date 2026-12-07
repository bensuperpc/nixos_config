{
  lib,
  pkgs,
  ...
}:
{
  programs.mpv = {
    # high-quality, fast, low-latency
    defaultProfiles = lib.mkDefault [ "fast" ];
    scripts = [ pkgs.mpvScripts.mpris ];
  };
}
