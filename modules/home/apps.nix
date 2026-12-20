{
  config,
  lib,
  pkgs,
  ...
}:
{
  programs = {
    zsh.shellAliases = {
      "dl-audio" =
        "yt-dlp -f bestaudio --extract-audio --embed-thumbnail --restrict-filenames --embed-metadata --embed-chapters --output \"%(title).200B [%(id)s].%(ext)s\"";
      "dl-video" =
        "yt-dlp -f \"bestvideo[ext=mp4]+bestaudio[ext=m4a]/bestvideo+bestaudio\" --restrict-filenames --embed-thumbnail --embed-metadata --embed-chapters --output \"%(title).200B [%(id)s].%(ext)s\"";
    };

    firefox = {
      enable = lib.mkDefault true;
      configPath = "${config.xdg.configHome}/mozilla/firefox";
      languagePacks = [ "fr" ];
      policies = {
        RequestedLocales = [
          "fr"
          "en-US"
        ];
        DisableTelemetry = true;
        EnableTrackingProtection = {
          Value = true;
          Locked = true;
          Cryptomining = true;
          Fingerprinting = true;
        };
        ExtensionSettings = {
          "uBlock0@raymondhill.net" = {
            installation_mode = "normal_installed";
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
          };
          "sponsorBlocker@ajay.app" = {
            installation_mode = "normal_installed";
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/sponsorblock/latest.xpi";
          };
        };
      };
    };

    chromium = {
      enable = lib.mkDefault true;
      extensions = [
        "ddkjiahejlhfcafbddmgiahcphecmpfh" # uBlock Origin Lite
        "nngceckbapebfimnlniiiahkandclblb" # Bitwarden
        "neebplgakaahbhdphmkckjjcegoiijjo" # Keepa (amazon price tracker)
        "cimiefiiaegbelhefglklhhakcgmhkai" # Plasma integration
        "fpnmgdkabkmnadcjpehmlllkndpkmiak" # Wayback Machine
        "kdbmhfkmnlmbkgbabkdealhhbfhlmmon" # SteamDB
        # "lclgfmnljgacfdpmmmjmfpdelndbbfhk" # SealSkin Isolation
      ];
    };

    keepassxc.enable = lib.mkDefault true;

    mpv = {
      enable = lib.mkDefault true;
      # high-quality, fast, low-latency
      defaultProfiles = lib.mkDefault [ "fast" ];
      config = {
        osd-bar = false;
        border = false;
      };
      scripts = with pkgs.mpvScripts; [
        mpris
        uosc
        thumbfast
        sponsorblock-minimal
        autoload
      ];
    };
  };

  home = {
    packages = [ pkgs.ccache ];
    sessionVariables.BROWSER = "firefox";
  };
}
