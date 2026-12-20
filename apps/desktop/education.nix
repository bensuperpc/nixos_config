{ pkgs, ... }:
{
  environment.systemPackages = with pkgs.kdePackages; [
    step
    kig
    kgeography
    klettres
    kbruch
    kalk
    kalgebra
    cantor
    artikulate
    marble
    kwordquiz
    blinken
  ];
}
