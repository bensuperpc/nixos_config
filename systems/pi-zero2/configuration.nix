# Raspberry Pi Zero 2 W (512 MB RAM, Wi-Fi only): headless Docker host on an SD card.
# The image is built on the admin PC (aarch64 emulation), see doc/installation.md.

{
  config,
  modulesPath,
  ...
}:
{
  imports = [
    "${modulesPath}/installer/sd-card/sd-image-aarch64.nix" # SD layout, U-Boot, `system.build.sdImage`
    ../../roles/server.nix
    ../../users/bensuperpc/system.nix
  ];

  # The installer profile brings ZFS, vim and rescue tools: not for a 512 MB board.
  disabledModules = [ "profiles/base.nix" ];

  nixpkgs.hostPlatform = "aarch64-linux";

  myConfig = {
    drivers.raspberryPi.enable = true;
    system = {
      # ageRecipient = "age1..."; # required, see doc/installation.md (sops enrollment)
    };
  };

  # Wi-Fi from the sops file of the host: `wifi: { env: "WIFI_SSID=...\nWIFI_PSK=..." }`.
  sops.secrets."wifi/env" = { };
  networking.networkmanager.ensureProfiles = {
    environmentFiles = [ config.sops.secrets."wifi/env".path ];
    profiles.wifi = {
      connection = {
        id = "wifi";
        type = "wifi";
        interface-name = "wlan0";
      };
      wifi.ssid = "$WIFI_SSID";
      wifi-security = {
        key-mgmt = "wpa-psk";
        psk = "$WIFI_PSK";
      };
      ipv4.method = "auto";
      ipv6.method = "auto";
    };
  };

  # Don't touch that unless you know what you're doing!
  system.stateVersion = "26.11"; # Did you read the comment?
}
