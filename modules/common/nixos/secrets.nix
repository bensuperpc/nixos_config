{
  config,
  lib,
  ...
}:
let
  inherit (config.networking) hostName;
  inherit (config.myConfig.system) ageRecipient;
  hostSopsFile = ../../../systems + "/${hostName}/secrets.yaml";
  hasHostSopsFile = builtins.pathExists hostSopsFile;
in
{
  options.myConfig.system.ageRecipient = lib.mkOption {
    type = lib.types.nullOr lib.types.str;
    default = null;
    description = "age public key of the host (ssh-to-age of its SSH host key).";
  };

  config = {
    sops = {
      defaultSopsFile = lib.mkIf hasHostSopsFile hostSopsFile;
      gnupg.sshKeyPaths = [ ];
    };

    assertions = [
      {
        assertion =
          ageRecipient != null
          && hasHostSopsFile
          && lib.hasInfix "recipient: ${ageRecipient}" (builtins.readFile hostSopsFile);
        message = "Host '${hostName}': systems/${hostName}/secrets.yaml is missing or not encrypted for its ageRecipient (see doc/installation.md, sops enrollment).";
      }
    ];
  };
}
