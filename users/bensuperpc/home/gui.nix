# Graphical apps, imported by ../system.nix only on hosts with a desktop.
{
  imports = [
    ../../apps/chromium.nix
    ../../apps/dev-ide.nix
    ../../apps/firefox.nix
    ../../apps/flatpak.nix
    ../../apps/keepassxc.nix
    ../../apps/multimedia-video.nix
  ];
}
