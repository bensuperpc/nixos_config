{
  config,
  lib,
  pkgsSets,
  ...
}:

let
  cfg = config.myConfig.microvm;
in
{
  options.myConfig.microvm.vms.dockerTest = lib.mkEnableOption "Test VM running Docker containers";

  config = lib.mkIf cfg.vms.dockerTest {
    microvm.host.enable = true;

    sops.secrets."microvm/dockerTest/root-password".owner = "microvm";

    networking.firewall.allowedTCPPorts = [ 8080 ];

    microvm.vms.dockerTest = {
      autostart = true;
      restartIfChanged = true;
      pkgs = pkgsSets.stable-2605;
      config = {
        imports = [
          ../common.nix
          ./guest.nix
        ];
        users.users.root.openssh.authorizedKeys.keys = cfg.authorizedKeys;
        microvm.credentialFiles.root-password-hash =
          config.sops.secrets."microvm/dockerTest/root-password".path;
      };
    };
  };
}
