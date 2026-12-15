{
  config,
  lib,
  ...
}:
let
  userVars = import ./variables.nix;
  passwordSecret = "${userVars.user}/password";
  hasGui = config.myConfig.gui.desktop != "none";
  isPi = config.myConfig.drivers.raspberryPi.enable;
in
{
  users.groups.${userVars.user} = { };

  sops.secrets.${passwordSecret}.neededForUsers = true;

  users.users.${userVars.user} = {
    isNormalUser = true;
    description = userVars.fullName;
    group = userVars.user;
    extraGroups =
      userVars.extraGroups
      ++ lib.optional config.virtualisation.docker.enable "docker"
      ++ lib.optional config.virtualisation.libvirtd.enable "libvirtd"
      ++ lib.optional config.programs.wireshark.enable "wireshark";
    openssh.authorizedKeys.keys = userVars.sshPubKeyAccess;
    hashedPasswordFile = config.sops.secrets.${passwordSecret}.path;
  };

  security.sudo.extraRules = [
    {
      users = [ userVars.user ];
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

  myConfig.system.deploy.authorizedKeys = userVars.sshPubKeyDeploy;

  home-manager.users.${userVars.user} = {
    imports = [
      ./home
      ./../common/home
    ]
    ++ lib.optional (!isPi) ./home/full.nix
    ++ lib.optional hasGui ./home/gui.nix;
    _module.args.userVars = userVars;
    home.stateVersion = config.system.stateVersion;
  };
}
