{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.myConfig.gui;

  # Only what services.desktopManager.plasma6 does not already install.
  plasmaPackages = with pkgs; [
    kdePackages.oxygen
    # https://github.com/NixOS/nixpkgs/issues/594966, remove with KF 6.33
    (kdePackages.oxygen-icons.overrideAttrs (old: {
      postInstall = (old.postInstall or "") + ''
        find $out/share/icons -name '* *' -delete
      '';
    }))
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
    kdePackages.plasma-thunderbolt
    kdePackages.plasma-welcome
    # kdePackages.wacomtablet
    kdePackages.partitionmanager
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
    kdePackages.k3b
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
in
{
  config = lib.mkIf (cfg.desktop == "plasma") {
    environment.systemPackages = plasmaPackages;

    # Greeter state (last user and session).
    environment.persistence."/persist".directories = [
      {
        directory = "/var/lib/plasmalogin";
        user = "plasmalogin";
        group = "plasmalogin";
        mode = "0750";
      }
    ];

    services = {
      desktopManager.plasma6 = {
        enable = true;
        enableQt5Integration = true;
      };

      displayManager.plasma-login-manager.enable = true;

      xserver.enable = true;
    };

    boot.plymouth.theme = "breeze";

    # Installs KDE Connect and opens its TCP/UDP 1714-1764 range.
    programs.kdeconnect.enable = true;
  };
}
