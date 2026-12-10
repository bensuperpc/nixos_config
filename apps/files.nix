{
  lib,
  pkgs,
  ...
}:
{
  environment.systemPackages = with pkgs; [
    # Transfer and network shares
    rclone
    croc
    filezilla
    samba
    better-adb-sync

    # Encryption
    veracrypt
    cryptomator
    cryptomator-cli

    # Search and navigation
    fsearch
    catfish
    recoll
    ranger
    nnn
    mc
  ];

  programs.localsend = {
    enable = lib.mkDefault true;
    openFirewall = lib.mkDefault true;
  };
}
