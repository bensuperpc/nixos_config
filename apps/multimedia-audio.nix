{ lib, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    tenacity
    audiowaveform
    audiosource
    lame
    flacon
    vgmtrans
    beets
    playerctl
  ];

  services.playerctld.enable = lib.mkDefault true;
}
