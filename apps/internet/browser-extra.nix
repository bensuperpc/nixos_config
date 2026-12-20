{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # Privacy
    tor-browser
    librewolf

    # Extra
    brave
    kdePackages.konqueror
    # ladybird # CVE-2026-58592
    servo
    dillo

    # CLI
    w3m
    lynx
    # links2 # Broken
    elinks
  ];
}
