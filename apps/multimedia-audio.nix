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

    # Routing and effects
    qpwgraph
    easyeffects

    # Production, notation and playback
    ardour
    musescore
    mixxx
    strawberry
  ];

  services.playerctld.enable = lib.mkDefault true;
}
