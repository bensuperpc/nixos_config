{
  lib,
  pkgs,
  osConfig,
  ...
}:
let
  vars = import ./variables.nix;

  sshKeys = lib.unique [
    vars.localSSHKeyName
    vars.githubSSHKeyName
    vars.gitlabSSHKeyName
    vars.codebergSSHKeyName
    vars.forgejoSSHKeyName
    vars.defaultOnlineSSHKeyName
  ];

  sshHosts = {
    "github.com".key = vars.githubSSHKeyName;
    "gitlab.com".key = vars.gitlabSSHKeyName;
    "codeberg.org".key = vars.codebergSSHKeyName;
    "code.forgejo.org".key = vars.forgejoSSHKeyName;
    "192.168.1.79" = {
      key = vars.localSSHKeyName;
      port = 4444;
    };
  };

  mkHost =
    host:
    {
      key,
      port ? 22,
    }:
    {
      HostName = host;
      User = vars.user;
      Port = port;
      IdentityFile = "~/.ssh/${key}";
      Compression = true;
    };
in
{
  home = {
    file = {
      "Repository/work/.keep".text = "";
      "Repository/personal/.keep".text = "";
      "Repository/opensource/.keep".text = "";
    };

    activation.generateSshKey = lib.hm.dag.entryAfter [ "installPackages" ] (
      lib.concatMapStringsSep "\n" (keyName: ''
        if [ ! -f "$HOME/.ssh/${keyName}" ]; then
          install -d -m 700 "$HOME/.ssh"
          ${pkgs.openssh}/bin/ssh-keygen -t ed25519 -a 256 -f "$HOME/.ssh/${keyName}" -N "" -C "${vars.email}"
          chmod 600 "$HOME/.ssh/${keyName}"
          chmod 644 "$HOME/.ssh/${keyName}.pub"
        fi
      '') sshKeys
    );
  };

  programs = {
    # Inert until a role enables git or jujutsu (modules/home/dev.nix).
    git = {
      settings = {
        user = {
          name = vars.fullName;
          inherit (vars) email;
          signingKey = "~/.ssh/${vars.defaultOnlineSSHKeyName}.pub";
        };
        commit.gpgSign = true;
        tag.gpgSign = true;
        gpg.format = "ssh";
      };
      signing.allowedSigners = lib.concatMapStrings (key: ''
        ${vars.email} ${key}
      '') vars.sshPubKeySigning;
    };

    jujutsu.settings.user = {
      name = vars.fullName;
      inherit (vars) email;
    };

    ssh = {
      enable = true;
      enableDefaultConfig = false;

      settings = {
        "*" = {
          ServerAliveInterval = 60;
          IdentityFile = "~/.ssh/${vars.defaultOnlineSSHKeyName}";
          Compression = true;
        };
        dockerTest = {
          HostName = "127.0.0.1";
          Port = 2222;
          User = "root";
          IdentityFile = "~/.ssh/${vars.localSSHKeyName}";
          StrictHostKeyChecking = "no";
          UserKnownHostsFile = "/dev/null";
        };
      }
      // lib.mapAttrs mkHost sshHosts;
    };
  };

  # services.syncthing.enable = lib.mkDefault (osConfig.services.syncthing.enable);
}
