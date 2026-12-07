{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    syncthing
    syncthingtray
  ];

  networking.firewall = {
    allowedTCPPorts = [ 22000 ];
    allowedUDPPorts = [
      22000
      21027
    ];
  };
}
