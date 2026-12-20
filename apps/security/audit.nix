{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # Password cracking (security auditing and recovery only)
    cracklib
    hashcat

    # Reverse engineering
    ghidra
    imhex
    cutter
    binwalk

    # Hardening
    kernel-hardening-checker
    lynis
  ];
}
