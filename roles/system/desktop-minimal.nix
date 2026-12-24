{ pkgs, ... }:
{
  imports = [
    ../../modules/desktop
    ../../apps/internet/browser.nix
    ../../apps/network/tailscale.nix
    ../../apps/utilities/cli.nix
    ../../apps/utilities/system.nix
  ];

  environment.systemPackages = with pkgs; [
    libreoffice-qt
    hunspell
    hunspellDicts.fr-any
    haruna
    vlc
  ];
}
