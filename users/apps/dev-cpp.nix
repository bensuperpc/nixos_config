{ pkgs, ... }:
{
  home = {
    packages = [ pkgs.ccache ];
    sessionVariables.CCACHE_DIR = "$HOME/.cache/ccache";
  };
}
