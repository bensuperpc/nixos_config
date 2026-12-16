{ pkgsSets, ... }:
{
  environment.systemPackages = [
    pkgsSets.stable-2605.syncthingtray
  ];

  networking.firewall = {
    allowedTCPPorts = [ 22000 ];
    allowedUDPPorts = [
      22000
      21027
    ];
  };
}
