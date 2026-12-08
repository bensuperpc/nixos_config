{ lib, ... }:
{
  # Policies only (/etc/chromium/policies): extensions come from Home Manager.
  programs.chromium = {
    enable = lib.mkDefault true;
    #homepageLocation = "";
    extraOpts = {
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
}
