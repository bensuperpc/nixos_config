{
  config,
  lib,
  ...
}:
{
  programs.firefox = {
    configPath = "${config.xdg.configHome}/mozilla/firefox";
    enable = lib.mkDefault true;
    policies = {
      DisableTelemetry = true;
      EnableTrackingProtection = {
        Value = true;
        Locked = true;
        Cryptomining = true;
        Fingerprinting = true;
      };
    };
  };
}
