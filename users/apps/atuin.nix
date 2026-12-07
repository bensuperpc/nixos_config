{ lib, ... }:
{
  programs.atuin = {
    enable = lib.mkDefault true;
    enableZshIntegration = true;
    settings.update_check = false;
  };

  # atuin owns Ctrl-R, fzf keeps Ctrl-T and Alt-C
  programs.fzf.historyWidget.command = "";
}
