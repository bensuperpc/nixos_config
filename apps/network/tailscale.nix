{ lib, ... }:
{
  environment.persistence."/persist".directories = [ "/var/lib/tailscale" ];

  services.tailscale = {
    enable = lib.mkDefault true;
    openFirewall = lib.mkDefault true;
  };
}
