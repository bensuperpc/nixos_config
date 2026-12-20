{ pkgsSets, ... }:
{
  environment.systemPackages = [
    pkgsSets.stable-2605.syncthingtray
  ];

  # home-manager.sharedModules = [ { services.syncthing.enable = lib.mkDefault true; } ];

  networking.firewall = {
    allowedTCPPorts = [ 22000 ];
    allowedUDPPorts = [
      22000
      21027
    ];
  };
}
