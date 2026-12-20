# Clients only: torrent-ports.nix opens the incoming peer ports.
{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    qbittorrent
    qbittorrent-nox
    transmission_4
    transmission_4-qt
    kdePackages.ktorrent
    mkbrr
  ];
}
