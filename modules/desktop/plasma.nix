{ lib, ... }:
{
  # Greeter state (last user and session).
  environment.persistence."/persist".directories = [
    {
      directory = "/var/lib/plasmalogin";
      user = "plasmalogin";
      group = "plasmalogin";
      mode = "0750";
    }
    "/var/lib/power-profiles-daemon"
    "/var/lib/upower"
    "/var/lib/AccountsService"
  ];

  services = {
    desktopManager.plasma6 = {
      enable = true;
      enableQt5Integration = true;
    };

    displayManager.plasma-login-manager.enable = true;
  };

  boot.plymouth = {
    enable = lib.mkDefault true;
    theme = "breeze";
  };

  # Installs KDE Connect and opens its TCP/UDP 1714-1764 range.
  programs.kdeconnect.enable = true;
}
