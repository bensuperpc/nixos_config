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

    # Hardening
    kernel-hardening-checker
  ];
}
