{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # Suite and dictionaries
    libreoffice-qt
    hyphenDicts.fr-fr
    hyphenDicts.en-us
    hyphenDicts.en-gb
    hunspell
    hunspellDicts.fr-any
    hunspellDicts.en_GB-large
    hunspellDicts.en_US-large
  ];
}
