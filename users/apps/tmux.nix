{
  lib,
  pkgs,
  ...
}:
{
  programs.tmux = {
    enable = lib.mkDefault true;
    plugins = with pkgs; [
      tmuxPlugins.sensible
    ];
    extraConfig = builtins.readFile ./tmux.cfg;
  };
}
