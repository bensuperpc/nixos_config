{
  user = "bensuperpc";
  fullName = "Bensuperpc";
  email = "bensuperpc@gmail.com";
  sshPubKeyAccess = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOa8mBcHUUSKkmZH+aLZjGFMGzYXYEAILTys6WuEzVow"
  ];

  sshPubKeySigning = [ ];

  localSSHKeyName = "local_2027";

  githubSSHKeyName = "github_2027";
  gitlabSSHKeyName = "gitlab_2027";
  codebergSSHKeyName = "codeberg_2027";
  forgejoSSHKeyName = "forgejo_2027";
  defaultOnlineSSHKeyName = "github_2027";

  extraGroups = [
    "networkmanager"
    "wheel"
    "render"
    "dialout"
  ];
}
