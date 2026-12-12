{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.myConfig.system.ssh;

  sshPackages = [ pkgs.sshfs ];
in
{
  options.myConfig.system.ssh.enable =
    lib.mkEnableOption "OpenSSH server, with its firewall port and fail2ban"
    // {
      default = true;
    };

  config = lib.mkMerge [
    {
      environment.systemPackages = sshPackages;
      assertions =
        let
          sshd = config.services.openssh;
        in
        lib.optionals sshd.enable [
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
    (lib.mkIf cfg.enable {
      services.openssh = {
        enable = true;
        openFirewall = true;
        settings = {
          PasswordAuthentication = false;
          KbdInteractiveAuthentication = false;
          PermitRootLogin = "no";
        };
      };

      environment.persistence."/persist".directories = [ "/var/lib/fail2ban" ];

      services.fail2ban = {
        enable = true;
        maxretry = 5;
        ignoreIP = [
          "127.0.0.0/8"
        ];
        bantime = "24h";
        bantime-increment = {
          enable = true;
          multipliers = "1 2 4 8 16 32 64";
          maxtime = "168h";
          overalljails = true;
        };
      };
    })
  ];
}
