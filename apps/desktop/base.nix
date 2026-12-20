{ lib, ... }:
{
  programs.gnupg.agent = {
    enable = lib.mkDefault true;
    enableSSHSupport = lib.mkDefault true;
  };

  programs.appimage = {
    enable = lib.mkDefault true;
    binfmt = lib.mkDefault true;
  };
}
