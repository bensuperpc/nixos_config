{ lib, pkgs, ... }:
{
  environment.systemPackages =
    with pkgs;
    [
      # System
      # nvtopPackages.intel
      htop
      bottom
      lm_sensors
      fastfetch
      ncdu
      tree

      # Hardware info
      hwinfo
      lshw
      smartmontools
      inxi
      dmidecode
      efitools
      efivar

      # Disks and filesystems
      btdu
      compsize
      dosfstools
      exfatprogs
      f2fs-tools
      nvme-cli
      ssdfs-utils

      # Data recovery
      testdisk
      ddrescue

      # Compression
      zip
      unar
      unzip
      lz4
      minizip-ng
      _7zz
    ]
    ++ lib.optional pkgs.stdenv.hostPlatform.isx86 pkgs.cpuid;
}
