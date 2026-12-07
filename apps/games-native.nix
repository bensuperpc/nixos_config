{
  config,
  lib,
  pkgs,
  ...
}:
{
  environment.systemPackages =
    (with pkgs; [
      # FPS
      vkquake
      doomretro
      chocolate-doom
      gzdoom
      dsda-doom
      openarena
      #    xonotic
      #    redeclipse
      #    unvanquished

      # Arcade
      extremetuxracer
      supertux
      supertuxkart

      # Sandbox, strategy and others
      classicube
      luanti
      mindustry-wayland
      openttd
      openra
      wesnoth
      freeciv
      widelands
      stockfish
      nanosaur
      nanosaur2
    ])
    ++ lib.optionals (config.myConfig.gui.desktop == "plasma") (
      with pkgs.kdePackages;
      [
        kblackbox
        kblocks
        kbreakout
        kigo
        kmahjongg
        kmines
        kollision
        kpat
        ksudoku
        ktuberling
        skladnik
        picmi
        palapeli
        lskat
        kubrick
        kdiamond
        ksirk
        klickety
        klines
        granatier
      ]
    );
}
