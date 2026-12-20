{ lib, ... }:
{
  environment.persistence."/persist".directories = [ "/var/lib/clamav" ];

  services.clamav = {
    updater.enable = lib.mkDefault true;
    daemon.enable = lib.mkDefault true;
    daemon.settings.ExcludePath = "^/home/\\.snapshots/";
    scanner.enable = lib.mkDefault true;
  };

  systemd = {
    timers.clamdscan.timerConfig.Persistent = lib.mkDefault true;
    services.clamdscan.serviceConfig.SuccessExitStatus = 2;
  };
}
