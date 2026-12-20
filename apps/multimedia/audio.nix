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

    # Recording, ripping and mixing
    kdePackages.krecorder
    kdePackages.kwave
    kdePackages.kmix
    kdePackages.audex
    kdePackages.audiocd-kio

    # Routing and effects
    qpwgraph
    easyeffects

    # Production, notation and playback
    ardour
    musescore
    mixxx
    strawberry
    lmms
    furnace
    fluidsynth
  ];

  services.playerctld.enable = lib.mkDefault true;
}
