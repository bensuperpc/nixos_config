{ config, lib, ... }:
{
  options.myConfig.microvm.authorizedKeys = lib.mkOption {
    type = lib.types.listOf lib.types.str;
    default = [ ];
    description = "SSH public keys allowed to log in as root on the MicroVMs.";
  };

  config = lib.mkMerge [
    {
      # microvm.nix enables its host module by default
      microvm.host.enable = lib.mkOverride 1400 false;
    }
    (lib.mkIf config.microvm.host.enable {
      environment.persistence."/persist".directories = [ "/var/lib/microvms" ];
    })
  ];
}
