{ lib, userVars, ... }:
{
  programs.git = {
    enable = lib.mkDefault true;
    # dysk.enable = true;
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

  programs.delta = {
    enable = lib.mkDefault true;
    enableGitIntegration = lib.mkDefault true;
  };
}
