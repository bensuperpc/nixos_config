{ config, ... }:
{
  users.groups.daisy = { };

  sops.secrets."daisy/password".neededForUsers = true;

  users.users.daisy = {
    isNormalUser = true;
    description = "Daisy";
    group = "daisy";
    hashedPasswordFile = config.sops.secrets."daisy/password".path;
  };

  home-manager.users.daisy = { };
}
