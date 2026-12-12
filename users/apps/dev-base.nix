{ lib, userVars, ... }:
{
  programs = {
    git = {
      enable = lib.mkDefault true;
      # dysk.enable = true;
      lfs.enable = lib.mkDefault true;
      settings = {
        user = {
          name = "${userVars.fullName}";
          email = "${userVars.email}";
          signingKey = "~/.ssh/${userVars.defaultOnlineSSHKeyName}.pub";
        };
        commit.gpgSign = true;
        tag.gpgSign = true;
        gpg.format = "ssh";
        maintenance = {
          auto = true;
          strategy = "incremental";
        };
        init = {
          defaultBranch = "main";
        };
      };
    };

    gh = {
      enable = lib.mkDefault true;
      settings.git_protocol = "ssh";
    };

    delta = {
      enable = lib.mkDefault true;
      enableGitIntegration = lib.mkDefault true;
    };

    difftastic = {
      enable = lib.mkDefault true;
      git = {
        enable = lib.mkDefault true;
        mode = "difftool";
      };
    };

    jujutsu = {
      enable = lib.mkDefault true;
      settings.user = {
        name = userVars.fullName;
        inherit (userVars) email;
      };
    };
  };
}
