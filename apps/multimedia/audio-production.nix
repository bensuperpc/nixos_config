{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    ardour
    lmms
    furnace
    musescore
    mixxx
    fluidsynth
    vgmtrans
  ];
}
