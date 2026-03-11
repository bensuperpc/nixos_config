{ config, varsHost, ... }:

{
  environment.persistence."/persist".directories = [
    "/var/lib/NetworkManager"
    "/etc/NetworkManager/system-connections"
  ];

  networking = {
    hostName = varsHost.name;
    networkmanager = {
      enable = true;
    };
    nftables.enable = true;
    firewall = {
      enable = true;
      allowPing = true;
    };
  };

  # Some programs need SUID wrappers
  programs.mtr.enable = true;

  assertions = [
    {
      assertion = config.networking.firewall.enable;
      message = "The firewall must stay enabled.";
    }
  ];
}
