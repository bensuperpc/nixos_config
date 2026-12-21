{ config, lib, ... }:

{
  services.openssh = {
    enable = true;
    openFirewall = true;
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
    };
  };

  environment.persistence."/persist" = {
    directories = [ "/var/lib/fail2ban" ];
    files = [
      "/etc/ssh/ssh_host_ed25519_key"
      "/etc/ssh/ssh_host_ed25519_key.pub"
      "/etc/ssh/ssh_host_rsa_key"
      "/etc/ssh/ssh_host_rsa_key.pub"
    ];
  };

  services.fail2ban = {
    enable = lib.mkDefault config.services.openssh.enable;
    maxretry = 5;
    ignoreIP = [ "192.168.1.0/24" ];
    bantime = "24h";
    bantime-increment = {
      enable = true;
      multipliers = "1 2 4 8 16 32 64";
      maxtime = "168h";
      overalljails = true;
    };
  };

  assertions =
    let
      sshd = config.services.openssh;
    in
    [
      {
        assertion =
          sshd.settings.PasswordAuthentication == false
          && sshd.settings.KbdInteractiveAuthentication == false;
        message = "sshd must stay key-only (PasswordAuthentication and KbdInteractiveAuthentication disabled).";
      }
      {
        assertion = sshd.settings.PermitRootLogin == "no";
        message = "sshd must not allow root login (PermitRootLogin = \"no\").";
      }
    ];
}
