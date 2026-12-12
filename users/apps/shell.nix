# Personal CLI tools; the shared zsh/starship/direnv setup lives in users/common/home/shell.nix.
{ lib, ... }:
{
  programs = {
    fzf = {
      enable = lib.mkDefault true;
      enableZshIntegration = true;
    };

    zoxide = {
      enable = lib.mkDefault true;
      enableZshIntegration = true;
    };

    eza = {
      enable = lib.mkDefault true;
      enableZshIntegration = true;
      icons = "auto";
      git = true;
    };

    bat = {
      enable = lib.mkDefault true;
    };

    tealdeer.enable = lib.mkDefault true;
  };
}
