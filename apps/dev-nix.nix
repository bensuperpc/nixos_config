{ pkgs, ... }:
{
  environment.systemPackages = [
    pkgs.cachix
    pkgs.niv
    pkgs.npins
    pkgs.nix-tree
    pkgs.nix-diff
    pkgs.sbomnix
    pkgs.vulnix
    pkgs.nurl
    pkgs.nix-init
    pkgs.nixos-anywhere
    pkgs.nixd
  ];
}
