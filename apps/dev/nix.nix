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
    pkgs.nixfmt
    pkgs.statix
    pkgs.deadnix
    pkgs.nix-output-monitor
    pkgs.nixpkgs-review
    pkgs.nix-du
    pkgs.nix-fast-build
    pkgs.nvd
    pkgs.nix-update
  ];
}
