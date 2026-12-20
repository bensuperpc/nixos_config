{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.myConfig.system.deploy;
in
{
  options.myConfig.system.deploy.authorizedKeys = lib.mkOption {
    type = lib.types.listOf lib.types.singleLineStr;
    default = [ ];
    description = "SSH public keys allowed to log in as `deploy`, which has passwordless root for deployments for colmena";
  };

  config = {
    users.groups.deploy = { };
    users.users.deploy = {
      isSystemUser = true;
      group = "deploy";
      shell = pkgs.bashInteractive;
      openssh.authorizedKeys.keys = map (key: "restrict ${key}") cfg.authorizedKeys;
    };

    security.sudo.extraRules = [
      {
        users = [ "deploy" ];
        commands = [
          {
            command = "ALL";
            options = [ "NOPASSWD" ];
          }
        ];
      }
    ];
    nix.settings.trusted-users = [ "deploy" ];

    assertions = [
      {
        assertion = cfg.authorizedKeys != [ ];
        message = "No deploy authorized keys specified";
      }
    ];
  };
}
