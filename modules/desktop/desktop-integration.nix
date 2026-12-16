{
  services = {
    # Enable udisks2 for automounting and managing disks.
    devmon.enable = true;
    udisks2.enable = true;
    gvfs.enable = true;
  };

  environment.sessionVariables = {
    # Enable Wayland for Electron apps (e.g. Discord, chromium-based browsers, etc.)
    NIXOS_OZONE_WL = "1";

    # Java GUI apps
    _JAVA_AWT_WM_NONREPARENTING = "1";

    BROWSER = "firefox";
  };
}
