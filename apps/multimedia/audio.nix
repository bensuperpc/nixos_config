{ lib, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    tenacity
    audiowaveform
    audiosource
    lame
    flacon
    beets
    strawberry

    # Recording, ripping and mixing
    kdePackages.krecorder
    kdePackages.kwave
    kdePackages.kmix
    kdePackages.audex
    kdePackages.audiocd-kio

    # Routing and effects
    qpwgraph
    easyeffects
  ];

  services.playerctld.enable = lib.mkDefault true;
}
