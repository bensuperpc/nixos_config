{ pkgs, ... }:
{
  environment.systemPackages = [
    (pkgs.syncthingtray.overrideAttrs { doCheck = false; })
  ];

  networking.firewall = {
    allowedTCPPorts = [ 22000 ];
    allowedUDPPorts = [
      22000
      21027
    ];
  };
}
