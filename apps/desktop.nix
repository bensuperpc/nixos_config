{ lib, pkgs, ... }:
{
  myConfig.system.power.management.enable = lib.mkDefault true;

  environment.systemPackages = with pkgs; [
    # Hardware info
    hardinfo2
    hwinfo
    lshw-gui
    # lact # AMD GPU info tool
    cpuid
    smartmontools
    inxi
  ];
}
