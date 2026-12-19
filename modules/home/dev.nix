{
  lib,
  osConfig,
  pkgs,
  ...
}:
{
  home = {
    packages = [ pkgs.ccache ];
    sessionVariables.CCACHE_DIR = "$HOME/.cache/ccache";
  };

  programs = {
    git = {
      enable = lib.mkDefault true;
      lfs.enable = lib.mkDefault true;
      settings = {
        maintenance = {
          auto = true;
          strategy = "incremental";
        };
        init.defaultBranch = "main";
        branch.sort = "-committerdate";
        diff.algorithm = "histogram";
        fetch.prune = true;
        merge.conflictStyle = "zdiff3";
        push.autoSetupRemote = true;
        rerere.enabled = true;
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

    jujutsu.enable = lib.mkDefault true;
    pandoc.enable = lib.mkDefault true;

    vscode = {
      enable = lib.mkDefault osConfig.services.desktopManager.plasma6.enable;
      profiles.default.extensions = with pkgs.vscode-extensions; [
        ms-vscode.cpptools
        ms-vscode.cmake-tools
        ms-vscode-remote.remote-containers
        ms-vscode.makefile-tools
        ms-python.python
        ms-azuretools.vscode-containers
        yzhang.markdown-all-in-one
        redhat.vscode-yaml
        jnoortheen.nix-ide
      ];
    };
  };
}
