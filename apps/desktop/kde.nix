{ lib, pkgs, ... }:
{
  programs.k3b.enable = lib.mkDefault true;

  services.hardware.bolt.enable = lib.mkDefault true;

  environment.systemPackages = with pkgs; [
    kdePackages.oxygen
    kdePackages.oxygen-icons
    kdePackages.oxygen-sounds

    kdePackages.kholidays
    kdePackages.kidletime
    kdePackages.knewstuff
    kdePackages.krunner
    kdePackages.kpipewire
    kdePackages.kaccounts-integration
    kdePackages.kio-gdrive
    kdePackages.kio-snapshot
    kdePackages.kdialog

    kdePackages.plasma-disks
    kdePackages.plasma-welcome
    # kdePackages.wacomtablet
    kdePackages.filelight
    kdePackages.isoimagewriter
    kdePackages.kdf
    kdePackages.kcron
    kdePackages.ksystemlog
    kdePackages.kjournald
    kdePackages.kbackup
    kdePackages.kup
    kdePackages.kleopatra
    kdePackages.yakuake

    wayland-utils
    wl-clipboard
    flatpak-xdg-utils

    # Utilities
    kdePackages.kcalc
    kdePackages.kcharselect
    kdePackages.kclock
    kdePackages.kcolorchooser
    kdePackages.kolourpaint
    kdePackages.kfind
    kdePackages.kalarm
    kdePackages.klevernotes
    kdePackages.korganizer
    kdePackages.calligra
    # neochat # Unsafe due olm dependency

    kdePackages.kmag
    kdePackages.kmousetool
    kdePackages.kmouth

    kdePackages.kget
    kdePackages.krfb
    kdePackages.ktorrent
    kdePackages.konqueror

    # Multimedia
    kdePackages.dragon
    kdePackages.kamoso
    kdePackages.krecorder
    kdePackages.kwave
    kdePackages.kmix
    kdePackages.koko
    kdePackages.kimageannotator
    kdePackages.skanpage
    kdePackages.audex
    kdePackages.audiocd-kio

    # Education
    # itinerary # Unsafe due olm dependency
    kdePackages.step
    kdePackages.kig
    kdePackages.kgeography
    kdePackages.klettres
    kdePackages.kbruch
    kdePackages.kalk
    kdePackages.kalgebra
    kdePackages.cantor
    kdePackages.artikulate
    kdePackages.marble
    kdePackages.kwordquiz
    kdePackages.blinken
  ];
  programs.partition-manager.enable = lib.mkDefault true;
}
