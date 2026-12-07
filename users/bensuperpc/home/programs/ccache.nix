{
  osConfig,
  lib,
  pkgs,
  ...
}:
{
  home = lib.mkIf (lib.elem pkgs.ccache osConfig.environment.systemPackages) {
    packages = [
      pkgs.ccache
    ];
    sessionVariables = {
      CCACHE_DIR = "$HOME/.cache/ccache";
    };
    activation = {
      setupCcache = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
        mkdir -p $HOME/.cache/ccache
      '';
    };
  };
}
