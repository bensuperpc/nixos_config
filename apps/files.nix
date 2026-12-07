{
  lib,
  pkgs,
  ...
}:
{
  environment.systemPackages = with pkgs; [
    # Backup
    restic
    rustic
    restic-browser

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
    fzf
    ranger
    nnn
    mc
    resticprofile
  ];

  programs.localsend = {
    enable = lib.mkDefault true;
    openFirewall = lib.mkDefault true;
  };
}
