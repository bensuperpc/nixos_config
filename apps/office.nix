{ lib, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    libreoffice-qt
    hyphenDicts.fr-fr
    hyphenDicts.en-us
    hyphenDicts.en-gb
    hunspell
    hunspellDicts.fr-any
    hunspellDicts.en_GB-large
    hunspellDicts.en_US-large
    languagetool
    # logseq # electron-39 EOL
  ];

  fonts.packages = with pkgs.nerd-fonts; [
    jetbrains-mono
    fira-code
    hack
    symbols-only
  ];

  environment.persistence."/persist".directories = [ "/var/lib/cups" ];

  # services.avahi = {
  #   enable = true;
  #   nssmdns4 = true;
  #   openFirewall = true;
  # };

  # Scanners
  #hardware.sane.enable = true;

  # Enable CUPS to print documents.
  services.printing = {
    enable = lib.mkDefault true;

    # listenAddresses = [ "*:631" ];
    # allowFrom = [ "all" ];
    # browsing = true;
    # defaultShared = true;
    # openFirewall = true;

    drivers = with pkgs; [
      gutenprint
      # Brother
      brlaser
      brgenml1lpr
      # Samsung
      splix
      # samsung-unified-linux-driver # Non-free
      # Epson
      epson-escpr2
      epson-escpr
      # Lexmark
      postscript-lexmark
      # HP
      hplip
      # hplipWithPlugin # Non-free
    ];
  };
}
