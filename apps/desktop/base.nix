{ lib, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # Hardware info
    hardinfo2
    hwinfo
    lshw-gui
    cpuid
    smartmontools
    inxi
    dmidecode
    efitools
    efivar
  ];

  programs.gnupg.agent = {
    enable = lib.mkDefault true;
    enableSSHSupport = lib.mkDefault true;
  };
}
