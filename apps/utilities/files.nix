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

  programs = {
    localsend = {
      enable = lib.mkDefault true;
      openFirewall = lib.mkDefault true;
    };
    yazi.enable = lib.mkDefault true;
  };
}
