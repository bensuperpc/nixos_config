{
  config,
  lib,
  moduleHelpers,
  pkgsSets,
  ...
}:

let
  cfg = config.myConfig.apps.microvm;
in
{
  options.myConfig.apps.microvm.vms.dockerTest =
    moduleHelpers.mkDisabledOption "Test VM running Docker containers.";

  config = lib.mkIf cfg.vms.dockerTest {
    myConfig.apps.microvm.host = true;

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
