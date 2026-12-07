{ lib, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    firefox
    chromium
  ];

  # Policies only (/etc/chromium/policies): extensions come from Home Manager.
  programs.chromium = {
    enable = lib.mkDefault true;
    #homepageLocation = "";
    extraOpts = {
      "ExtensionManifestV2Availability" = 2;
      MetricsReportingEnabled = false;
      NewTabPageLocation = "https://github.com/notifications";
      PasswordManagerEnabled = false;
      SpellcheckEnabled = true;
      SpellcheckLanguage = [
        "fr"
        "en-US"
      ];
    };
  };

  home-manager.sharedModules = [
    (
      { lib, ... }:
      {
        programs.chromium.enable = lib.mkDefault true;
        programs.firefox.enable = lib.mkDefault true;
      }
    )
  ];
}
