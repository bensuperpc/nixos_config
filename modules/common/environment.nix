{ config, pkgs, ... }:

let
  inherit (config.programs.nh) flake;
  inherit (config.networking) hostName;
in
{
  programs = {
    zsh.enable = true;
    bash.enable = true;
  };

  environment = {
    shells = with pkgs; [
      zsh
      bashInteractive
    ];
    systemPackages = [ pkgs.nano ];
    sessionVariables = {
      EDITOR = "nano";
      VISUAL = "nano";
      COLORTERM = "truecolor";
    };
    shellAliases = {
      nrs = "nixos-rebuild switch --sudo --flake ${flake}#${hostName}";
      nrb = "nixos-rebuild build --flake ${flake}#${hostName}";
      nrt = "nixos-rebuild test --sudo --flake ${flake}#${hostName}";
      nsc = "nh clean all --keep 5 --keep-since 14d";
      nsr = "sudo nix-store --verify --check-contents --repair";
      nso = "nix-store --optimise";
      nds = "nix path-info -Sh /run/current-system";
    };
  };
}
