{ lib, ... }:
{
  # Policies only (/etc/chromium/policies): extensions come from Home Manager.
  programs.chromium = {
    enable = lib.mkDefault true;
    #homepageLocation = "";
    extraOpts = {
      MetricsReportingEnabled = false;
      NewTabPageLocation = "";
      PasswordManagerEnabled = false;
      SpellcheckEnabled = true;
      SpellcheckLanguage = [
        "fr"
        "en-US"
      ];
    };
  };
  programs.firefox = {
    enable = lib.mkDefault true;
  };
}
