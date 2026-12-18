{
  config,
  lib,
  ...
}:
let
  vars = import ./variables.nix;
  passwordSecret = "${vars.user}/password";
in
{
  users.groups.${vars.user} = { };

  sops.secrets.${passwordSecret}.neededForUsers = true;

  users.users.${vars.user} = {
    isNormalUser = true;
    description = vars.fullName;
    group = vars.user;
    extraGroups =
      vars.extraGroups
      ++ lib.optional config.virtualisation.docker.enable "docker"
      ++ lib.optional config.virtualisation.libvirtd.enable "libvirtd"
      ++ lib.optional config.programs.wireshark.enable "wireshark"
      ++ lib.optional config.programs.gamemode.enable "gamemode"
      ++ lib.optional config.programs.k3b.enable "cdrom";
    openssh.authorizedKeys.keys = vars.sshPubKeyAccess;
    hashedPasswordFile = config.sops.secrets.${passwordSecret}.path;
  };

  security.sudo.extraRules = [
    {
      users = [ vars.user ];
      commands = [
        {
          command = "/run/current-system/sw/bin/poweroff";
          options = [ "NOPASSWD" ];
        }
        {
          command = "/run/current-system/sw/bin/reboot";
          options = [ "NOPASSWD" ];
        }
      ];
    }
  ];

  security.polkit.extraConfig = ''
    polkit.addRule(function(action, subject) {
      var actions = [
        "org.freedesktop.login1.power-off",
        "org.freedesktop.login1.power-off-multiple-sessions",
        "org.freedesktop.login1.reboot",
        "org.freedesktop.login1.reboot-multiple-sessions"
      ];
      if (subject.user == ${builtins.toJSON vars.user} && actions.indexOf(action.id) >= 0) {
        return polkit.Result.YES;
      }
    });
  '';

  myConfig.system.deploy.authorizedKeys = vars.sshPubKeyDeploy;

  home-manager.users.${vars.user} = { };
}
